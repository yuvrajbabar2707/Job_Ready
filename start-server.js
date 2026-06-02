const http = require('http');
const fs = require('fs');
const path = require('path');
const { exec } = require('child_process');

const PORT = 5500;
const WEBAPP_DIR = path.join(__dirname, 'src', 'main', 'webapp');

const mimeTypes = {
    '.html': 'text/html',
    '.jsp': 'text/html',
    '.css': 'text/css',
    '.js': 'text/javascript',
    '.json': 'application/json',
    '.png': 'image/png',
    '.jpg': 'image/jpeg',
    '.gif': 'image/gif',
    '.svg': 'image/svg+xml',
    '.ico': 'image/x-icon'
};

const server = http.createServer((req, res) => {
    let filePath = path.join(WEBAPP_DIR, req.url === '/' ? 'index.jsp' : req.url);
    const extname = path.extname(filePath);
    const contentType = mimeTypes[extname] || 'text/html';

    fs.readFile(filePath, (err, content) => {
        if (err) {
            if (err.code === 'ENOENT') {
                res.writeHead(404);
                res.end('File not found');
            } else {
                res.writeHead(500);
                res.end('Server error: ' + err.code);
            }
        } else {
            res.writeHead(200, { 'Content-Type': contentType });
            res.end(content, 'utf-8');
        }
    });
});

server.listen(PORT, () => {
    console.log('╔════════════════════════════════════════════════════════╗');
    console.log('║          JOBREADY - LIVE SERVER RUNNING               ║');
    console.log('╚════════════════════════════════════════════════════════╝');
    console.log('');
    console.log(`🌐 Server: http://localhost:${PORT}/`);
    console.log(`📂 Serving: ${WEBAPP_DIR}`);
    console.log('');
    console.log('✨ Your Pages:');
    console.log(`   • Home:    http://localhost:${PORT}/index.jsp`);
    console.log(`   • Jobs:    http://localhost:${PORT}/jobs.jsp`);
    console.log(`   • Admin:   http://localhost:${PORT}/admin.jsp`);
    console.log(`   • Contact: http://localhost:${PORT}/contact.jsp`);
    console.log('');
    console.log('Press Ctrl+C to stop');
    console.log('═══════════════════════════════════════════════════════');
    
    // Open browser
    const url = `http://localhost:${PORT}/index.jsp`;
    const start = process.platform === 'win32' ? 'start' : 'open';
    exec(`${start} ${url}`);
});
