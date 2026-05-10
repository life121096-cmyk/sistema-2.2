CREATE TABLE IF NOT EXISTS files (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    original_name VARCHAR(255) NOT NULL,
    stored_name VARCHAR(255) NOT NULL,
    file_size BIGINT NOT NULL DEFAULT 0,
    file_type VARCHAR(10) NOT NULL DEFAULT 'XLSX',
    sheet_count INTEGER NOT NULL DEFAULT 1,
    description TEXT NULL,
    tags VARCHAR(500) NULL,
    uploaded_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_uploaded_at ON files(uploaded_at);
CREATE INDEX IF NOT EXISTS idx_file_type ON files(file_type);
CREATE INDEX IF NOT EXISTS idx_original_name ON files(original_name);

CREATE TABLE IF NOT EXISTS file_sheets (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    file_id INTEGER NOT NULL,
    sheet_name VARCHAR(255) NOT NULL,
    total_rows INTEGER NOT NULL DEFAULT 0,
    columns_info TEXT NULL,
    columns_types TEXT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (file_id) REFERENCES files(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_file_id ON file_sheets(file_id);

CREATE TABLE IF NOT EXISTS estados (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS municipios (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    estado_id INTEGER NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    FOREIGN KEY (estado_id) REFERENCES estados(id) ON DELETE CASCADE,
    UNIQUE (estado_id, nombre)
);

CREATE TABLE IF NOT EXISTS parroquias (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    municipio_id INTEGER NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    FOREIGN KEY (municipio_id) REFERENCES municipios(id) ON DELETE CASCADE,
    UNIQUE (municipio_id, nombre)
);

CREATE TABLE IF NOT EXISTS asics (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre VARCHAR(200) NOT NULL,
    parroquia_id INTEGER DEFAULT NULL,
    FOREIGN KEY (parroquia_id) REFERENCES parroquias(id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS jefes_asic (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  nombre varchar(100) NOT NULL,
  apellido varchar(100) NOT NULL,
  telefono varchar(50) DEFAULT NULL,
  asic_id INTEGER DEFAULT NULL,
  cdi varchar(200) NOT NULL,
  estado_id INTEGER DEFAULT NULL,
  municipio_id INTEGER DEFAULT NULL,
  parroquia_id INTEGER DEFAULT NULL,
  FOREIGN KEY (asic_id) REFERENCES asics (id) ON DELETE SET NULL,
  FOREIGN KEY (estado_id) REFERENCES estados (id) ON DELETE SET NULL,
  FOREIGN KEY (municipio_id) REFERENCES municipios (id) ON DELETE SET NULL,
  FOREIGN KEY (parroquia_id) REFERENCES parroquias (id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS row_labels (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    file_id INTEGER NOT NULL,
    sheet_name VARCHAR(255) NOT NULL,
    row_index INTEGER NOT NULL,
    label VARCHAR(255) NOT NULL,
    FOREIGN KEY (file_id) REFERENCES files(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS column_labels (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    file_id INTEGER NOT NULL,
    sheet_name VARCHAR(255) NOT NULL,
    column_name VARCHAR(255) NOT NULL,
    label VARCHAR(255) NOT NULL,
    FOREIGN KEY (file_id) REFERENCES files(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS row_images (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    file_id INTEGER NOT NULL,
    sheet_name VARCHAR(255) NOT NULL,
    row_index INTEGER NOT NULL,
    image_path VARCHAR(500) NOT NULL,
    uploaded_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (file_id) REFERENCES files(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS custom_headers (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    file_id INTEGER NOT NULL,
    column_index INTEGER NOT NULL,
    header_name VARCHAR(255) NOT NULL,
    UNIQUE (file_id, column_index)
);

CREATE TABLE IF NOT EXISTS excel_templates (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name VARCHAR(255) NOT NULL,
  description TEXT NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS excel_template_mappings (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  template_id INTEGER NOT NULL,
  column_name VARCHAR(255) NOT NULL,
  field_key VARCHAR(50) NOT NULL,
  custom_value VARCHAR(255) NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (template_id) REFERENCES excel_templates(id) ON DELETE CASCADE
);
