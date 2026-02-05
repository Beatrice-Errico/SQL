use universita;
ALTER TABLE iscrizioni ADD COLUMN stato varchar(100);
SET SQL_SAFE_UPDATES = 0;
SELECT * FROM ISCRIZIONI WHERE id_studente=4;
select * from esami where id_studente =4;
UPDATE ISCRIZIONI SET stato='In corso';
INSERT INTO ISCRIZIONI(id_studente,id_corso,data_iscrizione,stato) VALUES(4,3,default,'In Corso');
INSERT INTO ESAMI(id_studente,id_corso,voto,data_esame) VALUES(4,3,28,default);
SHOW triggers;
Select * from docenti;

INSERT INTO DOCENTI(nome,cognome,email,id_dipartimento) VALUES ('insegnante','ditest','mailtest',2);
DELETE FROM DOCENTI where id_docente=12;
select * from docenti;