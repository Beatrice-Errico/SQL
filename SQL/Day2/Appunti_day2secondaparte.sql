-- LE VIEW

/*Viste Materializzate e Reporting
Definizione:
Vista: query salvata come oggetto logico.
Vista materializzata: copia fisica dei dati aggiornata periodicamente, utile per report complessi.*/ -- X ORA NON VERRA CHIESTA LA MATERIALIZZATA


-- ANCHE LA LISTA VIENE CREATA NELLO SCHEMA ED è PERSISTENTE
-- SONO UN ESPLOSIONE DI DATI. IL RISULTATO DI UNA QUERI COMPLESSA CHE VIENE UTILIZZATA PER 
-- SE E è UNA SIOTUAZIONE RICORRENTE E INTERROGABILE FACILMENTE, MI CREO LA VISTA CHE NON SONO DISPOSITIVE(COME I TRIGGER CHE CANCELLANO MODIFICANO, INSERISCONO, NON SI USANO PER LEGGERE E BASTA)
-- LA VISTA è COME UNA FOTOGRAFIA DI UNA SSITUAZIONE PARTICOLARE CHE POTREBBE TORNARMI UTILE.(SPESSO SI USANO 4/5/6 JOIN, SALVO IL RISULTATO NELLA STRUTTURA DATI 
-- NELLA VISTA. NON è UNA TABELLA PERò NON LO DIRE MAI E NON TRATTARLA COME UNA TABELLA. NON MISCHIARE VISTE E TABELLE, NON FARE VISTA JOIN TABELLA.
--  SI PUO METTERE UN FILTRO DOPO AVER FATTO LA VISTA MA NON HA SENSO FARLO PERCHè è LOGICAMENTE GIA COMPLESSA
-- E FILTRATA. 
-- 1.Vista report corsi e media voti:

CREATE VIEW report_docenti AS
SELECT d.id_docente, d.nome, COUNT(c.id_corso) AS num_corsi, AVG(e.voto) AS media_voti
FROM docenti d
LEFT JOIN corsi c ON d.id_docente = c.id_docente
LEFT JOIN esami e ON c.id_corso = e.id_corso
GROUP BY d.id_docente;
 
 select * from report_docenti;
 
 
CREATE VIEW report_studenti AS
SELECT
  t.id_studente,
  t.nome,                    -- QUI SELEZIONE LE MEDIE GIà CALCOLATE DALLA FUNZIONE T.MEDIVOTI
  t.cognome,
  t.media_voti,
  CASE
    WHEN t.media_voti IS NULL THEN 'Nessun esame'               
    WHEN t.media_voti < 18 THEN 'Insufficiente'                 -- CONDIZIONI DEL RENDIMENTO
    WHEN t.media_voti BETWEEN 18 AND 26 THEN 'Sufficiente'
    ELSE 'Ottimo'
  END AS fascia_rendimento                              -- CREO UNA COLONNA CHIAMATA FASCIA RENDIMENTO
FROM (
  SELECT
    s.id_studente,
    s.nome,                                             -- inizo una subquery (una tabella temporanea) che chiamo t
    s.cognome,
    media_studente(s.id_studente) AS media_voti          -- per ogni studente chiami la funzione e ottieni la media
  FROM studenti s                                        -- prendi tutti gli studenti
) t;


CREATE VIEW report_studenti AS
SELECT
  s.id_studente,
  s.nome,
  s.cognome,
  media_studente(s.id_studente) AS media_voti,
  -- @media_voti := media_studente(s.id_studente)
  CASE
    WHEN media_studente(s.id_studente) < 18 THEN 'Insufficiente'
    WHEN media_studente(s.id_studente) BETWEEN 18 AND 26 THEN 'Sufficiente'
    ELSE 'Ottimo'
  END AS fascia_rendimento
FROM studenti s;
CREATE VIEW report_studenti AS
 
SELECT s.id_studente, s.nome, s.cognome,

      @media_voti := media_studente(s.id_studente),
 
      CASE

        WHEN  @media_voti < 18 THEN 'Insufficiente'

        WHEN  @media_voti BETWEEN 18 AND 26 THEN 'Sufficiente'

        ELSE 'Ottimo'

      END AS fascia_rendimento

FROM studenti s
 
GROUP BY s.id_studente;
 