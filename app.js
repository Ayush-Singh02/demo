/*const express = require('express');

const app = express();

app.get('/', (req, res) => {
    res.send('Hello! Docker + Trivy + Jenkins Demo');
});

app.listen(3000, () => {
    console.log('App running on port 3000');
});*/

require('http').createServer((q,r) => {
r.end('hellloo ');
}).listen(3000);