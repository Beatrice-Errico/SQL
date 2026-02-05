-- =========================================================
-- UNIVERSITA - LEZIONE 3 (TRIGGERS + PROCEDURE + FUNZIONI)
-- Versione "scolastica": IF / EXISTS / COUNT / AVG / JOIN
-- =========================================================

USE universita;  -- seleziona il database su cui lavorare

-- ---------------------------------------------------------
-- NOTE IMPORTANTI (leggi solo una volta)
-- 1) Per l'esercizio 1 e 4 serve: iscrizioni.stato
--    Se NON esiste, esegui UNA VOLTA la riga qui sotto:
--    ALTER TABLE iscrizioni ADD COLUMN stato VARCHAR(20) NOT NULL DEFAULT 'attivo';
--
-- 2) Per l'esercizio 7 serve la tabella log_operazioni (creata più sotto).
-- ---------------------------------------------------------


-- =========================================================
-- ESERCIZIO 1 – Trigger attivati da Stored Procedure
-- - SP: inserisci_esame_completo(id_studente, id_corso, voto)
-- - Trigger AFTER INSERT ON esami:
--     aggiorna iscrizioni.stato = 'completato' (stesso studente+corso)
-- =========================================================

DROP TRIGGER IF EXISTS after_insert_esame;
DELIMITER $$

CREATE TRIGGER after_insert_esame  -- crea il trigger after_insert_esame
AFTER INSERT ON esami  -- si attiva dopo un INSERT su questa tabella
FOR EACH ROW  -- scatta per ogni riga coinvolta
BEGIN  -- inizio blocco
  UPDATE iscrizioni  -- aggiorna righe nella tabella indicata
  SET stato = 'completato'  -- assegna/modifica un valore
  WHERE id_studente = NEW.id_studente  -- filtro: scegli solo le righe che rispettano la condizione
    AND id_corso = NEW.id_corso;  -- istruzione SQL
END $$

DELIMITER ;

DROP PROCEDURE IF EXISTS inserisci_esame_completo;
DELIMITER $$

CREATE PROCEDURE inserisci_esame_completo(  -- crea la stored procedure inserisci_esame_completo
  IN p_id_studente INT,  -- istruzione SQL
  IN p_id_corso INT,  -- istruzione SQL
  IN p_voto INT  -- istruzione SQL
)  -- istruzione SQL
BEGIN  -- inizio blocco
  INSERT INTO esami (id_studente, id_corso, voto, data_esame)  -- inserisce un nuovo record nella tabella
  VALUES (p_id_studente, p_id_corso, p_voto, CURDATE());  -- valori da inserire
  -- Il trigger after_insert_esame aggiorna automaticamente iscrizioni.stato
END $$

DELIMITER ;

-- TEST ES1 (esegui più chiamate)
-- CALL inserisci_esame_completo(31, 1, 28);
-- CALL inserisci_esame_completo(31, 2, 24);
-- CALL inserisci_esame_completo(32, 1, 30);
-- SELECT * FROM iscrizioni WHERE (id_studente=31 AND id_corso IN (1,2)) OR (id_studente=32 AND id_corso=1);


-- =========================================================
-- ESERCIZIO 2 – Trigger di controllo logico
-- - Trigger BEFORE DELETE ON docenti:
--     blocca se il docente ha corsi assegnati (SIGNAL)
-- - SP rimuovi_docente_sicuro(id_docente, OUT msg):
--     prova a cancellare e restituisce:
--       'Docente eliminato' oppure 'Cancellazione non consentita'
-- =========================================================

DROP TRIGGER IF EXISTS before_delete_docente;
DELIMITER $$

