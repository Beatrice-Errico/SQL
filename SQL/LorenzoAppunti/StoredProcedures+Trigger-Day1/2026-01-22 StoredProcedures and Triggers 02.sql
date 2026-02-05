use universita;

-- DELIMITER $$
--  
-- CREATE PROCEDURE nome_procedura() -- persistent
-- BEGIN
--    -- blocco di istruzioni SQL
-- END $$

-- DELIMITER ;

-- CALL nome_procedura();

-- DELIMITER $$
-- CREATE PROCEDURE mostra_studenti()
-- BEGIN
--    SELECT id_studente, nome, cognome, citta FROM studenti;
-- END $$
-- DELIMITER ;

-- call mostra_studenti();

-- 1. Parametro IN
-- Viene passato dal chiamante alla procedura.
-- È in sola lettura.
-- DELIMITER $$
-- CREATE PROCEDURE corsi_docente(IN idDocente INT)
-- BEGIN
--    SELECT d.nome,d.cognome,c.nome 
--    FROM corsi as c
--    Join docenti as d 
-- 	on c.id_docente=d.id_docente
--    WHERE c.id_docente = idDocente;
-- END $$
-- DELIMITER ;


-- CALL corsi_docente(6);

-- DROP PROCEDURE corsi_docente;

-- 2. Parametro OUT
-- Viene usato per restituire un valore dalla procedura.
-- DELIMITER $$
-- CREATE PROCEDURE conta_corsi_docente(IN idDocente INT, OUT totale INT)
-- BEGIN
--    SELECT COUNT(*) INTO totale 
--    FROM corsi 
--    WHERE id_docente = idDocente;
-- END $$
-- DELIMITER ;

-- @ : identifica variabili "globali", rimane valida e persistono
-- i dati finché la sessione rimane attiva
-- ma la posso usare in altre DQ/DM
-- CALL conta_corsi_docente(3, @totale);
-- SELECT @totale;

-- 3. Parametro INOUT
-- Serve per leggere e modificare un valore, utile in cicli
-- o operazioni iterative.
-- DELIMITER $$
-- CREATE PROCEDURE incrementa_valore(INOUT valore INT)
-- BEGIN
--    SET valore = valore + 1;
-- END $$
-- DELIMITER ;

-- SET @x = 10; 
-- CALL incrementa_valore(@x);
-- SELECT @x;
DROP PROCEDURE media_studente;
DELIMITER $$
CREATE PROCEDURE media_studente
(IN StudID INT, OUT media_studente DECIMAL(5,2), OUT messaggio VARCHAR(50))
BEGIN
-- 1. Dichiarazione e uso di variabili
-- DECLARE media_studente DECIMAL(5,2);
-- DECLARE messaggio VARCHAR(50);
-- 2. Assegnazione
-- SET media_studente = null; -- serve?
-- 3. Assegnazione da query
SELECT AVG(voto) INTO media_studente
FROM esami
WHERE id_studente = StudID;
if media_studente is null then
SET messaggio = 'Errore media studente';
else
SET MESSAGGIO = 'OK';
END IF;
END $$
DELIMITER ;


Call media_studente(5, @media,@bstatus);
select @media,@bstatus;

-- 4. Strutture di controllo
-- IF … THEN … ELSE … END IF
-- !!! Solo all'interno di una struttura
-- IF media_studente >= 28 THEN
--    SET messaggio = 'Ottimo';
-- ELSEIF media_studente >= 24 THEN
--    SET messaggio = 'Sufficiente';
-- ELSE
--    SET messaggio = 'Insufficiente';
-- END IF;

-- WHILE e LOOP
-- Anche questo non a se stante, sempre all'interno di altro
-- WHILE contatore <= 10 DO
--    SET contatore = contatore + 1;
-- END WHILE;

-- Esercizio guidato
-- Creare una procedura valuta_studente che:
-- Riceve id_studente come parametro
-- Calcola la media dei voti
-- Stampa “Ottimo”, “Sufficiente” o “Insufficiente"
DROP PROCEDURE valuta_studente;
DELIMITER $$
CREATE PROCEDURE valuta_studente(IN StudID INT, OUT messaggio VARCHAR(15))
BEGIN

DECLARE media DECIMAL (5,2);
Call media_studente(StudID,media,@bstatus);
IF media>= 25 THEN
SET messaggio = 'Ottimo';
ELSEIF media between 18 and 25 THEN
    SET messaggio = 'Sufficiente';
 ELSE
    SET messaggio = 'Insufficiente';
END IF;
END $$
DELIMITER ;

-- 1. Aggiornare iscrizioni dopo un esame
-- Dopo ogni inserimento in esami, il trigger imposta lo stato dell’iscrizione come “completato”.
-- DELIMITER $$
-- CREATE TRIGGER aggiorna_iscrizione
-- AFTER INSERT ON esami
-- FOR EACH ROW
-- BEGIN
--    UPDATE iscrizioni
--    SET stato = 'completato'
--    WHERE id_studente = NEW.id_studente
--      AND id_corso = NEW.id_corso;
-- END $$
-- DELIMITER ;

-- call valuta_studente(5,@breport);
-- Select @breport;

-- 2. Impedire la cancellazione di un docente con corsi attivi
DELIMITER $$
CREATE TRIGGER blocca_cancellazione_docente
BEFORE DELETE ON docenti
FOR EACH ROW
BEGIN
   DECLARE cnt INT;
   SELECT COUNT(*) INTO cnt
   FROM corsi
   WHERE id_docente = OLD.id_docente;
  
   IF cnt > 0 THEN
       SIGNAL SQLSTATE '45000'
       SET MESSAGE_TEXT = 'Impossibile cancellare: docente con corsi assegnati.';
   END IF;
END $$
DELIMITER ;