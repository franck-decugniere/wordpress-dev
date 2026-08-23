# WordPress Dev Runtime

Runtime WordPress Docker générique pour le développement de plugins et thèmes.

## Prérequis

Installer uniquement :

- Docker Desktop
- Git

Le runtime fournit :

- WordPress
- PHP 8.4
- Apache
- MariaDB
- phpMyAdmin
- WP-CLI
- Composer
- Xdebug
- PHPUnit via Composer dans les projets qui le déclarent

## Démarrage

```bash
docker compose up -d --build
```

WordPress :

http://localhost:8080

phpMyAdmin :

http://localhost:8081

Base :

- serveur : `db`
- base : `wordpress`
- utilisateur : `wordpress`
- mot de passe : `wordpress`

## Ajouter un plugin

Placer le plugin dans :

```text
plugins/mon-plugin/
```

Il sera automatiquement visible dans :

```text
wp-content/plugins/mon-plugin
```

Le code du plugin reste donc sur la machine hôte et peut être édité avec VS Code, PhpStorm ou IntelliJ.

## WP-CLI

Les commandes WP-CLI utilisent le profil `tools`.

Exemple :

```bash
docker compose run --rm wpcli plugin list
```

```bash
docker compose run --rm wpcli core version
```

```bash
docker compose run --rm wpcli theme list
```

## Installer WordPress automatiquement

Après le premier démarrage :

```bash
docker compose run --rm wpcli core install \
  --url=http://localhost:8080 \
  --title="WordPress Dev" \
  --admin_user=admin \
  --admin_password=admin \
  --admin_email=admin@example.test
```

## Xdebug

Le port Xdebug est le port 9003.

Avec Docker Desktop, `host.docker.internal` permet au conteneur de joindre l'IDE sur Windows et macOS.

Configuration recommandée dans l'IDE :

- host : `localhost`
- port : `9003`
- IDE key : `PHPSTORM` ou celle de ton IDE

Pour VS Code, installer l'extension PHP Debug et écouter sur le port 9003.

## Composer

Composer est installé dans l'image PHP.

Entrer dans le conteneur :

```bash
docker compose exec wordpress bash
```

Puis :

```bash
composer --version
```

Pour un plugin disposant de son propre composer.json :

```bash
cd /var/www/html/wp-content/plugins/mon-plugin
composer install
```

## PHPUnit

Il est recommandé que chaque plugin gère sa propre version de PHPUnit dans son `composer.json`.

Exemple :

```bash
cd plugins/mon-plugin
composer install
vendor/bin/phpunit
```

## Arrêt

```bash
docker compose down
```

Les données WordPress et MariaDB sont conservées dans les volumes Docker.

## Suppression complète

Attention : cette commande supprime les données de la base et de WordPress.

```bash
docker compose down -v
```

## Changer de version PHP

Modifier :

```dotenv
PHP_VERSION=8.4
```

dans `.env`, puis :

```bash
docker compose build --no-cache
docker compose up -d
```

## Structure

```text
wordpress-dev/
├── compose.yaml
├── .env
├── .gitignore
├── README.md
├── docker/
│   ├── php/
│   │   ├── Dockerfile
│   │   └── conf.d/
│   │       ├── dev.ini
│   │       └── xdebug.ini
│   └── wpcli/
│       └── Dockerfile
├── plugins/
│   └── .gitkeep
├── themes/
│   └── .gitkeep
└── uploads/
    └── .gitkeep
```

## Windows et macOS

Le même dépôt peut être utilisé sur les deux systèmes :

```bash
git clone <repository>
cd wordpress-dev
docker compose up -d --build
```

Docker Desktop utilise automatiquement l'architecture adaptée à la machine (`amd64` ou `arm64`) lorsque les images la supportent.
