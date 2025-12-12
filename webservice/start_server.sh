#!/bin/bash

# Script pour démarrer un serveur PHP simple
# Ce script démarre un serveur PHP sur le port 3000 avec un routeur

echo "🚀 Démarrage du serveur PHP..."
echo "📍 Le serveur sera accessible sur: http://localhost:3000"
echo "📍 API disponible sur: http://localhost:3000/api/pizzas"
echo ""
echo "Appuyez sur Ctrl+C pour arrêter le serveur"
echo ""

# Démarrer le serveur PHP avec le routeur
cd "$(dirname "$0")"
php -S localhost:3000 router.php

