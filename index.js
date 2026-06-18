const { default: makeWASocket, useMultiFileAuthState, DisconnectReason, downloadMediaMessage } = require('@whiskeysockets/baileys');
const pino = require('pino');
const qrcode = require('qrcode-terminal');
const express = require('express');
const fs = require('fs');
const path = require('path');
const db = require('./db');
const http = require('http');
const { Server } = require('socket.io');
const cors = require('cors');
const multer = require('multer');
const upload = multer({ dest: 'temp/' });

const app = express();
const server = http.createServer(app);

const io = new Server(server, {
    cors: { origin: "*" }
});

global.io = io;
app.use(express.json());
app.use('/uploads', express.static('uploads'));
app.use(cors());

if (!fs.existsSync('./uploads')) {
    fs.mkdirSync('./uploads');
}

const sessions = {};
let sock = null;

// ========== HELPER FUNCTIONS ==========

// Normalisasi JID: konversi dari format lama (@c.us) ke format baru (@s.whatsapp.net)
function normalizeJid(jid) {
    if (!jid) return jid;
    return jid.replace('@c.us', '@s.whatsapp.net');
}

// Mendapatkan kedua format JID untuk query database (kompatibel data lama)
function getJidVariants(jid) {
    if (!jid) return [];
    const base = jid.split('@')[0];
    const variants = new Set([
        jid,
        `${base}@s.whatsapp.net`,
        `${base}@c.us`,
        `${base}@lid`
    ]);
    return Array.from(variants);
}

