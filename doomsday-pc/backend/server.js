const express = require('express');
const cors = require('cors');
const path = require('path');
const manifestService = require('./manifestService');

const app = express();
const PORT = 8080;

app.use(cors());
app.use(express.json());
app.use(express.static(path.join(__dirname, 'public')));

app.get('/api/status', async (req, res) => {
  res.json({
    services: {
      ollama: "running",
      kiwix: "running",
      kolibri: "running",
      tileserver: "stopped"
    },
    storage: {
      used_gb: 125,
      free_gb: 450
    }
  });
});

app.get('/api/manifest', async (req, res) => {
  const manifest = await manifestService.getManifest();
  res.json(manifest);
});

app.listen(PORT, '0.0.0.0', () => {
    console.log(`Command Center running on http://localhost:${PORT}`);
});
