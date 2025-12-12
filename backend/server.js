const express = require('express');
const multer = require('multer');
const fs = require('fs')
const path = require('path');
const { error } = require('console');

const PORT = process.env.PORT || 4000;  //Port local du projet
const upload = multer({ dest: path.join(__dirname, 'uploads') }); //le dowload pdf
const app = express();

app.get('/', (req, res) => res.json({message: 'eduflow backend ok '}));

//endpoit pour l'analyse
app.post('/analyse-pdf', upload.single('file'),(req, res) => {
    if (!req.file) return res.status(400).json({ error:'No file upload'});

    //exmple renvoyer le nom+taille
    const info = {
        originalname: req.file.originalname,
        mimetype: req.file.mimetype,
        size: req.file.size,
        path: req.file.path
    };
    //On met le code IA ou pdf parsing 
    res.json({ succes: true, file:info });
});

app.listen(PORT, '0.0.0.0', () => console.log('Server running on http://0.0.0.0:${PORT}'));