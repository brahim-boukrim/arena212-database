USE arena212_db;

select pseudo ,joueurs.ville,count(tournoi_id) from joueurs
left join inscriptions on joueur_id=joueurs.id   and classement_final=1
left join tournois on tournoi_id=tournois.id
group by joueur_id,pseudo
order by count(tournoi_id) desc;