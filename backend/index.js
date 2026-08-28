const express = require('express');
const fs = require('fs');
const path = require('path');
const cors = require('cors');

const app = express();
app.use(cors());
app.use(express.json());

const DATA_PATH = path.join(__dirname, 'data', 'countries.json');
let countriesData = {};

try {
  countriesData = JSON.parse(fs.readFileSync(DATA_PATH, 'utf8'));
} catch (err) {
  console.error('Failed to load countries data:', err.message);
  process.exit(1);
}

// GET /countries -> list of country names
app.get('/countries', (req, res) => {
  const list = Object.keys(countriesData).sort();
  res.json(list);
});

// GET /countries/:country/cities -> cities for a given country
app.get('/countries/:country/cities', (req, res) => {
  const param = req.params.country || '';
  const decoded = decodeURIComponent(param).toLowerCase();
  const foundKey = Object.keys(countriesData).find(k => k.toLowerCase() === decoded);
  if (!foundKey) return res.status(404).json({ error: 'Country not found' });
  res.json(countriesData[foundKey]);
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`Server running on http://localhost:${PORT}`));
