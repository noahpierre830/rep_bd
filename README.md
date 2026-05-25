# rep_bd
Afficher la structure de la table 
Use creations_annie;
DESCRIBE Client;
DESCRIBE Employe;
DESCRIBE Commande;
Describe Paiement;

Afficher les contenus de la table
SELECT * FROM Client;
SELECT * FROM Paiement;
SELECT * FROM Employe;
SELECT * FROM Commande;

Requete de jointure
1) Jointure Client et Commande pour afficher les clients avec leurs commandes.

SELECT Client.nom,
       Client.prenom,
       Commande.id_commande,
       Commande.date_commande
FROM Client
INNER JOIN Commande
ON Client.id_client = Commande.id_client;

Pourquoi utiliser cette jointure ?
Parce que :
les informations du client sont dans Client,
les commandes sont dans Commande.

2) Jointure Employe et Commande pour afficher les employés ayant traité les commandes.

SELECT Employe.nom,
       Employe.prenom,
       Employe.poste,
       Commande.id_commande
FROM Employe
INNER JOIN Commande
ON Employe.id_employe = Commande.id_employe;

Pourquoi ?
Pour savoir quel employé a traité chaque commande.

3) Jointure Commande et Paiement pour afficher les paiements des commandes.

SELECT Commande.id_commande,
       Commande.date_commande,
       Paiement.montant,
       Paiement.mode_paiement
FROM Commande
INNER JOIN Paiement
ON Commande.id_commande = Paiement.id_commande;

Pourquoi ?
Parce que :
la commande contient les informations de vente,
le paiement contient les informations financières.

4) Jointure complète des 4 tables pour afficher :
client,commande,employé,paiement.
SELECT Client.nom,
       Client.prenom,
       Commande.id_commande,
       Commande.date_commande,
       Employe.poste,
       Paiement.montant,
       Paiement.mode_paiement

FROM Commande

INNER JOIN Client
ON Commande.id_client = Client.id_client

INNER JOIN Employe
ON Commande.id_employe = Employe.id_employe

INNER JOIN Paiement
ON Commande.id_commande = Paiement.id_commande;

Pourquoi cette jointure est importante ?
Elle permet d’obtenir toutes les informations d’une vente dans une seule requête :
nom du client,
commande effectuée,
employé responsable,
montant payé,
mode de paiement.

Créer les utilisateurs
1)CREATE USER 'user1'@'localhost' IDENTIFIED BY 'pass1';
2)CREATE USER 'user2'@'localhost' IDENTIFIED BY 'pass2';
3)CREATE USER 'user3'@'localhost' IDENTIFIED BY 'pass3';
4)CREATE USER 'user4'@'localhost' IDENTIFIED BY 'pass4';
5)CREATE USER 'user5'@'localhost' IDENTIFIED BY 'pass5';

Donner les privilèges
1)GRANT ALL PRIVILEGES ON creations_annie.* TO 'user1'@'localhost';
2)GRANT ALL PRIVILEGES ON creations_annie.* TO 'user2'@'localhost';
3)GRANT ALL PRIVILEGES ON creations_annnie.* TO 'user3'@'localhost';

Retirer les privilèges
1)REVOKE ALL PRIVILEGES
ON creations_annie.Client
FROM 'user3'@'localhost';
2)REVOKE ALL PRIVILEGES
ON creations_annie.Employe
FROM 'user3'@'localhost';

Modifier les mots de passe
1)ALTER USER 'user1'@'localhost'
IDENTIFIED BY 'newpass1';
2)ALTER USER 'user2'@'localhost'
IDENTIFIED BY 'newpass2';







