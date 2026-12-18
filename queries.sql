USE arena212_db;

-- -- niv 1
-- select * from joueurs ;

-- select pseudo,ville from joueurs;

-- select distinct ville from joueurs;

-- -- niv 2
-- select * from tournois where statut='a_venir';

-- select * from joueurs where ville='Casablanca' or ville ='Rabat';

-- select * from tournois where prize_pool_dh>5000;

-- select * from tournois where date_tournoi>'2026-12-1' and date_tournoi<'2027-01-01';

-- select * from joueurs where pseudo like'%king%';

-- -- niv3
-- select * from tournois order by date_tournoi desc;

-- select * from tournois order by prize_pool_dh desc limit 3;

-- select * from joueurs order by date_inscription desc limit 5;

-- --niv4
-- select count(*) from joueurs;

-- select sum(prize_pool_dh),avg(prize_pool_dh),min(prize_pool_dh),max(prize_pool_dh) from tournois;

-- select count(*) from inscriptions where tournoi_id=1;

-- --niv5
-- select ville,count(*) from joueurs group by ville;

-- select jeu_id,count(*) from tournois group by jeu_id;

-- select ville from joueurs group by ville having count(*)>3;

-- --niv6
-- select nom,titre from tournois inner join jeux on tournois.jeu_id=jeux.id;

-- select 'Open Casablanca Valorant',pseudo from joueurs inner join inscriptions on joueurs.id=inscriptions.joueur_id where inscriptions.tournoi_id=2;

-- select pseudo,nom,titre from joueurs inner join inscriptions on joueurs.id=inscriptions.joueur_id inner join tournois on inscriptions.tournoi_id=tournois.id inner join jeux on jeux.id=tournois.jeu_id;

-- select pseudo,nom,date_tournoi from joueurs inner join inscriptions on joueurs.id=inscriptions.joueur_id inner join tournois on tournois.id=inscriptions.tournoi_id where statut='a_venir';

-- select pseudo,nom,points_gagnes from joueurs inner join inscriptions on joueurs.id=inscriptions.joueur_id inner join tournois on tournois.id=inscriptions.tournoi_id where statut='termine' and classement_final=1 ;

-- --niv7
-- SELECT tournois.nom, COUNT(inscriptions.joueur_id) FROM tournois
-- LEFT JOIN inscriptions ON inscriptions.tournoi_id = tournois.id
-- GROUP BY tournois.id;

-- select titre,count(jeu_id) from tournois  
-- right join jeux on tournois.jeu_id=jeux.id
-- group by jeux.id;

-- select pseudo,count(tournoi_id) from joueurs
-- left join inscriptions on joueur_id=joueurs.id
-- group by joueurs.id;

-- select pseudo from joueurs
-- left join inscriptions on joueurs.id=joueur_id
-- left join tournois on tournoi_id=tournois.id
-- where statut='termine'
-- group by joueurs.id
-- having count(tournois.id)>2;


-- select ville ,sum(points_gagnes) from joueurs 
-- left join inscriptions on joueurs.id=joueur_id
-- group by ville;

-- select titre,sum(prize_pool_dh) from jeux
-- left join tournois on jeu_id=jeux.id
-- group by jeux.id;