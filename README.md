# Mobile API Starter

Starter Symfony pour le backend d'une application mobile. Il inclut une landing page, un endpoint de santé, une documentation OpenAPI/Swagger générée automatiquement et une stack Docker avec MySQL.

## Prérequis

- Docker avec Compose v2.24.4 ou supérieur

## Démarrer en développement

```bash
docker compose up --build
```

Puis ouvrez :

- Landing page : http://localhost:8080
- Documentation interactive : http://localhost:8080/api/doc
- Contrat OpenAPI JSON : http://localhost:8080/api/doc.json
- Health check : http://localhost:8080/api/health

Le code source est monté dans le conteneur : les changements PHP et Twig sont disponibles sans reconstruire l'image. Pour exécuter Symfony dans le conteneur :

```bash
docker compose exec app php bin/console
docker compose exec app composer install
docker compose exec app php bin/console doctrine:migrations:migrate
```

Pour arrêter et supprimer les conteneurs :

```bash
docker compose down
```

Pour supprimer aussi les données MySQL locales :

```bash
docker compose down -v
```

## Démarrer en production

Définissez les secrets dans votre environnement ou dans un fichier `.env.local` non versionné. Compose ne lit pas automatiquement `.env.local` pour interpoler ses variables : chargez ce fichier avec `--env-file` dans chaque commande de production. Exemple de contenu :

```bash
export APP_SECRET='replace-with-a-long-random-secret'
export DATABASE_URL='mysql://app:strong-password@database:3306/app?serverVersion=8.4&charset=utf8mb4'
export MYSQL_PASSWORD='strong-password'
export MYSQL_ROOT_PASSWORD='another-strong-password'
export HTTP_PORT=8080
```

Construisez et démarrez l'image de production :

```bash
docker compose --env-file .env.local -f compose.yaml -f compose.prod.yaml up --build -d
```

Appliquez les migrations à chaque déploiement :

```bash
docker compose --env-file .env.local -f compose.yaml -f compose.prod.yaml exec app php bin/console doctrine:migrations:migrate --no-interaction
```

Vous pouvez aussi exporter les quatre variables avant les commandes Compose, auquel cas `--env-file .env.local` n'est pas nécessaire. La cible `prod` ne contient pas Composer ni les dépendances de développement. Le serveur Nginx de production embarque également les fichiers publics, et MySQL n'est pas exposé sur l'hôte.

## Ajouter une route API documentée

Ajoutez une route sous `/api` et décrivez ses réponses avec les attributs OpenAPI :

```php
use OpenApi\Attributes as OA;

#[OA\Tag(name: 'Users')]
#[OA\Response(response: 200, description: 'Liste des utilisateurs')]
#[Route('/api/users', methods: ['GET'])]
public function list(): JsonResponse { /* ... */ }
```

La page `/api/doc` et le fichier `/api/doc.json` reflètent ces attributs automatiquement.

## Structure Docker

- `dependencies` : installe les dépendances de production.
- `dev` : image de développement avec Composer et montage du code local.
- `build` : installe le code et préchauffe le cache Symfony.
- `prod` : image légère d'exécution, sans dépendances de développement.


## Publier la page Diabest sur GitHub Pages

La page statique Diabest se trouve à la racine du dépôt et ne nécessite aucune compilation. Dans les paramètres GitHub du dépôt, ouvrez **Pages**, choisissez **Deploy from a branch**, puis sélectionnez la branche à publier et le dossier **/(root)**. Enregistrez pour lancer la publication.

Le formulaire est une démonstration côté navigateur : il ne collecte ni n'envoie les adresses e-mail. Un fournisseur de formulaire ou de liste de diffusion doit être connecté pour recevoir des inscriptions.
