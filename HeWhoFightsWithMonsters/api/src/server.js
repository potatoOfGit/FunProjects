import express from 'express';
import { db, RARITIES } from './db.js';

const app = express();
const PORT = process.env.PORT || 3001;

app.use(express.json());

app.get('/api/health', (req, res) => {
  res.json({ ok: true });
});

// GET /api/essences/Common -> rows from the Common table
app.get('/api/essences/:rarity', (req, res) => {
  const { rarity } = req.params;
  // Table names can't be bound as parameters, so only allow known names.
  if (!RARITIES.includes(rarity)) {
    return res.status(404).json({ error: `Unknown rarity: ${rarity}` });
  }
  try {
    res.json(db.prepare(`SELECT id, name FROM ${rarity} ORDER BY id`).all());
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.listen(PORT, () => {
  console.log(`Backend listening on http://localhost:${PORT}`);
});
