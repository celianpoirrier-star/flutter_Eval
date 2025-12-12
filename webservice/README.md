# Configuration du Web Service

Ce dossier contient les fichiers nécessaires pour mettre en place le web service PHP.

## Installation

1. **Installer un serveur web** (Apache, Nginx, etc.) :
   - **Windows** : WAMP, XAMPP, EasyPHP
   - **Linux** : LAMP
   - **Mac** : XAMPP, MAMP

2. **Copier les fichiers** :
   - Copier le dossier `api` dans le répertoire racine de votre serveur web (ex: `htdocs` pour XAMPP, `www` pour WAMP)
   - Créer le dossier `static/images/pizzas/` dans le répertoire racine
   - Copier les images des pizzas dans `static/images/pizzas/`

3. **Vérifier l'accès** :
   - Ouvrir dans un navigateur : `http://localhost/api/pizzas`
   - Vous devriez voir du JSON avec les données des pizzas

## Configuration pour l'émulateur Android

Dans le code Flutter, l'URL utilisée est `http://10.0.2.2/api/pizzas` car :
- `10.0.2.2` est l'adresse IP spéciale qui représente `localhost` depuis l'émulateur Android
- Pour iOS, vous pouvez utiliser `http://localhost/api/pizzas` ou `http://127.0.0.1/api/pizzas`
- Pour un appareil physique, utilisez l'IP de votre machine sur le réseau local

## Structure des répertoires

```
racine_serveur_web/
├── api/
│   └── pizzas/
│       └── index.php
└── static/
    └── images/
        └── pizzas/
            ├── pizza-bbq.jpg
            ├── pizza-hawai.jpg
            ├── pizza-spinach.jpg
            └── pizza-vegetable.jpg
```

## Notes

- Si votre serveur web utilise un port différent (ex: 8080), modifiez l'URL dans `PizzeriaService` : `http://10.0.2.2:8080/api/pizzas`
- Assurez-vous que les images sont accessibles via l'URL complète dans le JSON retourné par le PHP

