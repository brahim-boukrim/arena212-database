USE arena212_db;

SELECT id, nom, date_tournoi, statut FROM tournois WHERE statut = 'a_venir';

INSERT INTO inscriptions (joueur_id, tournoi_id)
SELECT 7, id FROM tournois WHERE id = 8 AND statut = 'a_venir';

SELECT joueur_id, date_inscription,
(SELECT nom FROM tournois WHERE id = inscriptions.tournoi_id) AS nom,
(SELECT statut FROM tournois WHERE id = inscriptions.tournoi_id) AS statut
FROM inscriptions
WHERE joueur_id = 7
AND tournoi_id = 8;

SELECT id, nom, statut FROM tournois WHERE id = 7;

UPDATE tournois
SET statut = 'en_cours'
WHERE id = 7 AND statut = 'a_venir';

SELECT id, nom, statut FROM tournois WHERE id = 6;

UPDATE tournois
SET statut = 'termine'
WHERE id = 6 AND statut = 'en_cours';

SELECT joueur_id, tournoi_id, classement_final, points_gagnes
FROM inscriptions
WHERE joueur_id = 11 AND tournoi_id = 6;

UPDATE inscriptions
SET classement_final = 1, points_gagnes = 100
WHERE joueur_id = 11 AND tournoi_id = 6;

SELECT * FROM inscriptions WHERE tournoi_id = 6 

SELECT joueur_id, tournoi_id, date_inscription
FROM inscriptions
WHERE joueur_id = 10 AND tournoi_id = 8;

DELETE FROM inscriptions
WHERE joueur_id = 10 AND tournoi_id = 8;