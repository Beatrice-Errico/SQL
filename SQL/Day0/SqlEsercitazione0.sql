-- Visualizzare tutti gli studenti iscritti ai corsi di Informatica.
use universita;
SELECT DISTINCT
  s.id_studente, s.nome, s.cognome, s.email
FROM studenti s
JOIN iscrizioni i   ON i.id_studente = s.id_studente
JOIN corsi c        ON c.id_corso = i.id_corso
JOIN docenti d      ON d.id_docente = c.id_docente
JOIN dipartimenti dp ON dp.id_dipartimento = d.id_dipartimento
WHERE dp.nome = 'Informatica'
ORDER BY s.cognome, s.nome;

-- Elencare tutti i docenti del dipartimento di economia
SELECT DISTINCT
d.id_docente, d.nome, d.cognome, d.email
FROM docenti d
JOIN DIPARTIMENTI dp     ON d.id_dipartimento = dp.id_dipartimento
WHERE dp.nome = 'Economia';

-- Contare il numero di corsi tenuti da ogni docente. 
SELECT
  d.id_docente,
  d.nome,
  d.cognome,
  COUNT(c.id_corso) AS n_corsi
FROM docenti d
LEFT JOIN corsi c
  ON c.id_docente = d.id_docente
GROUP BY d.id_docente, d.nome, d.cognome;

-- Visualizzare l’elenco di aule con capienza maggiore di 40 posti. 
SELECT
a.id_aula, a.capienza 
FROM aule as a
WHERE a.capienza>40;

-- Visualizzare gli studenti che hanno più di 2 corsi iscritti. 
SELECT
  s.id_studente,
  s.nome,
  s.cognome,
  COUNT(DISTINCT i.id_corso) AS n_corsi
FROM studenti AS s
JOIN iscrizioni AS i
  ON s.id_studente = i.id_studente
GROUP BY s.id_studente, s.nome, s.cognome
HAVING COUNT(DISTINCT i.id_corso) > 2;

-- Inserire un nuovo studente nel database con tutti i campi (nome, cognome, email, data_nascita, telefono, indirizzo, citta). 
INSERT INTO studenti (nome, cognome, email, data_nascita, telefono, indirizzo, citta)
VALUES ('Beatrice', 'Errico', 'erribea@gmail.com', '1997-11-01', '0123456789', 'Corso Rosselli 82', 'Torino');

-- Iscrivere questo studente a due corsi a scelta
SELECT s.id_studente, s.nome, s.cognome 
from studenti as s
where s.nome='Beatrice' and s.cognome='Errico';    -- id 31


SELECT c.id_corso, c.nome
from corsi as c;                               -- Basi di programmazione = 1       ,      Algoritmi e strtture Dati = 2

INSERT INTO iscrizioni (id_studente, id_corso, data_iscrizione)
VALUES                 (31, 1, '2026-01-22'), (31, 2, '2026-01-22');

-- Modificare il numero di telefono di uno studente esistente. 
UPDATE studenti
SET telefono = '3331234567'
WHERE id_studente = 31;
SELECT id_studente, nome, cognome, telefono
FROM studenti
WHERE id_studente = 31;

-- Cancellare uno studente che non ha esami né iscrizioni. 
SELECT s.id_studente, s.nome, s.cognome
FROM studenti s
WHERE NOT EXISTS (
  SELECT 1
  FROM iscrizioni i
  WHERE i.id_studente = s.id_studente
)
AND NOT EXISTS (
  SELECT 1
  FROM esami e
  WHERE e.id_studente = s.id_studente
);
-- Esercizio di verifica: rimuovere uno studente e trasferirlo in docenti
DELETE FROM iscrizioni
where id_studente = ( select id_studente from studenti where nome = 'Beatrice' and cognome = 'Errico'LIMIT 1);

DELETE FROM esami
where id_studente = ( select id_studente from studenti where nome = 'Beatrice' and cognome = 'Errico'LIMIT 1);

DELETE FROM studenti
where id_studente = 31; 

SELECT *
FROM DIPARTIMENTI;      -- ID INFORMATICA = 1

INSERT INTO docenti (nome, cognome, email, id_dipartimento)
VALUES ('Beatrice', 'Errico', 'erribea@gmail.com', 1);

-- Aggiornare il dipartimento di un docente.
SELECT *
FROM docenti;

UPDATE docenti
SET  id_dipartimento = 2
WHERE id_docente=2;

-- Cambiare aula di un corso.
SELECT  a.nome, a.id_aula, c.id_corso, c.nome 
FROM AULE as a
JOIN CALENDARIO_lezioni as cl           ON a.id_AULA = cl.id_AULA
JOIN CORSI           as c      ON c.id_corso = cl.id_corso;            -- Fisica 2 , idcorso 9 , aula 102 idaula 2

SELECT *
FROM calendario_lezioni;
UPDATE calendario_lezioni
SET  id_aula = 3
WHERE id_corso = 9;

-- Elencare tutti gli studenti con i rispettivi corsi e docente di riferimento.
SELECT s.nome, s.cognome, s.id_studente, c.nome, d.nome, d.cognome
FROM studenti    as s                   
JOIN iscrizioni  as i                   ON s.id_studente = i.id_studente
JOIN corsi       as c                   ON i.id_corso = c.id_corso
JOIN docenti     as d                   ON c.id_docente = d.id_docente;

