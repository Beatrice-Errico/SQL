-- CANCELLAZIONE FISICA E CANCELLAZIONE LOGICA
-- La cancellazione logica è il metodo migliore da usare perchè 

## LOGICA
UPDATE studenti
SET attivo = false
where id_studente = 28;
##altri elementi utili-> data creazione/data ultima modifica
##chi è stata disattivata->utente(programmatore)


-- ============================================================
-- MOLTO IMPORTANTE - come non essere sostituibile - molto importante
-- ============================================================
alter table studenti
add column data_creazione date,
add column data_ultima_modifica date,
add column id_programmatore INT;
-- ============================================================
-- MOLTO IMPORTANTE
-- ============================================================


##FISICA
alter table studenti add
column attivo bool default (true);

select count(*) as numero_attivi
from studenti    -- id 28
where attivo = true;
