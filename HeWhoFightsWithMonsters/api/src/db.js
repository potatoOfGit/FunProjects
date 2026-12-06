import { DatabaseSync } from 'node:sqlite';
import { readFileSync } from 'node:fs';
import { fileURLToPath } from 'node:url';

const sqlPath = fileURLToPath(new URL('../db/EssenceDB.sql', import.meta.url));

// In-memory database rebuilt from EssenceDB.sql every time the server starts.
export const db = new DatabaseSync(':memory:');

try {
  db.exec(readFileSync(sqlPath, 'utf8'));
  console.log('Loaded EssenceDB.sql');
} catch (err) {
  console.error(`Failed to load EssenceDB.sql: ${err.message}`);
}

// Rarity tables defined in EssenceDB.sql.
export const RARITIES = ['Common', 'Uncommon', 'Rare', 'Epic', 'Legendary', 'Unranked'];
