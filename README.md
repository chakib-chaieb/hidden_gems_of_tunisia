# Hidden Gems of Tunisia

Plateforme web communautaire pour découvrir et partager les lieux méconnus de la Tunisie. Les utilisateurs proposent un lieu, les autres votent et commentent, et un administrateur valide les publications avant leur mise en ligne.

## Fonctionnalités
- Inscription, connexion et déconnexion (session HTTP).
- Publication d'un lieu : titre, description, catégorie, région, coordonnées GPS, photo de couverture.
- Exploration des lieux approuvés, page de détail, votes (un vote par utilisateur) et commentaires.
- Profil utilisateur.
- Tableau de bord administrateur : lieux en attente de validation, nombre total de lieux et d'utilisateurs.

## Technologies
Java EE (Servlets, JSP), JDBC, MySQL 8, Eclipse (projet web dynamique), CSS.

## Architecture (MVC)
```
com.hgt
├── servlet/   contrôleurs (Home, Explore, GemDetail, Login, Register, Submit, Vote, Comment, Profile, Admin, Logout)
├── dao/       accès aux données : GemDAO, UserDAO, CommentDAO, VoteDAO
├── model/     Gem, User, Comment
├── filter/    AuthFilter : protège /submit, /vote, /comment, /profile et /admin/*
└── util/      DBConnection (JDBC)
webapp/views/  vues JSP    webapp/admin/  tableau de bord
```
`AuthFilter` redirige vers la page de connexion les visiteurs non connectés, et réserve `/admin` au rôle `admin`. Les mots de passe sont stockés hachés (SHA-256).

## Base de données
Base MySQL `hidden_gems_db` avec les tables `users`, `gems`, `comments` et `votes` (le script SQL n'est pas encore versionné). La connexion se règle dans `src/main/java/com/hgt/util/DBConnection.java`.

## Lancer le projet
1. Créer la base `hidden_gems_db` et ses tables.
2. Adapter l'URL, l'utilisateur et le mot de passe dans `DBConnection.java`.
3. Importer le projet dans Eclipse et le déployer sur Apache Tomcat (Servlet API `javax.servlet`).
4. Ouvrir l'application depuis le contexte déployé.

## Auteur
Chakib Chaieb
