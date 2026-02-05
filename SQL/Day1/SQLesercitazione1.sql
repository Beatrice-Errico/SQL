
USE universita;

-- ============================================================
-- ESERCIZI BASE SULLE STORED PROCEDURE
-- ============================================================

-- Crea una stored procedure che, dato l’ID di un corso, visualizzi tutti gli studenti iscritti a quel corso (nome, cognome, email).

DELIMITER $$
CREATE PROCEDURE elenco_iscritti_corso(IN p_id_corso INT)
BEGIN
  SELECT s.nome, s.cognome, s.email
  FROM iscrizioni i
  JOIN studenti s ON s.id_studente = i.id_studente     -- ricavo gli studenti iscritti al singolo corso
  WHERE i.id_corso = p_id_corso                        -- filtro la colonna id corso tramite il parametro in entrata
  ORDER BY s.cognome, s.nome;                          -- li ordino per cognome e nome
END $$
DELIMITER ;
CALL elenco_iscritti_corso(4);


-- Crea una stored procedure che riceve come parametro l’ID di uno studente e restituisce (tramite parametro OUT) il numero totale di corsi a cui è iscritto.

DELIMITER $$
CREATE PROCEDURE num_corsi_studente(IN  p_id_studente INT, OUT p_num_corsi INT)
BEGIN
  SELECT COUNT(i.id_corso) INTO p_num_corsi           -- Metterà il conteggio dei corsi all'interno del parametro in uscita @p_num_corsi che gli sto chiedendo 
  FROM iscrizioni i                                   -- dalla tabella iscrizioni
  WHERE i.id_studente = p_id_studente;                -- confronta che nella tab i l'id studente sia lo stesso del parametro in entrata
END $$
DELIMITER ;
CALL num_corsi_studente(31, @alfredo);
SELECT @alfredo  as alfredo;                       -- devo fare la select perchè il prametro out è temporaneo 



-- Crea una stored procedure che aggiorna la città di residenza di uno studente specificato, ricevendo come parametri l’email dello studente e la nuova città.

DROP PROCEDURE IF EXISTS aggiorna_citta_studente;
DELIMITER $$
CREATE PROCEDURE aggiorna_citta_studente(IN    p_email VARCHAR(100),   IN    p_nuova_citta VARCHAR(50), INOUT p_msg VARCHAR(100))
BEGIN
  UPDATE studenti                        -- aggiorna dalla tabella studenti
  SET citta = p_nuova_citta              -- cambia citta con la nuova citta definita dal parametro in ingresso
  WHERE email = p_email;                 -- filtra dove email è uguale al parametro in ingresso mail per definire lo studente scelto

  IF NOT EXISTS(SELECT 1 FROM studenti WHERE email = p_email)      -- SE LA RIGA NON ESISTE(il confronto mail)
  THEN  SET p_msg = 'Nessuno studente trovato con questa email';   -- ALLORA sgancia parametro in-out "Nessun studente trovato..."
  ELSE                                                             -- INVECE SE
    SET p_msg = 'Città aggiornata correttamente';                  -- Il conteggio non è 0 sgancia "Città aggiornata correttamente"
  END IF;                                                          -- chiuso if
END $$                                                             -- chiusa sp
DELIMITER ;                                                          
                     
CALL aggiorna_citta_studente('erribea@gmail.com', 'Torino', @msg);
SELECT @msg AS Mssaggio;




-- Crea una stored procedure che verifica se esiste già uno studente con la stessa email prima di inserirne uno nuovo.
-- In caso positivo, deve restituire un messaggio di errore.

DROP PROCEDURE IF EXISTS inserisci_studente_se_non_esiste ;
DELIMITER $$
CREATE PROCEDURE inserisci_studente_se_non_esiste( IN    p_nome VARCHAR(50), IN    p_cognome VARCHAR(50), IN    p_email VARCHAR(100), IN    p_data_nascita DATE,
  IN    p_telefono VARCHAR(20), IN    p_indirizzo VARCHAR(100), IN    p_citta VARCHAR(50), OUT p_msg VARCHAR(120))
BEGIN
  IF EXISTS (SELECT 1 FROM studenti WHERE email = p_email) 
  THEN SET p_msg = 'ERRORE: email già presente (studente duplicato)';
  ELSE
    INSERT INTO studenti (nome, cognome, email, data_nascita, telefono, indirizzo, citta)
    VALUES (p_nome, p_cognome, p_email, p_data_nascita, p_telefono, p_indirizzo, p_citta);
    SET p_msg = 'OK: studente inserito';
  END IF;
