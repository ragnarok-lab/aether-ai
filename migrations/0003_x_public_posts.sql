CREATE TABLE IF NOT EXISTS x_posts (
 id TEXT PRIMARY KEY,
 post_url TEXT NOT NULL UNIQUE,
 post_title TEXT NOT NULL,
 post_text TEXT NOT NULL,
 topic TEXT NOT NULL,
 author TEXT DEFAULT '',
 published_at TEXT DEFAULT '',
 discovered_at TEXT NOT NULL DEFAULT (datetime('now')),
 processed_at TEXT
);
CREATE TABLE IF NOT EXISTS x_learning (
 id TEXT PRIMARY KEY,
 post_id TEXT NOT NULL REFERENCES x_posts(id) ON DELETE CASCADE,
 title TEXT NOT NULL,
 content TEXT NOT NULL,
 confidence REAL NOT NULL DEFAULT 0,
 created_at TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE INDEX IF NOT EXISTS idx_x_posts_processed ON x_posts(processed_at,discovered_at);