-- Mostrare i corsi senza studenti iscritti. 
SELECT *                                                          -- sUBQuery dato temporaneo utilizzato nella 
FROM corsi  as c
LEFT JOIN   iscrizioni as i on i.id_corso = c.id_corso;
-- MySQL & AWS


-- Visualizzare tutti gli esami con voto superiore a 28, includendo nome studente e nome corso. 
SELECT s.nome, s.cognome, e.voto, c.nome
FROM studenti as s
JOIN esami as e            ON e.id_studente = s.id_studente
JOIN corsi as c            ON e.id_corso = c.id_corso
WHERE voto > 28;

-- trova gli studenti che non hanno ancora sostenuto esami. 

SELECT *
FROM studenti as s   
LEFT JOIN iscrizioni as i ON i.id_studente = s.id_studente
WHERE id_iscrizione IS NULL;

-- Subquery: selezionare tutti gli studenti che hanno almeno un corso in comune con “Fabio Meloni” (ora docente). 

SELECT *
FROM studenti as s 
JOIN iscrizioni as i on s.id_studente = i.id_studente
WHERE i.id_corso IN (SELECT c.id_corso FROM corsi c JOIN docenti d ON d.id_docente = c.id_docente WHERE d.nome = 'Fabio' AND d.cognome = 'Meloni');

-- Elencare tutti gli studenti che hanno almeno un voto superiore alla media del corso. 
SELECT s.id_studente, s.nome, s.cognome, s.email, e.voto
FROM studenti as s
JOIN esami as e        ON e.id_studente = s.id_studente
WHERE e.voto >        ( SELECT AVG(esami.voto) FROM esami  WHERE esami.id_corso = e.id_corso);

-- Contare il numero di studenti per ogni corso. 
SELECT i.id_corso, COUNT(i.id_studente) AS n_studnti
FROM iscrizioni as i 
GROUP BY  i.id_corso;

-- Calcolare la media dei voti per corso. 
SELECT c.id_corso, c.nome AS nome_corso, ROUND(AVG(e.voto), 2) AS media_voti
FROM corsi as c
JOIN esami as e ON c.id_corso = e.id_corso
GROUP BY c.id_corso;

-- Trovare il docente che ha il maggior numero di corsi assegnati. 
SELECT d.id_docente, d.nome AS nome_docente, d.cognome as cognome_docente, COUNT(c.id_corso) AS numero_corsi
FROM docenti as d
JOIN corsi as c ON  c.id_docente = d.id_docente
GROUP BY d.id_docente, d.nome, d.cognome
ORDER BY numero_corsi DESC LIMIT 1;

-- Elencare i corsi dove la media dei voti è maggiore di 27. 
SELECT c.id_corso, c.nome AS nome_corso, ROUND(AVG(e.voto), 1) AS media_voti
FROM corsi as c
JOIN esami as e ON c.id_corso = e.id_corso
GROUP BY c.id_corso
HAVING AVG(e.voto) > 27;

-- Conteggio studenti per città. 
SELECT s.citta, COUNT(*) AS n_studenti
FROM studenti AS s
GROUP BY s.citta;

-- Calcolare la media dei voti per docente (considerando tutti i suoi corsi). 
SELECT d.id_docente, d.nome, d.cognome, ROUND(AVG(e.voto), 1) AS media_voti_docente
FROM docenti as d
JOIN corsi as c ON c.id_docente = d.id_docente
JOIN esami as e ON c.id_corso = e.id_corso
GROUP BY c.id_docente, d.nome, d.cognome;

-- Elencare il corso con il maggior numero di studenti.
SELECT c.id_corso, c.nome as nome_del_corso, COUNT(s.id_studente) AS n_studenti
FROM corsi AS c
JOIN iscrizioni as i   ON c.id_corso = i.id_corso
JOIN studenti as s     ON i.id_studente = s.id_studente
GROUP BY c.id_corso, c.nome
ORDER BY n_studenti DESC
LIMIT 1;

-- Creare una query per trovare studenti iscritti a tutti i corsi di un dipartimento
SELECT
  s.id_studente,
  s.nome,
  s.cognome
FROM studenti s
JOIN iscrizioni i ON i.id_studente = s.id_studente
JOIN corsi c      ON c.id_corso = i.id_corso
JOIN docenti d    ON d.id_docente = c.id_docente
WHERE d.id_dipartimento = 1
GROUP BY s.id_studente, s.nome, s.cognome
HAVING COUNT(DISTINCT c.id_corso) = (
  SELECT COUNT(DISTINCT c2.id_corso)
  FROM corsi c2
  JOIN docenti d2 ON d2.id_docente = c2.id_docente
  WHERE d2.id_dipartimento = 1
);


-- Creare una stored procedure che iscriva automaticamente uno studente a più corsi specificati e generi eventuali esami vuoti. 

DELIMITER $$
CREATE PROCEDURE mostra_studenti()
BEGIN
   SELECT id_studente, nome, cognome, citta FROM studenti;
END $$
DELIMITER ;
CALL mostra_studenti();

DELIMITER $$
CREATE PROCEDURE corsi_docente(IN idDocente INT)
BEGIN
SELECT d.nome,d.cognome,c.nome 
FROM corsi as c
Join docenti as d  on c.id_docente=d.id_docente
WHERE c.id_docente = idDocente;
END $$
DELIMITER ;

CALL corsi_docente(5);

DELIMITER $$
CREATE PROCEDURE iscrivi_studente(IN id_studente INT)
BEGIN
SELECT 
FROM studenti as s 
JOIN
WHERE
END $$
DELIMITER;

CALL (id_studente, id_corso) 
