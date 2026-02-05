use universita;

/*DELIMITER $$
 
CREATE PROCEDURE nome_procedura()
BEGIN
   -- blocco di istruzioni SQL
END $$

DELIMITER;
CALL_ nome_procedura(); */

DELIMITER $$
CREATE PROCEDURE mostra_studenti()
BEGIN
   SELECT id_studente, nome, cognome, citta FROM studenti;
END $$
DELIMITER ;

CALL mostra_studenti();


-- 1. Parametro IN
-- Viene passato dal chiamante alla procedura. È in sola lettura.

/*DELIMITER $$ 
CREATE PROCEDURE corsi_docente(IN idDocente INT)
BEGIN
   SELECT nome_corso 
   FROM corsi 
   WHERE id_docente = idDocente;
END $$
DELIMITER ;
CALL corsi_docente(11); */

-- DROP corsi_docente ;

DELIMITER $$ 
CREATE PROCEDURE corsi_docente(IN idDocente INT)
BEGIN
   SELECT nome 
   FROM corsi as c
   join docenti as d on c.id_docente = id_docente
   WHERE id_docente = idDocente;
END $$
DELIMITER ;

select * from corsi;

-- 2. Parametro OUT
-- Viene usato per restituire un valore dalla procedura.--
DELIMITER $$
CREATE PROCEDURE conta_corsi_docente(IN idDocente INT, OUT totale INT)
BEGIN
   SELECT COUNT(*) INTO totale        -- questa operazione di conteggio è un dato temporale che svanisce una volta che si interrompe il server --
   FROM corsi 
   WHERE id_docente = idDocente;
END $$
DELIMITER ;

-- @ output @pippo...etc identifica come variabili globali --
CALL conta_corsi_docente(3, @totale);
SELECT @totale;
-- tutte le variabili temporanee perdono il loro valore una volta che la connessione si interrompe --
-- rimane valida e i dati persistono e la posso usare anche in altre query--

 -- 3. Parametro INOUT
-- Serve per leggere e modificare un valore, utile in cicli o operazioni iterative.


DELIMITER $$
CREATE PROCEDURE incrementa_valore(INOUT valore INT)    -- store procedure può essere definito un programma anche --
BEGIN
   SET valore = valore + 1;
END $$
DELIMITER ;

SET @x = 10;  -- dichiarazione inizializzazione e valorizzazione -- 
CALL incrementa_valore(@x);
SELECT @x;  


DELIMITER $$
CREATE PROCEDURE media_studente ( IN p_id_studente INT, OUT p_media_studente DECIMAL, p_messaggio VARCHAR(100) )
BEGIN
   DECLARE v_media DECIMAL(5,2);
   SELECT AVG(voto) INTO v_media    
   FROM esami 
   WHERE id_studente = p_id_studente;
END $$
DELIMITER ;

CALL media_studente(5, @p_media_studente, @p_messaggio);
SELECT @media AS media, @msg AS messaggio;

DELIMITER $$
CREATE PROCEDURE valuta_studente ( IN p_id_studente INT, OUT p_media_studente DECIMAL, p_messaggio VARCHAR(100) )
BEGIN
   DECLARE v_media DECIMAL(5,2);
   SELECT AVG(voto) INTO v_media    
   FROM esami 
   WHERE id_studente = p_id_studente;
END $$
DELIMITER ;

CALL media_studente(5, @p_media_studente, @p_messaggio);
SELECT @media AS media, @msg AS messaggio;




DELIMITER $$

CREATE PROCEDURE valuta_studente(IN p_id_studente INT)
BEGIN
  
  DECLARE media_studente DECIMAL(5,2);
  DECLARE messaggio VARCHAR(20);

  
  SELECT (AVG(voto), 2)
  INTO media_studente
  FROM esami
  WHERE id_studente = p_id_studente
    AND voto IS NOT NULL;

 
  IF media_studente IS NULL OR media_studente < 18 THEN
    SET messaggio = 'Insufficiente';
  ELSEIF media_studente >= 25 THEN
    SET messaggio = 'Ottimo';
  ELSE
    SET messaggio = 'Sufficiente';
  END IF;

  
  SELECT
    p_id_studente AS id_studente,
    media_studente AS media,
    messaggio A

DELIMITER ;




