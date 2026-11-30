
# CinéFiche

Projet de fin de session — 420-725-AH, Développement d'application iOS
Collège Ahuntsic — Drabo Adam Abdoul-Karim

## Ce que fait le projet

CinéFiche est une application iOS qui combine un catalogue de films et un journal de visionnage personnel.

L'utilisateur recherche des films via l'API TMDb (The Movie Database) et consulte leur fiche détaillée : affiche, titre, année de sortie, note et synopsis. Pour chaque film, il peut créer ses propres fiches de visionnage (note, commentaire, date), sauvegardées localement avec Core Data.

### Les deux types de données

- **Entité API** : un film, téléchargé depuis TMDb. L'utilisateur ne le crée pas, il le consulte.
- **Fiche** : un visionnage personnel, créé par l'utilisateur à propos d'un film précis. Sauvegardé uniquement en local, jamais sur Internet.

La relation entre les deux est **one-to-many** : un film peut avoir plusieurs visionnages.

### Fonctionnement général

- Au lancement, un écran d'accueil (splash) s'affiche brièvement avant l'application.
- L'onglet **Recherche** affiche par défaut les films populaires du moment sous forme de grille. Une recherche par titre affiche les résultats correspondants sous forme de liste.
- Un clic sur un film ouvre sa **vue de détail**, qui présente les informations du film et les visionnages déjà enregistrés, avec la possibilité d'en ajouter un nouveau.
- L'onglet **Ma liste** regroupe les films pour lesquels au moins une fiche de visionnage a été créée.
- La suppression d'un visionnage se fait depuis sa vue de détail, avec une alerte de confirmation. Elle ne supprime que la fiche : le film reste enregistré.

### Technologies

SwiftUI, Core Data, async/await, Codable, API TMDb.

## Correspondance fichier → rôle

### Point d'entrée

| Fichier | Rôle |
|---|---|
| `CineficheApp.swift` | Point d'entrée de l'application (`@main`). Injecte le contexte Core Data dans l'environnement et applique le thème global (mode sombre, couleur d'accent jaune). Affiche `SplashView` au démarrage. |

### Models

| Fichier | Rôle |
|---|---|
| `FilmObject.swift` | Modèle du film provenant de l'API TMDb, conforme à `Codable`, `Identifiable` et `Hashable`. Le `CodingKeys` fait la correspondance entre les noms JSON (snake_case) et les propriétés Swift (camelCase). Contient également `FilmResponse`, la structure qui enveloppe la réponse de l'API et contient le tableau de résultats. |
| `Cinefiche.xcdatamodeld` | Modèle Core Data. Contient l'entité `FilmEntity` (film persisté : id, title, posterPath) et l'entité `VisionnageEntity` (fiche de visionnage : note, commentaire, dateVue, dateCreation), liées par une relation one-to-many. |
| `Persistence.swift` | `PersistenceController` : met en place la pile Core Data (`NSPersistentContainer`) et expose le contexte utilisé dans toute l'application. |

### Services

| Fichier | Rôle |
|---|---|
| `NetworkService.swift` | Service réseau générique. Exécute la requête HTTP, vérifie que le code de réponse est un succès (200-299) et décode le JSON dans le type demandé. Contient également l'énumération `NetworkError` (`invalidURL`, `invalidResponse`). |
| `FilmFetch.swift` | Couche spécifique à l'API TMDb. Construit les URL (recherche de films et films populaires) avec la clé d'API, puis délègue l'appel réseau à `NetworkService`. Retourne un tableau de `FilmObject`. |

### ViewModels

| Fichier | Rôle |
|---|---|
| `SearchViewModel.swift` | Classe `@Observable` qui orchestre la recherche de films et le chargement des films populaires. Gère les trois états de l'appel réseau : chargement (`isLoading`), erreur (`errorMessage`) et succès (`results`). Distingue les différentes sources d'erreur (réseau, décodage, réponse serveur). |

### Views

| Fichier | Rôle |
|---|---|
| `SplashView.swift` | Écran de lancement affiché au démarrage : logo et nom de l'application. Bascule automatiquement vers `MainTabView` après un court délai. |
| `MainTabView.swift` | Vue racine de l'application. `TabView` contenant deux onglets (Recherche et Ma liste), chacun avec son propre `NavigationStack`. |
| `SearchView.swift` | **Vue 1 — Recherche.** Champ de recherche déclenchant un appel à l'API TMDb. Affiche les films populaires en grille lorsque aucune recherche n'est en cours, et les résultats de recherche en liste sinon. Gère l'affichage des trois états (chargement, erreur, succès) et déclare la destination de navigation vers la vue de détail. |
| `FilmGridCell.swift` | Cellule utilisée dans la grille des films populaires : affiche du film et titre. |
| `FilmRow.swift` | Ligne utilisée dans la liste des résultats de recherche : affiche, titre, année et note. |
| `FilmDetailView.swift` | **Vue 3 — Détail unifié.** Présente les informations complètes d'un film (affiche, titre, année, note, synopsis), la liste des visionnages associés et l'option d'en ajouter un nouveau. |
| `MaListeView.swift` | **Vue 2 — Contenu personnalisé.** Affiche les films pour lesquels au moins une fiche de visionnage a été créée (affiche et titre uniquement, la relation étant one-to-many). |

## Navigation

L'application utilise exclusivement la navigation par valeur (`NavigationLink(value:)` associé à `.navigationDestination(for:)`), conformément à la méthode vue en cours. Chaque onglet du `TabView` possède son propre `NavigationStack`.

## Configuration

L'application nécessite une clé d'API TMDb, définie dans `FilmFetch.swift`.

## Configuration de la clé API

1. Créer une clé API gratuite sur https://www.themoviedb.org/settings/api
2. Copier `Secrets.swift.example` dans `Cinefiche/Service/Secrets.swift`
3. Remplacer `YOUR_TMDB_API_KEY` par sa clé

