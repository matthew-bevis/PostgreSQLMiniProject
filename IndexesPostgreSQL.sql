CREATE EXTENSION IF NOT EXISTS pg_trgm;

CREATE INDEX IF NOT EXISTS idx_inproceedings_title_trgm ON inproceedings USING gin (LOWER(title) gin_trgm_ops);
CREATE INDEX IF NOT EXISTS idx_proceedings_title_trgm ON proceedings USING gin (LOWER(title) gin_trgm_ops);

CREATE INDEX IF NOT EXISTS idx_inproceedings_booktitle ON inproceedings(booktitle);
CREATE INDEX IF NOT EXISTS idx_proceedings_booktitle ON proceedings(booktitle);
CREATE INDEX IF NOT EXISTS idx_inproceedings_year ON inproceedings(year);