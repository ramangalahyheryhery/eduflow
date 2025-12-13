const express = require('express');
const multer = require('multer');
const fs = require('fs');
const path = require('path');
const { error } = require('console');
const cors = require('cors'); // Ajouté si nécessaire pour Flutter Web

const PORT = process.env.PORT || 4000;  // Port local du projet
const upload = multer({ dest: path.join(__dirname, 'uploads') }); // dossier pour les PDF
const app = express();

// ⚡ Middleware global pour logger toutes les requêtes entrantes
app.use((req, res, next) => {
  console.log(`Requête entrante : ${req.method} ${req.url}`);
  next();
});

// ⚡ Autoriser CORS (optionnel, utile pour Flutter Web)
app.use(cors({ origin: '*' }));

// Endpoint racine
app.get('/', (req, res) => res.json({ message: 'eduflow backend ok' }));

// Endpoint pour l'analyse PDF
app.post('/analyse-pdf', upload.single('file'), (req, res) => {
    if (!req.file) return res.status(400).json({ error: 'No file upload' });

    // Exemple de renvoi d'informations sur le fichier
    const info = {
        originalname: req.file.originalname,
        mimetype: req.file.mimetype,
        size: req.file.size,
        path: req.file.path
    };

    // Ici, tu pourrais ajouter le code IA ou PDF parsing
    res.json({ succes: true, file: info });
});

// Démarrage du serveur
app.listen(PORT, '0.0.0.0', () => {
    console.log(`Server running on http://0.0.0.0:${PORT}`);
});
