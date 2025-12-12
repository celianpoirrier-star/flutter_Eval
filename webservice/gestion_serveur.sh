#!/bin/bash

# Script de gestion du serveur PHP

SERVER_PID_FILE="/tmp/pizzeria_server.pid"
SERVER_LOG="/tmp/php_server.log"

case "$1" in
    start)
        if [ -f "$SERVER_PID_FILE" ]; then
            OLD_PID=$(cat "$SERVER_PID_FILE")
            if ps -p "$OLD_PID" > /dev/null 2>&1; then
                echo "⚠️  Le serveur tourne déjà (PID: $OLD_PID)"
                echo "   Utilisez './gestion_serveur.sh stop' pour l'arrêter"
                exit 1
            fi
        fi
        
        echo "🚀 Démarrage du serveur PHP..."
        cd "$(dirname "$0")"
        nohup php -S localhost:3000 router.php > "$SERVER_LOG" 2>&1 &
        SERVER_PID=$!
        echo $SERVER_PID > "$SERVER_PID_FILE"
        sleep 1
        
        if ps -p "$SERVER_PID" > /dev/null 2>&1; then
            echo "✅ Serveur démarré avec succès (PID: $SERVER_PID)"
            echo "📍 URL: http://localhost:3000"
            echo "📍 API: http://localhost:3000/api/pizzas"
            echo ""
            echo "📋 Logs: tail -f $SERVER_LOG"
            echo "🛑 Arrêter: ./gestion_serveur.sh stop"
        else
            echo "❌ Erreur lors du démarrage"
            cat "$SERVER_LOG"
            exit 1
        fi
        ;;
    
    stop)
        if [ -f "$SERVER_PID_FILE" ]; then
            SERVER_PID=$(cat "$SERVER_PID_FILE")
            if ps -p "$SERVER_PID" > /dev/null 2>&1; then
                kill "$SERVER_PID" 2>/dev/null
                echo "🛑 Serveur arrêté (PID: $SERVER_PID)"
            else
                echo "⚠️  Le serveur ne tourne pas"
            fi
            rm -f "$SERVER_PID_FILE"
        else
            echo "⚠️  Fichier PID introuvable, arrêt de tous les serveurs PHP..."
            pkill -f "php -S localhost:3000"
        fi
        ;;
    
    restart)
        $0 stop
        sleep 1
        $0 start
        ;;
    
    status)
        if [ -f "$SERVER_PID_FILE" ]; then
            SERVER_PID=$(cat "$SERVER_PID_FILE")
            if ps -p "$SERVER_PID" > /dev/null 2>&1; then
                echo "✅ Serveur actif (PID: $SERVER_PID)"
                echo "📍 Test: curl http://localhost:3000/api/pizzas"
            else
                echo "❌ Serveur inactif"
            fi
        else
            echo "❌ Serveur inactif"
        fi
        ;;
    
    test)
        echo "🧪 Test de l'API..."
        curl -s http://localhost:3000/api/pizzas | head -c 200
        echo ""
        ;;
    
    *)
        echo "Usage: $0 {start|stop|restart|status|test}"
        exit 1
        ;;
esac

