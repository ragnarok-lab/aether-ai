CREATE TABLE IF NOT EXISTS autonomous_topics (
 id TEXT PRIMARY KEY,
 topic TEXT NOT NULL UNIQUE,
 category TEXT NOT NULL DEFAULT 'general',
 priority INTEGER NOT NULL DEFAULT 1,
 last_studied_at TEXT,
 created_at TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE TABLE IF NOT EXISTS autonomous_knowledge (
 id TEXT PRIMARY KEY,
 topic_id TEXT NOT NULL REFERENCES autonomous_topics(id) ON DELETE CASCADE,
 title TEXT NOT NULL,
 content TEXT NOT NULL,
 source_url TEXT NOT NULL,
 source_domain TEXT NOT NULL,
 confidence REAL NOT NULL DEFAULT 0,
 quiz_question TEXT DEFAULT '',
 created_at TEXT NOT NULL DEFAULT (datetime('now')),
 UNIQUE(topic_id,source_url,title)
);
CREATE INDEX IF NOT EXISTS idx_autonomous_topics_due ON autonomous_topics(last_studied_at,priority);
CREATE INDEX IF NOT EXISTS idx_autonomous_knowledge_topic ON autonomous_knowledge(topic_id,created_at);