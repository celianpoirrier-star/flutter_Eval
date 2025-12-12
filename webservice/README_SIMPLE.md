# ✅ Solution Simple - Port 3000

## 🚀 Démarrer le serveur (UNE SEULE COMMANDE)

```bash
cd /Users/celianmartin/EPSI/Flutter/pizzeria/webservice
./gestion_serveur.sh start
```

Le serveur démarre sur **http://localhost:3000**

## 🛑 Arrêter le serveur

```bash
cd /Users/celianmartin/EPSI/Flutter/pizzeria/webservice
./gestion_serveur.sh stop
```

## ✅ Vérifier que ça fonctionne

```bash
./gestion_serveur.sh test
```

Vous devriez voir du JSON avec 4 pizzas.

## 📱 Lancer l'application Flutter

Dans un **autre terminal** :

```bash
cd /Users/celianmartin/EPSI/Flutter/pizzeria
flutter run
```

## ⚠️ IMPORTANT

1. **Le serveur DOIT être démarré AVANT de lancer Flutter**
2. **Gardez le serveur ouvert** pendant que vous testez l'app
3. Si ça ne marche pas, faites un **hot restart** dans Flutter (R dans le terminal)
4. **Port utilisé : 3000** (changé depuis 8000 car ce port était occupé)

## 🔧 Commandes utiles

- `./gestion_serveur.sh status` - Voir si le serveur tourne
- `./gestion_serveur.sh restart` - Redémarrer le serveur
- `./gestion_serveur.sh test` - Tester l'API

## 🔍 Vérifier la connexion

Si l'application ne se connecte pas :
1. Vérifiez que le serveur tourne : `./gestion_serveur.sh status`
2. Testez l'API : `curl http://localhost:3000/api/pizzas`
3. Dans Flutter, faites un **hot restart** (R majuscule)

---

**Le serveur est configuré sur le port 3000 et fonctionne !** 🎉