END $$

DELIMITER ;

CALL inserisci_studente_se_non_siste('Beatrice','Errico','erribea@gmail.com','1997-11-01','3331234567','Corso Rosselli 82','Torino', @msg);
SELECT @msg AS msg;

DELETE 
FROM  STUDENTI
where id_studente = 31;

select * from studenti;
-- ============================================================
-- ESERCIZI INTERMEDI
-- ============================================================

-- 5) Informazioni su un corso
-- Crea una procedura che, dato il nome di un corso, restituisca:
-- - l’ID del docente che lo tiene (parametro OUT)
-- - il numero di studenti iscritti (parametro OUT)
DROP PROCEDURE IF EXISTS info_corso;
DELIMITER $$
CREATE PROCEDURE info_corso(IN  p_nome_corso VARCHAR(100), OUT p_id_docente INT, OUT p_num_iscritti INT)
BEGIN
  DECLARE v_id_corso INT;                                -- dichiaro una variabile locale vuota dove tengo salvato "id_corso" trovato 

  -- Trovo l'id del corso e l'id del docente
  SELECT c.id_corso, c.id_docente                        -- estrai due vaolori (id corso e id docente (quelli originali)
  INTO v_id_corso, p_id_docente                          -- metti quei valori dentro id_corso dichiarata prima e l'altro è l'out da restituire
  FROM corsi c                                           -- prendi la tabella corsi
  WHERE c.nome = p_nome_corso                            -- scegli il corso che ha quel nome (dato il parametro paragonalo con = )
  LIMIT 1;                                               -- prendine solo uno alla fine

  IF v_id_corso IS NULL THEN                             -- se non hai trovato nessun corso allora 
    SET p_id_docente = NULL;                             -- metti id docente NULL
    SET p_num_iscritti = 0;                              -- e numero iscritti 0
  ELSE                                                   -- altrimenti
    SELECT COUNT(*) INTO p_num_iscritti                  -- conta dalla tabella iscrizioni quante righe di iscrizioni ci sono e mettilo dentro OUT
    FROM iscrizioni i
    WHERE i.id_corso = v_id_corso;                       -- solo quelle dove l'id corso e l'id trovato combaciano
  END IF;
END $$
DELIMITER ;

CALL info_corso('Algoritmi e Strutture Dati', @id_doc, @n_iscr);
SELECT @id_doc, @n_iscr;


-- 6) Statistiche esami per studente
-- Crea una procedura che calcola il numero medio di esami sostenuti per studente e lo restituisce come parametro OUT.

DROP PROCEDURE IF EXISTS media_esami_per_studente;
DELIMITER $$
CREATE PROCEDURE media_esami_per_studente( OUT p_media DECIMAL(6,2))
BEGIN
  SELECT AVG(t.n_esami) INTO p_media
  FROM (
    SELECT e.id_studente, COUNT(*) AS n_esami
    FROM esami e
    GROUP BY e.id_studente
  ) t;

  SET p_media = COALESCE(p_media, 0);
END $$
DELIMITER ;


CALL media_esami_per_studente(@media);
SELECT @media AS media_esami_per_studente;


-- 7) Pulizia dati inutilizzati
-- Crea una procedura che elimina tutti gli studenti che non risultano iscritti ad alcun corso e non hanno esami registrati.
DROP PROCEDURE IF EXISTS sp_pulisci_studenti_inutilizzati;
DELIMITER $$

CREATE PROCEDURE sp_pulisci_studenti_inutilizzati(OUT p_eliminati INT)
BEGIN
  DELETE FROM studenti s
  WHERE NOT EXISTS (SELECT 1 FROM iscrizioni i WHERE i.id_studente = s.id_studente)
    AND NOT EXISTS (SELECT 1 FROM esami e       WHERE e.id_studente = s.id_studente);

  SET p_eliminati = ROW_COUNT();
END $$

DELIMITER ;

-- TEST
-- CALL sp_pulisci_studenti_inutilizzati(@del);
-- SELECT @del AS studenti_eliminati;


-- 8) Docenti senza corsi
-- Crea una procedura che mostra tutti i docenti che non hanno corsi assegnati, visualizzando nome, cognome e dipartimento.
DROP PROCEDURE IF EXISTS sp_docenti_senza_corsi;
DELIMITER $$

