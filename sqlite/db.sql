PRAGMA foreign_keys = ON;

-- ===== Dicionários =====
DROP TABLE IF EXISTS Modelo;
CREATE TABLE Modelo (
  codMod   INTEGER PRIMARY KEY,        -- auto-incrementa por ser INTEGER PK
  desc_2   TEXT NOT NULL
);

DROP TABLE IF EXISTS Cliente;
CREATE TABLE Cliente (
  cpf      TEXT PRIMARY KEY,           -- use TEXT p/ manter zeros à esquerda
  nome     TEXT NOT NULL,
  dtNasc   TEXT                        -- 'YYYY-MM-DD'
);

DROP TABLE IF EXISTS Patio;
CREATE TABLE Patio (
  num         INTEGER PRIMARY KEY,
  ender       TEXT NOT NULL,
  capacidade  INTEGER NOT NULL CHECK (capacidade >= 0)
);

-- ===== Veículo =====
DROP TABLE IF EXISTS Veiculo;
CREATE TABLE Veiculo (
  placa         TEXT PRIMARY KEY,      -- ex.: 'ABC1D23' ou 'ABC-1234'
  modelo_codMod INTEGER NOT NULL,
  ano           INTEGER NOT NULL,
  cliente_cpf   TEXT NOT NULL,
  cor           TEXT,
  FOREIGN KEY (modelo_codMod) REFERENCES Modelo(codMod)
    ON UPDATE RESTRICT ON DELETE RESTRICT,
  FOREIGN KEY (cliente_cpf) REFERENCES Cliente(cpf)
    ON UPDATE RESTRICT ON DELETE RESTRICT
);

-- ===== Estaciona (histórico) =====
DROP TABLE IF EXISTS Estaciona;
CREATE TABLE Estaciona (
  cod           INTEGER PRIMARY KEY,
  patio_num     INTEGER NOT NULL,
  veiculo_placa TEXT NOT NULL,
  dtEntrada     TEXT NOT NULL,         -- 'YYYY-MM-DD'
  hsEntrada     TEXT NOT NULL,         -- 'HH:MM' ou 'HH:MM:SS'
  dtSaida       TEXT,
  hsSaida       TEXT,
  FOREIGN KEY (patio_num)     REFERENCES Patio(num)
    ON UPDATE RESTRICT ON DELETE RESTRICT,
  FOREIGN KEY (veiculo_placa) REFERENCES Veiculo(placa)
    ON UPDATE RESTRICT ON DELETE RESTRICT,
  CHECK (
    (dtSaida IS NULL AND hsSaida IS NULL) OR
    (dtSaida IS NOT NULL AND hsSaida IS NOT NULL)
  )
);

-- SAMPLE DATA INSERTION

-- ===== MODELO =====
INSERT INTO Modelo (codMod, desc_2) VALUES
  (1, 'Hatch'),
  (2, 'Sedan'),
  (3, 'SUV');

-- ===== CLIENTE =====
INSERT INTO Cliente (cpf, nome, dtNasc) VALUES
  ('11122233344', 'Bruno Souza', '1990-10-02'),
  ('12345678901', 'Ana Lima',   '1985-05-20'),
  ('55566677788', 'Carla Dias', '1978-03-15'),
  ('99988877766', 'Diego Santos','1989-12-01');

-- ===== PÁTIO =====
INSERT INTO Patio (num, ender, capacidade) VALUES
  (1, 'Rua Central, 100', 150),
  (2, 'Av. Shopping, 200', 200);

-- ===== VEÍCULO (com ANO) =====
-- verde: AAA-0001 (Ana), BBB-0002 (Carla)
INSERT INTO Veiculo (placa, modelo_codMod, cliente_cpf, cor, ano) VALUES
  ('JJJ-2020', 2, '11122233344', 'preto', 2012),
  ('JEG-1010', 3, '12345678901', 'prata', 2003),
  ('AAA-0001', 1, '12345678901', 'verde', 2005),
  ('BBB-0002', 1, '55566677788', 'verde', 1999);

-- ===== ESTACIONA =====
-- cod=1 → AAA-0001 ; cod=2 → JJJ-2020 ; cod=3 → JEG-1010
INSERT INTO Estaciona (cod, patio_num, veiculo_placa, dtEntrada, hsEntrada, dtSaida, hsSaida) VALUES
  (1, 1, 'AAA-0001', '2025-10-01', '08:00:00', '2025-10-01', '11:30:00'),
  (2, 2, 'JJJ-2020', '2025-10-02', '09:00:00', '2025-10-02', '12:00:00'),
  (3, 1, 'JEG-1010', '2025-10-02', '10:30:00', '2025-10-02', '12:45:00'),
  (4, 2, 'JJJ-2020', '2025-10-05', '14:00:00', '2025-10-05', '17:15:00'),
  (5, 1, 'BBB-0002', '2025-10-03', '07:30:00', '2025-10-03', '09:10:00'),
  (6, 1, 'AAA-0001', '2025-10-04', '13:00:00', '2025-10-04', '16:00:00');