function queryAsync(sql, params = []) {
    return new Promise((resolve, reject) => {
        db.query(sql, params, (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
}

function getSession(nomor) {
    if (!sessions[nomor]) {
        sessions[nomor] = {
            step: 'START',
            data: {}
        };
    }
    return sessions[nomor];
}

function getFormatText() {
    return (
        "📝 *Format Pengaduan SILAU*\n\n" +
        "Silakan kirim pengaduan dengan format berikut:\n\n" +
        "Nama: (nama lengkap)\n" +
        "Nomor HP: (nomor yang bisa dihubungi)\n" +
        "Jenis Pengaduan: (jenis gangguan)\n" +
        "Deskripsi: (keterangan lengkap)\n\n" +
        "*Contoh:*\n\n" +
        "Nama: Budi Setiawan\n" +
        "Nomor HP: 081234567890\n" +
        "Jenis Pengaduan: Lampu Jalan Mati\n" +
        "Deskripsi: Lampu mati sejak 3 hari di depan rumah nomor 10.\n\n" +
        "Silakan kirim sesuai format di atas."
    );
}

async function sendText(jid, text) {
    if (!sock) throw new Error('Bot belum terkoneksi');
    await sock.sendMessage(jid, { text });
}

async function sendImage(jid, imagePath, caption = '') {
    if (!sock) throw new Error('Bot belum terkoneksi');
    const imageBuffer = fs.readFileSync(imagePath);
    await sock.sendMessage(jid, { image: imageBuffer, caption });
}

// Mendapatkan teks dari pesan masuk
function getMessageBody(msg) {
    const m = msg.message;
    if (!m) return '';
    if (m.conversation) return m.conversation;
    if (m.extendedTextMessage) return m.extendedTextMessage.text;
    if (m.imageMessage?.caption) return m.imageMessage.caption;
    return '';
}

// Mendapatkan tipe pesan
function getMessageType(msg) {
    const m = msg.message;
    if (!m) return 'unknown';
    if (m.conversation || m.extendedTextMessage) return 'chat';
    if (m.imageMessage) return 'image';
    if (m.locationMessage) return 'location';
    return Object.keys(m)[0];
}

// ========== WHATSAPP CONNECTION ==========

async function connectToWhatsApp() {
    const { state, saveCreds } = await useMultiFileAuthState('auth_info');

    sock = makeWASocket({
        auth: state,
        printQRInTerminal: false,
        logger: pino({ level: 'silent' }),
    });

    sock.ev.on('creds.update', saveCreds);

    sock.ev.on('connection.update', async (update) => {
        const { connection, lastDisconnect, qr } = update;

        if (qr) {
            console.log('Scan QR berikut untuk login WhatsApp:');
            qrcode.generate(qr, { small: true });
            console.log('QR berlaku 60 detik. Segera scan!');
        }

        if (connection === 'close') {
            const statusCode = lastDisconnect?.error?.output?.statusCode;
            const reason = lastDisconnect?.error?.message || 'Unknown';
            console.log(`DISCONNECTED (code: ${statusCode}):`, reason);

            if (statusCode === DisconnectReason.loggedOut) {
                console.log('Logged out. Hapus folder auth_info dan jalankan ulang.');
            } else if (statusCode === 428) {
                // QR timeout - scan terlalu lama
                console.log('QR Code expired. Mencoba ulang dalam 3 detik...');
                console.log('Siapkan WhatsApp Anda untuk scan QR!\n');
                await new Promise(r => setTimeout(r, 3000));
                connectToWhatsApp();
            } else {
                console.log('Mencoba reconnect dalam 3 detik...');
                await new Promise(r => setTimeout(r, 3000));
                connectToWhatsApp();
            }
        } else if (connection === 'open') {
            console.log('✅ BOT SIAP DIGUNAKAN');
        }
    });

    // ========== MESSAGE HANDLER ==========

    sock.ev.on('messages.upsert', async ({ messages, type }) => {
        if (type !== 'notify') return;

        const msg = messages[0];
        if (!msg || !msg.message) return;
        if (msg.key.fromMe) return;

        const nomor = msg.key.remoteJid;

        // Skip pesan grup
        if (nomor.endsWith('@g.us')) return;

        const body = getMessageBody(msg);
        const msgType = getMessageType(msg);

        // Handler untuk pesan masuk
        let command = body;

        // ---- Cek apakah user sedang terhubung dengan petugas ----
        let isConnected = 0;
        try {
            const jidVariants = getJidVariants(nomor);
            const placeholders = jidVariants.map(() => '?').join(',');
            console.log(`[DEBUG] Cek is_connected untuk:`, jidVariants);
            const rows = await queryAsync(
                `SELECT is_connected, id_laporan FROM laporan WHERE id_chat IN (${placeholders}) ORDER BY id DESC LIMIT 1`,
                jidVariants
            );
            console.log(`[DEBUG] Hasil query is_connected:`, rows);

            if (rows.length > 0) {
                isConnected = rows[0].is_connected;

                if (isConnected == 1) {
                    if (body && msgType === 'chat') {
                        await queryAsync(`
                            INSERT INTO history_chat 
                            (id_laporan, user_chat, petugas_chat, user, waktu)
                            VALUES (?, ?, NULL, 1, NOW())
                        `, [rows[0].id_laporan, body]);

                        global.io.to("laporan_" + rows[0].id_laporan).emit("chat_baru", {
                            user: 1,
                            pesan: body,
                            waktu: new Date()
                        });
                    }
                    return;
                }
            }
        } catch (err) {
            console.error('❌ DB ERROR (is_connected):', err);
            return;
        }

        const session = getSession(nomor);

        // ---- Command: CEK <id_laporan> ----
        if (body && body.toUpperCase().startsWith("CEK ")) {
            const idLaporan = body.substring(4).trim().toUpperCase();

            try {
                const rows = await queryAsync(
                    "SELECT nama, jenis_pengaduan, status FROM laporan WHERE id_laporan = ?",
                    [idLaporan]
                );

                if (rows.length === 0) {
                    await sendText(nomor,
                        `*ID Laporan tidak ditemukan*\n\n` +
                        `Pastikan ID yang Anda masukkan benar.\n` +
                        `Contoh: *CEK LPJ-0009*`
                    );
                    return;
                }

                const data = rows[0];
                const balasan =
`Status untuk ID laporan ${idLaporan}:

👤 *Pelapor*          : ${data.nama}
🗂️ *Jenis Pengaduan* : ${data.jenis_pengaduan}
📌 *Status*            : *${data.status}*

Laporan kamu sudah kami terima dan sedang diproses petugas.

Jika masih ada kendala, silakan buat laporan baru dengan mengetik *1*.`;

                await sendText(nomor, balasan);
            } catch (err) {
                console.error("❌ Error CEK:", err);
                await sendText(nomor, "❌ Terjadi kesalahan saat mengecek status.");
            }
            return;
        }

        // ---- Command: RESET ----
        if (body?.toLowerCase() === 'reset') {
            delete sessions[nomor];
            await sendText(nomor, "Sesi pengaduan Anda telah di-reset. Kirim pesan apa saja untuk mulai pengaduan baru.");
            return;
        }

        // ---- Command: 1 atau Tombol Laporan Baru ----
        if (command === "1" || command === "📝 Buat Laporan Baru") {
            // Cek laporan aktif dulu sebelum reset sesi
            try {
                const jidVars = getJidVariants(nomor);
                const placeholders = jidVars.map(() => '?').join(',');
                const activeReports = await queryAsync(
                    `SELECT id_laporan, status FROM laporan WHERE id_chat IN (${placeholders}) AND status NOT IN ('Selesai', 'Tidak Terselesaikan')`,
                    jidVars
                );

                console.log(`[DEBUG] Cek laporan aktif untuk ${nomor}: ditemukan ${activeReports.length}`);

                if (activeReports.length > 0) {
                    await sendText(nomor,
                        `⚠️ *Mohon maaf, Anda masih memiliki laporan aktif.*\n\n` +
                        `ID Laporan: *${activeReports[0].id_laporan}*\n` +
                        `Status: *${activeReports[0].status}*\n\n` +
                        `Anda tidak dapat membuat laporan baru sebelum laporan sebelumnya dinyatakan *Selesai* atau *Tidak Terselesaikan* oleh petugas.`
                    );
                    delete sessions[nomor];
                    return;
                }
            } catch (err) {
                console.error('Gagal cek laporan aktif (cmd 1):', err);
            }

            delete sessions[nomor];
            const newSession = getSession(nomor);
            newSession.step = 'AWAIT_TEXT';

            await sendText(nomor,
                "✅ Anda memilih untuk membuat *laporan baru*.\n\n" +
                "Halo 👋\n\n" +
                "Terima kasih telah menghubungi layanan pengaduan SILAU.\n\n" +
                getFormatText()
            );
            return;
        }

        if (command === "🔍 Cek Status") {
            await sendText(nomor, "Silakan ketik *CEK* diikuti dengan *ID Laporan* Anda.\n\nContoh: *CEK LPJ-0001*");
            return;
        }

        // ---- SESSION FLOW ----
        switch (session.step) {

            case 'START':
                // Cek apakah ada laporan yang belum selesai
                try {
                    const jidVars = getJidVariants(nomor);
                    const placeholders = jidVars.map(() => '?').join(',');
                    const activeReports = await queryAsync(
                        `SELECT id_laporan FROM laporan WHERE id_chat IN (${placeholders}) AND status NOT IN ('Selesai', 'Tidak Terselesaikan')`,
                        jidVars
                    );

                    if (activeReports.length > 0) {
                        await sendText(nomor,
                            `⚠️ *Mohon maaf, Anda masih memiliki laporan aktif.*\n\n` +
                            `ID Laporan: *${activeReports[0].id_laporan}*\n\n` +
                            `Anda tidak dapat membuat laporan baru sebelum laporan sebelumnya dinyatakan *Selesai* atau *Tidak Terselesaikan* oleh petugas.`
                        );
                        delete sessions[nomor];
                        return;
                    }
                } catch (err) {
                    console.error('Gagal cek laporan aktif:', err);
                }

                await sendText(nomor,
                    "Halo 👋\n\n" +
                    "Terima kasih telah menghubungi layanan pengaduan SILAU (Sistem Informasi Lampu Umum).\n\n" +
                    "Silakan kirim pengaduan Anda langsung sesuai format, atau ketik *1* untuk melihat bantuan format."
                );
                session.step = 'AWAIT_TEXT';
                break;

            case 'AWAIT_TEXT':
                if (msgType !== 'chat') {
                    await sendText(nomor, getFormatText());
                    return;
                }

                const teks = body.trim();
                const formatValid =
                /^Nama:\s*(.+)\nNomor HP:\s*(.+)\nJenis Pengaduan:\s*(.+)\nDeskripsi:\s*(.+)$/i;

                if (!formatValid.test(teks)) {
                    await sendText(nomor,
                        "❗ Format pengaduan *TIDAK VALID*.\n\nIkuti format berikut:"
                    );
                    await sendText(nomor,
                        "Nama: \n" +
                        "Nomor HP: \n" +
                        "Jenis Pengaduan: \n" +
                        "Deskripsi: "
                    );
                    return;
                }

                const match = teks.match(formatValid);
                session.data.nama = match[1].trim();
                session.data.nomor_hp = match[2].trim();
                session.data.jenis = match[3].trim();
                session.data.deskripsi = match[4].trim();

                await sendText(nomor,
                    "✅ Data laporan berhasil diterima.\n\n" +
                    "Sekarang silakan kirim *FOTO* kejadian."
                );

                session.step = 'AWAIT_IMAGE';
                break;

            case 'AWAIT_IMAGE':
                if (msgType !== 'image') {
                    await sendText(nomor,
                        "❗ Saat ini pengaduan Anda berada pada tahap *foto*.\n" +
                        "Silakan kirim *foto* (bukan teks, audio, atau dokumen).\n\n" +
                        "Contoh: Foto lampu jalan yang mati atau tiang listrik yang rubuh."
                    );
                    return;
                }

                try {
                    const buffer = await downloadMediaMessage(msg, 'buffer', {});
                    const safeNumber = nomor.replace(/[@.:]/g, '_');
                    const filename = `uploads/${Date.now()}_${safeNumber}.jpg`;

                    fs.writeFileSync(filename, buffer);
                    session.data.gambar = filename;

                    await sendText(nomor,
                        "*Foto diterima.* ✅\n\n" +
                        "Sekarang silakan kirim *Lokasi* kejadian.\n\n" +
                        "📌 *PENTING*:\n" +
                        "Gunakan fitur *\"Kirim lokasi Anda saat ini\"* (Share Location).\n" +
                        "⚠️ *JANGAN* menggunakan \"Berbagi lokasi terkini\" (Live Location).\n\n" +
                        "➜ Caranya: Klik ikon *📎 (attachment)* -> pilih *Lokasi* -> pilih *Kirim lokasi Anda saat ini*."
                    );

                    session.step = 'AWAIT_LOCATION';
                } catch (err) {
                    console.error('Gagal simpan foto:', err);
                    await sendText(nomor, "❌ Gagal menyimpan foto. Silakan kirim ulang.");
                }
                break;

            case 'AWAIT_LOCATION':
                if (msgType !== 'location') {
                    await sendText(nomor,
                        "❗ Saat ini pengaduan Anda berada pada tahap *lokasi*.\n\n" +
                        "Silakan kirim *Lokasi* dengan cara:\n" +
                        "➜ Klik ikon *📎 (attachment)* → pilih *Lokasi* → pilih *Kirim lokasi Anda saat ini*.\n\n" +
                        "⚠️ *Ingat: JANGAN pilih 'Berbagi lokasi terkini' (Live Location)*."
                    );
                    return;
                }

                const { degreesLatitude: latitude, degreesLongitude: longitude } = msg.message.locationMessage;

                try {
                    const result = await queryAsync(
                        "INSERT INTO laporan (id_chat, nama, nomor_hp, jenis_pengaduan, deskripsi, gambar, latitude, longitude) VALUES (?,?,?,?,?,?,?,?)",
                        [
                            nomor,
                            session.data.nama,
                            session.data.nomor_hp,
                            session.data.jenis,
                            session.data.deskripsi,
                            session.data.gambar,
                            latitude,
                            longitude
                        ]
                    );

                    const insertId = result.insertId;
                    const idLaporan = `LPJ-${String(insertId).padStart(4, '0')}`;

                    await queryAsync(
                        "UPDATE laporan SET id_laporan = ? WHERE id = ?",
                        [idLaporan, insertId]
                    );

                    const balasan =
`Terima kasih, laporan kamu sudah lengkap dan *sedang diproses* ✅

🆔 *ID Laporan*              : ${idLaporan}
👤 *Pelapor*                   : ${session.data.nama}
🗂️ *Jenis Pengaduan*  : ${session.data.jenis}

Silakan simpan ID laporan ini untuk pengecekan lebih lanjut.
Untuk mengecek status laporan, kamu bisa ketik:
*CEK ${idLaporan}*`;

                    await sendText(nomor, balasan);
                    delete sessions[nomor];

                } catch (err) {
                    console.error('❌ Gagal insert/update DB:', err);
                    await sendText(nomor, "❌ Gagal menyimpan data. Coba lagi nanti.");
                    delete sessions[nomor];
                }
                break;

            default:
                delete sessions[nomor];
                await sendText(nomor, "❌ Sesi error. Silakan mulai ulang.");
                break;
        }
    });
}

// ========== START BOT ==========
connectToWhatsApp();

// ========== SOCKET.IO ==========

io.on("connection", (socket) => {
    console.log("✅ Client Web Connected:", socket.id);

    socket.on("join_laporan", (id_laporan) => {
        socket.join("laporan_" + id_laporan);
    });
});

// ========== EXPRESS ROUTES ==========

app.get('/', (req, res) => {
    res.send('✅ Bot WhatsApp pengaduan aktif.');
});

app.post('/send-status', upload.single('foto'), async (req, res) => {
    const { id_laporan, status } = req.body;
    console.log(`[DEBUG] Menerima request /send-status untuk ID: ${id_laporan}, Status: ${status}`);

    if (!id_laporan || !status) {
        console.log('[DEBUG] Missing id_laporan or status');
        return res.status(400).json({ success: false });
    }

    try {
        const rows = await queryAsync(
            "SELECT id_chat FROM laporan WHERE id_laporan = ?",
            [id_laporan]
        );

        if (rows.length === 0) {
            console.log(`[DEBUG] ID Laporan ${id_laporan} tidak ditemukan di database`);
            return res.status(500).json({ success: false });
        }

        const waNumber = normalizeJid(rows[0].id_chat);
        console.log(`[DEBUG] Mengirim pesan ke ${waNumber}`);

        const pesan =
`📢 UPDATE STATUS PENGADUAN
────────────────────
🆔 ID Laporan : ${id_laporan}
📌 Status Baru : ${status}`;

        if (!sock) {
            console.log('[DEBUG] Bot belum terkoneksi (sock is null)');
            throw new Error('Bot belum terkoneksi');
        }

        await sendText(waNumber, pesan);
        console.log('[DEBUG] Teks status terkirim');

        if (req.file) {
            console.log(`[DEBUG] Mengirim foto: ${req.file.path}`);
            await sendImage(waNumber, req.file.path, "📷 Bukti Penyelesaian Pengaduan");
            fs.unlinkSync(req.file.path);
            console.log('[DEBUG] Foto terkirim dan dihapus dari temp');
        }

        console.log('✅ STATUS + FOTO TERKIRIM KE:', waNumber);
        res.json({ success: true });

    } catch (err) {
        console.error('❌ Gagal kirim WA:', err);
        res.status(500).json({ success: false, error: err.message });
    }
});

app.post('/connect-chat', async (req, res) => {
    const { chat_id, id_laporan } = req.body;

    try {
        const pesan = `✅ Anda sekarang TERHUBUNG dengan petugas.\n\n🆔 ID Laporan: ${id_laporan}\nSilakan kirim pesan terkait laporan ini.`;

        await sendText(normalizeJid(chat_id), pesan);
        console.log('✅ Terhubung ke:', chat_id);

        res.json({ success: true });
    } catch (err) {
        console.error('❌ Gagal connect chat:', err);
        res.status(500).json({ success: false });
    }
});

app.post('/disconnect-chat', async (req, res) => {
    const { chat_id, id_laporan } = req.body;

    try {
        const pesan = `⚠️ Layanan chat dengan petugas telah DITUTUP.\n\n🆔 ID Laporan: ${id_laporan}`;

        await sendText(normalizeJid(chat_id), pesan);
        console.log('⛔ Chat diputus:', chat_id);

        res.json({ success: true });
    } catch (err) {
        console.error('❌ Gagal disconnect chat:', err);
        res.status(500).json({ success: false });
    }
});

app.post('/send-petugas-chat', async (req, res) => {
    const { chat_id, pesan, id_laporan, nama_petugas } = req.body;

    try {
        await sendText(normalizeJid(chat_id), pesan);

        global.io.to("laporan_" + id_laporan).emit("chat_baru", {
            user: 0,
            pesan: pesan,
            waktu: new Date(),
            petugas: nama_petugas
        });

        console.log('✅ Pesan petugas terkirim:', chat_id);
        res.json({ success: true });
    } catch (err) {
        console.error('❌ Gagal kirim pesan petugas:', err);
        res.status(500).json({ success: false });
    }
});

server.listen(3000, () => {
    console.log('HTTP server jalan di http://localhost:3000');
});
