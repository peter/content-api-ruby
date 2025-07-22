class CreateContents < ActiveRecord::Migration[8.0]
  def change
    execute <<-SQL
      CREATE TABLE IF NOT EXISTS contents (
        id TEXT PRIMARY KEY, -- ULID as primary key
        title TEXT NOT NULL,
        body TEXT NOT NULL,
        author TEXT NOT NULL,
        status TEXT DEFAULT 'draft' CHECK (status IN ('draft', 'published', 'archived')),
        data JSON NOT NULL DEFAULT '{}', -- JSON data column
        created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
        updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
      );

      CREATE INDEX idx_content_status ON contents(status);
      CREATE INDEX idx_content_author ON contents(author);
      CREATE INDEX idx_content_created_at ON contents(created_at);
    SQL
  end
end
