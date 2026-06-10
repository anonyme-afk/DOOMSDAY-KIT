const fs = require('fs');
const path = require('path');

async function getManifest() {
  const manifestPath = path.join(__dirname, '..', 'manifest.json');
  if (fs.existsSync(manifestPath)) {
    const data = fs.readFileSync(manifestPath, 'utf8');
    return JSON.parse(data);
  }
  return { error: "Manifest not found" };
}

module.exports = {
  getManifest
};