CREATE PROCEDURE sp_docenti_senza_corsi()
BEGIN
  SELECT d.nome, d.cognome, dp.nome AS dipartimento
  FROM docenti d
  JOIN dipartimenti dp ON dp.id_dipartimento = d.id_dipartimento
  LEFT JOIN corsi c ON c.id_docente = d.id_docente
  WHERE c.id_corso IS NULL
  ORDER BY dp.nome, d.cognome, d.nome;
END $$

DELIMITER ;

-- TEST
-- CALL sp_docenti_senza_corsi();


-- ============================================================
-- ESERCIZIO AVANZATO INTEGRATO
-- ============================================================

-- 9) Procedura: gestione_studente
-- Riceve: id_studente, id_corso, azione ('iscrivi','ritira','info')
-- 'iscrivi': iscrive lo studente (se non già iscritto)
-- 'ritira' : cancella l’iscrizione
-- 'info'   : restituisce nome+cognome, corsi frequentati, media voti
-- Usa: variabili locali, SELECT INTO, IF/ELSEIF, parametro INOUT messaggio finale
DROP PROCEDURE IF EXISTS gestione_studente;
DELIMITER $$

CREATE PROCEDURE gestione_studente(
  IN    p_id_studente INT,
  IN    p_id_corso INT,
  IN    p_azione VARCHAR(10),
  INOUT p_msg VARCHAR(120)
)
BEGIN
  DECLARE v_esiste_stud INT DEFAULT 0;
  DECLARE v_esiste_corso INT DEFAULT 0;
  DECLARE v_iscritto INT DEFAULT 0;
  DECLARE v_media DECIMAL(6,2);

  -- Controllo esistenza studente/corso
  SELECT COUNT(*) INTO v_esiste_stud
  FROM studenti
  WHERE id_studente = p_id_studente;

  SELECT COUNT(*) INTO v_esiste_corso
  FROM corsi
  WHERE id_corso = p_id_corso;

  IF v_esiste_stud = 0 THEN
    SET p_msg = 'Studente non trovato';
  ELSEIF p_azione <> 'info' AND v_esiste_corso = 0 THEN
    SET p_msg = 'Corso non trovato';
  ELSE
    -- Check iscrizione (serve per iscrivi/ritira)
    SELECT COUNT(*) INTO v_iscritto
    FROM iscrizioni
    WHERE id_studente = p_id_studente
      AND id_corso = p_id_corso;

    IF p_azione = 'iscrivi' THEN
      IF v_iscritto > 0 THEN
        SET p_msg = 'Già iscritto al corso';
      ELSE
        INSERT INTO iscrizioni (id_studente, id_corso, data_iscrizione)
        VALUES (p_id_studente, p_id_corso, CURDATE());
        SET p_msg = 'Iscrizione completata';
      END IF;

    ELSEIF p_azione = 'ritira' THEN
      IF v_iscritto = 0 THEN
        SET p_msg = 'Nessuna iscrizione trovata da rimuovere';
      ELSE
        DELETE FROM iscrizioni
        WHERE id_studente = p_id_studente
          AND id_corso = p_id_corso;
        SET p_msg = 'Iscrizione rimossa';
      END IF;

    ELSEIF p_azione = 'info' THEN
      -- Nome e cognome studente
      SELECT nome, cognome
      FROM studenti
      WHERE id_studente = p_id_studente;

      -- Corsi frequentati
      SELECT c.id_corso, c.nome
      FROM iscrizioni i
      JOIN corsi c ON c.id_corso = i.id_corso
      WHERE i.id_studente = p_id_studente;

      -- Media voti sostenuti
      SELECT AVG(voto) INTO v_media
      FROM esami
      WHERE id_studente = p_id_studente;

      SELECT COALESCE(v_media, 0) AS media_voti;

      SET p_msg = 'Info restituite';
    ELSE
      SET p_msg = 'Azione non valida (usa: iscrivi | ritira | info)';
    END IF;
  END IF;
END $$

DELIMITER ;

-- TEST
-- SET @msg = '';
-- CALL gestione_studente(31, 1, 'iscrivi', @msg);
-- SELECT @msg AS msg;

-- SET @msg = '';
-- CALL gestione_studente(31, 1, 'ritira', @msg);
-- SELECT @msg AS msg;

-- SET @msg = '';
-- CALL gestione_studente(31, 1, 'info', @msg);
-- SELECT @msg AS msg;

-- ============================================================
-- FINE FILE
-- ============================================================
