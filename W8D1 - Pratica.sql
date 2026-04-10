--- Schema: gestione store e aree geografiche

-- 1. CREA TABELLE

CREATE TABLE Region (
    id_region  INT          PRIMARY KEY AUTO_INCREMENT,
    citta      VARCHAR(100) NOT NULL,
    regione    VARCHAR(100) NOT NULL,
    area_geo   VARCHAR(50)  NOT NULL,
    nazione    VARCHAR(50)  NOT NULL DEFAULT 'Italia'
);

CREATE TABLE Store (
    id_store       INT          PRIMARY KEY AUTO_INCREMENT,
    nome           VARCHAR(150) NOT NULL,
    data_apertura  DATE         NOT NULL,
    responsabile   VARCHAR(100),
    email          VARCHAR(100),
    attivo         TINYINT(1)   DEFAULT 1,
    id_region      INT          NOT NULL,
    FOREIGN KEY (id_region) REFERENCES Region(id_region)
);


/* 2. INSERT — popolamento*/

INSERT INTO Region (citta, regione, area_geo) VALUES
    ('Milano', 'Lombardia', 'Nord'),
    ('Roma',   'Lazio',     'Centro'),
    ('Napoli', 'Campania',  'Sud');

INSERT INTO Store (nome, data_apertura, responsabile, email, attivo, id_region) VALUES
    ('Store Milano Centro', '2019-03-10', 'Luca Bianchi',  'milano.centro@azienda.it', 1, 1),
    ('Store Roma Prati',    '2020-09-15', 'Sara Conti',    'roma.prati@azienda.it',    1, 2),
    ('Store Napoli',        '2018-11-20', 'Marco Esposito','napoli@azienda.it',         0, 3);


/*3. UPDATE — modifica record
-- Cambiare il responsabile di uno store*/

UPDATE Store
SET    responsabile = 'Giulia Ferrara'
WHERE  id_store = 1;

/*Aggiornare email e riattivare uno store chiuso*/

UPDATE Store
SET    email   = 'napoli.new@azienda.it',
       attivo  = 1
WHERE  id_store = 3;

/* 4. DELETE — eliminazione record Eliminare uno store specifico*/

DELETE FROM Store
WHERE id_store = 3;

--- Eliminare una Region (prima i suoi Store, poi la Region)

DELETE FROM Store  WHERE id_region = 3;
DELETE FROM Region WHERE id_region = 3;

/* 5. SELECT — verifica*/

SELECT s.id_store, s.nome, s.data_apertura, s.responsabile, s.attivo, r.citta, r.area_geo
FROM   Store s
JOIN   Region r ON s.id_region = r.id_region
ORDER  BY r.area_geo, s.nome;