CREATE TRIGGER before_delete_docente  -- crea il trigger before_delete_docente
BEFORE DELETE ON docenti  -- si attiva prima di una DELETE su questa tabella
FOR EACH ROW  -- scatta per ogni riga coinvolta
BEGIN  -- inizio blocco
  -- Se il docente ha almeno un corso assegnato, blocco la cancellazione
  IF EXISTS (SELECT 1 FROM corsi WHERE id_docente = OLD.id_docente) THEN  -- inizio condizione IF
    SIGNAL SQLSTATE '45000'  -- genera un errore personalizzato (blocca l'operazione)
      SET MESSAGE_TEXT = 'Cancellazione non consentita: docente con corsi assegnati';  -- assegna/modifica un valore
  END IF;
END $$

DELIMITER ;

DROP PROCEDURE IF EXISTS rimuovi_docente_sicuro;
DELIMITER $$

CREATE PROCEDURE rimuovi_docente_sicuro(  -- crea la stored procedure rimuovi_docente_sicuro
  IN  p_id_docente INT,  -- istruzione SQL
  OUT p_msg VARCHAR(100)  -- istruzione SQL
)  -- istruzione SQL
BEGIN  -- inizio blocco
  -- Se avviene un errore (SIGNAL del trigger), setto il messaggio
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION  -- dichiara una variabile locale
  BEGIN  -- inizio blocco
    SET p_msg = 'Cancellazione non consentita';  -- assegna/modifica un valore
  END;

  -- Default: se tutto va bene, questo rimane
  SET p_msg = 'Docente eliminato';  -- assegna/modifica un valore

  DELETE FROM docenti  -- cancella righe dalla tabella
  WHERE id_docente = p_id_docente;  -- filtro: scegli solo le righe che rispettano la condizione
END $$

DELIMITER ;

-- TEST ES2
-- CALL rimuovi_docente_sicuro(1, @msg);
-- SELECT @msg AS esito;


-- =========================================================
-- ESERCIZIO 3 – Stored Procedure che richiama Funzioni
-- - FUNCTION media_voti_studente(id_studente): media dei voti
-- - FUNCTION fascia_rendimento(media): testo fascia
-- - SP report_rendimento(): lista studenti con media e fascia
-- =========================================================

DROP FUNCTION IF EXISTS media_voti_studente;
DELIMITER $$

CREATE FUNCTION media_voti_studente(p_id_studente INT)  -- crea la funzione media_voti_studente
RETURNS DECIMAL(6,2)  -- specifica il tipo di valore restituito
DETERMINISTIC  -- dichiara funzione deterministica (stesso input → stesso output)
READS SQL DATA  -- la funzione legge dati con SELECT (non modifica tabelle)
BEGIN  -- inizio blocco
  DECLARE v_media DECIMAL(6,2);  -- dichiara una variabile locale

  SELECT AVG(voto) INTO v_media  -- legge dati / calcola risultati
  FROM esami  -- istruzione SQL
  WHERE id_studente = p_id_studente;  -- filtro: scegli solo le righe che rispettano la condizione

  RETURN v_media; -- può essere NULL se non ha esami
END $$

DELIMITER ;

DROP FUNCTION IF EXISTS fascia_rendimento;
DELIMITER $$

CREATE FUNCTION fascia_rendimento(p_media DECIMAL(6,2))  -- crea la funzione fascia_rendimento
RETURNS VARCHAR(20)  -- specifica il tipo di valore restituito
DETERMINISTIC  -- dichiara funzione deterministica (stesso input → stesso output)
BEGIN  -- inizio blocco
  DECLARE v_fascia VARCHAR(20);  -- dichiara una variabile locale

  IF p_media IS NULL THEN  -- inizio condizione IF
    SET v_fascia = 'Nessun esame';  -- assegna/modifica un valore
  ELSEIF p_media < 18 THEN  -- condizione alternativa ELSEIF
    SET v_fascia = 'Insufficiente';  -- assegna/modifica un valore
  ELSEIF p_media <= 26 THEN  -- condizione alternativa ELSEIF
    SET v_fascia = 'Sufficiente';  -- assegna/modifica un valore
  ELSE  -- ramo alternativo
    SET v_fascia = 'Ottimo';  -- assegna/modifica un valore
  END IF;

  RETURN v_fascia;  -- istruzione SQL
END $$

DELIMITER ;

DROP PROCEDURE IF EXISTS report_rendimento;
DELIMITER $$

CREATE PROCEDURE report_rendimento()  -- crea la stored procedure report_rendimento
BEGIN  -- inizio blocco
  SELECT  -- istruzione SQL
    s.nome,  -- istruzione SQL
    s.cognome,  -- istruzione SQL
    media_voti_studente(s.id_studente) AS media_voti,  -- istruzione SQL
    fascia_rendimento(media_voti_studente(s.id_studente)) AS fascia  -- istruzione SQL
  FROM studenti s  -- istruzione SQL
  ORDER BY s.cognome, s.nome;  -- ordina il risultato
END $$

DELIMITER ;

-- TEST ES3
-- CALL report_rendimento();


-- =========================================================
-- ESERCIZIO 4 – LEFT JOIN: Studenti e iscrizioni
-- Mostra tutti gli studenti e i corsi a cui sono iscritti,
-- includendo anche chi non è iscritto a nessun corso.
-- Campi: nome, cognome, nome_corso, stato
-- =========================================================

-- QUERY ES4
-- SELECT
--   s.nome,
--   s.cognome,
--   c.nome AS nome_corso,
--   i.stato
-- FROM studenti s
-- LEFT JOIN iscrizioni i ON i.id_studente = s.id_studente
-- LEFT JOIN corsi c ON c.id_corso = i.id_corso
-- ORDER BY s.cognome, s.nome, c.nome;


-- =========================================================
-- ESERCIZIO 5 – RIGHT JOIN: Corsi e studenti
-- Elenca tutti i corsi con i relativi studenti iscritti,
-- includendo anche i corsi senza alcun iscritto.
-- Mostra: nome_corso, docente, numero studenti iscritti
-- =========================================================

-- QUERY ES5
-- SELECT
--   c.nome AS nome_corso,
--   d.nome AS nome_docente,
--   d.cognome AS cognome_docente,
--   COUNT(i.id_studente) AS n_studenti
-- FROM iscrizioni i
-- RIGHT JOIN corsi c ON c.id_corso = i.id_corso
-- JOIN docenti d ON d.id_docente = c.id_docente
-- GROUP BY c.id_corso, c.nome, d.nome, d.cognome
-- ORDER BY n_studenti DESC, c.nome;


-- =========================================================
-- ESERCIZIO 6 – Stored Procedure complessa con JOIN e Funzioni
-- report_docente_dettagliato(id_docente):
-- - mostra tutti i corsi del docente
-- - per ogni corso:
--     n_iscritti (LEFT JOIN iscrizioni)
--     media_voti (AVG su esami del corso)
--     fascia_rendimento(media_voti)
-- - se nessun corso: messaggio "Nessun corso assegnato"
-- =========================================================

DROP PROCEDURE IF EXISTS report_docente_dettagliato;
DELIMITER $$

CREATE PROCEDURE report_docente_dettagliato(IN p_id_docente INT)  -- crea la stored procedure report_docente_dettagliato
BEGIN  -- inizio blocco
  IF NOT EXISTS (SELECT 1 FROM corsi WHERE id_docente = p_id_docente) THEN  -- inizio condizione IF
    SELECT 'Nessun corso assegnato' AS messaggio;  -- legge dati / calcola risultati
  ELSE  -- ramo alternativo
    SELECT  -- istruzione SQL
      c.id_corso,  -- istruzione SQL
      c.nome AS nome_corso,  -- istruzione SQL
      COUNT(i.id_studente) AS n_iscritti,  -- istruzione SQL
      AVG(e.voto) AS media_voti_corso,  -- istruzione SQL
      fascia_rendimento(AVG(e.voto)) AS fascia_media  -- istruzione SQL
    FROM corsi c  -- istruzione SQL
    LEFT JOIN iscrizioni i ON i.id_corso = c.id_corso  -- LEFT JOIN: include anche righe senza corrispondenza
    LEFT JOIN esami e ON e.id_corso = c.id_corso  -- LEFT JOIN: include anche righe senza corrispondenza
    WHERE c.id_docente = p_id_docente  -- filtro: scegli solo le righe che rispettano la condizione
    GROUP BY c.id_corso, c.nome;  -- raggruppa per calcoli aggregati (COUNT/AVG...)
  END IF;
END $$

DELIMITER ;

-- TEST ES6
-- CALL report_docente_dettagliato(1);


-- =========================================================
-- ESERCIZIO 7 – Esercizio integrato finale
-- gestione_iscrizione_avanzata():
-- - inserisce nuovo studente (controllo duplicati email)
-- - iscrive a un corso predefinito
-- - inserisce un record vuoto nella tabella esami
-- - trigger after_insert_studente scrive su log_operazioni
-- - restituisce messaggio OUT
-- =========================================================

CREATE TABLE IF NOT EXISTS log_operazioni (  -- crea la tabella se non esiste
  id_log INT AUTO_INCREMENT PRIMARY KEY,  -- istruzione SQL
  operazione VARCHAR(50) NOT NULL,  -- istruzione SQL
  data_operazione DATETIME NOT NULL,  -- istruzione SQL
  descrizione VARCHAR(255) NOT NULL  -- istruzione SQL
);  -- istruzione SQL

DROP TRIGGER IF EXISTS after_insert_studente;
DELIMITER $$

CREATE TRIGGER after_insert_studente  -- crea il trigger after_insert_studente
AFTER INSERT ON studenti  -- si attiva dopo un INSERT su questa tabella
FOR EACH ROW  -- scatta per ogni riga coinvolta
BEGIN  -- inizio blocco
  INSERT INTO log_operazioni (operazione, data_operazione, descrizione)  -- inserisce un nuovo record nella tabella
  VALUES (  -- valori da inserire
    'INSERT_STUDENTE',  -- istruzione SQL
    NOW(),  -- data e ora attuali
    'Nuovo studente inserito'  -- istruzione SQL
  );  -- istruzione SQL
END $$

DELIMITER ;

DROP PROCEDURE IF EXISTS gestione_iscrizione_avanzata;
DELIMITER $$

CREATE PROCEDURE gestione_iscrizione_avanzata(  -- crea la stored procedure gestione_iscrizione_avanzata
  IN  p_nome VARCHAR(50),  -- istruzione SQL
  IN  p_cognome VARCHAR(50),  -- istruzione SQL
  IN  p_email VARCHAR(100),  -- istruzione SQL
  IN  p_data_nascita DATE,  -- istruzione SQL
  IN  p_telefono VARCHAR(20),  -- istruzione SQL
  IN  p_indirizzo VARCHAR(100),  -- istruzione SQL
  IN  p_citta VARCHAR(50),  -- istruzione SQL
  OUT p_msg VARCHAR(120)  -- istruzione SQL
)  -- istruzione SQL
BEGIN  -- inizio blocco
  DECLARE v_id_studente INT;  -- dichiara una variabile locale
  DECLARE v_id_corso_predef INT;  -- dichiara una variabile locale

  -- Scegli qui il corso predefinito (modifica se serve)
  SET v_id_corso_predef = 1;  -- assegna/modifica un valore

  IF EXISTS (SELECT 1 FROM studenti WHERE email = p_email) THEN  -- inizio condizione IF
    SET p_msg = 'Email già presente: studente NON inserito';  -- assegna/modifica un valore
  ELSE  -- ramo alternativo
    -- 1) Inserisco studente (attiva trigger after_insert_studente)
    INSERT INTO studenti (nome, cognome, email, data_nascita, telefono, indirizzo, citta)  -- inserisce un nuovo record nella tabella
    VALUES (p_nome, p_cognome, p_email, p_data_nascita, p_telefono, p_indirizzo, p_citta);  -- valori da inserire

    SET v_id_studente = LAST_INSERT_ID();  -- assegna/modifica un valore

    -- 2) Iscrivo al corso predefinito
    INSERT INTO iscrizioni (id_studente, id_corso, data_iscrizione, stato)  -- inserisce un nuovo record nella tabella
    VALUES (v_id_studente, v_id_corso_predef, CURDATE(), 'attivo');  -- valori da inserire

    -- 3) Inserisco un esame "vuoto"
    -- Se data_esame fosse NOT NULL nel vostro DB, usa CURDATE() invece di NULL
    INSERT INTO esami (id_studente, id_corso, voto, data_esame)  -- inserisce un nuovo record nella tabella
    VALUES (v_id_studente, v_id_corso_predef, NULL, NULL);  -- valori da inserire

    SET p_msg = 'OK: studente inserito, iscritto e loggato';  -- assegna/modifica un valore
  END IF;
END $$

DELIMITER ;

-- TEST ES7
-- CALL gestione_iscrizione_avanzata('Mario','Rossi','mario.rossi@test.it','2000-01-01','3330000000','Via Roma 1','Torino', @msg);
-- SELECT @msg AS esito;
-- SELECT * FROM log_operazioni ORDER BY id_log DESC LIMIT 10;