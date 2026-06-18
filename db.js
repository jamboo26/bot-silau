const mysql = require('mysql2');

const db = mysql.createConnection({
    host: 'srv1098.hstgr.io',
    user: 'u452742691_silau',
    password: 'Q6z+|LlPt',
    database: 'u452742691_silau'
});

db.connect(err => {
    if (err) {
        console.error('Gagal konek ke database:', err);
    } else {
        console.log('Terhubung ke database');
    }
});

module.exports = db;
