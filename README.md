🚀 Examen Pratique DevOps - Déploiement Microservices sur Kubernetes
Étudiant: [Votre Nom Complet]
Matricule: [Votre Matricule]
Institution: DIT - Dakar Institute of Technology
Professeur: Mr Madické DIOP
Année scolaire: 2025/2026
Date de remise: 12 décembre 2025

📋 Table des matières
Vue d'ensemble
Architecture de l'application
Technologies utilisées
Prérequis
Structure du projet
Installation et déploiement
Tests et vérifications
Accès aux services
Commandes utiles
Résolution des problèmes
Améliorations possibles

🎯 Vue d'ensemble
Ce projet démontre le déploiement complet d'une application microservices moderne sur Kubernetes, réalisé dans le cadre de l'examen pratique DevOps au DIT.

Composants de l'application
L'application est composée de 4 microservices orchestrés par Kubernetes :

Microservice	Technologie	Replicas	Description
Base de données	PostgreSQL 15	2	Stockage persistant des données
Admin BDD	pgAdmin 4	1	Interface graphique de gestion PostgreSQL
Backend	FastAPI (Python)	2	API REST avec CRUD complet
Frontend	React 18	2	Interface utilisateur moderne
Objectifs pédagogiques
✅ Maîtriser la conteneurisation avec Docker
✅ Orchestrer des conteneurs avec Kubernetes
✅ Configurer la haute disponibilité (replicas)
✅ Gérer les secrets et configurations (ConfigMaps, Secrets)
✅ Exposer des services (ClusterIP, NodePort)
✅ Tester la résilience et la scalabilité
✅ Documenter une infrastructure cloud-native

🏗️ Architecture de l'application
┌────────────────────────────────────────────────────────────────┐
│                     KUBERNETES CLUSTER                          │
│                     (Docker Desktop)                            │
│                                                                  │
│  ┌─────────────────────┐         ┌─────────────────────┐      │
│  │   Frontend (React)  │         │   pgAdmin 4         │      │
│  │                     │         │                     │      │
│  │   • Nginx Alpine    │         │   • Gestion BDD     │      │
│  │   • 2 Replicas      │         │   • 1 Replica       │      │
│  │   • Port: 80        │         │   • Port: 80        │      │
│  │                     │         │                     │      │
│  │   NodePort: 30300   │         │   NodePort: 30200   │      │
│  └──────────┬──────────┘         └─────────────────────┘      │
│             │                                                   │
│             │ HTTP GET/POST/DELETE                             │
│             ▼                                                   │
│  ┌─────────────────────┐                                       │
│  │   Backend (FastAPI) │                                       │
│  │                     │                                       │
│  │   • Python 3.11     │                                       │
│  │   • 2 Replicas      │                                       │
│  │   • Port: 8000      │                                       │
│  │   • Load Balanced   │                                       │
│  │                     │                                       │
│  │   NodePort: 30100   │                                       │
│  └──────────┬──────────┘                                       │
│             │                                                   │
│             │ SQL (SQLAlchemy ORM)                             │
│             ▼                                                   │
│  ┌─────────────────────┐                                       │
│  │  PostgreSQL 15      │                                       │
│  │                     │                                       │
│  │   • 2 Replicas      │                                       │
│  │   • Port: 5432      │                                       │
│  │   • ClusterIP       │                                       │
│  │   • Haute dispo     │                                       │
│  │                     │                                       │
│  └─────────────────────┘                                       │
│                                                                  │
└────────────────────────────────────────────────────────────────┘
Flux de données
Utilisateur
    │
    ├─→ http://localhost:30300 (Frontend React)
    │       │
    │       └─→ Appels API REST
    │               │
    ├─→ http://localhost:30100 (Backend FastAPI)
    │       │
    │       └─→ Requêtes SQL via SQLAlchemy
    │               │
    └─→ postgres-service:5432 (PostgreSQL)
            │
            └─→ Stockage des données
🛠️ Technologies utilisées
Infrastructure et Orchestration
Technologie	Version	Rôle
Docker Desktop	24.0+	Conteneurisation + Kubernetes local
Kubernetes	v1.28+	Orchestration des conteneurs
kubectl	v1.28+	CLI pour gérer Kubernetes
Backend
Technologie	Version	Justification
Python	3.11	Langage moderne, riche écosystème
FastAPI	0.104.1	Framework web rapide, documentation auto-générée
SQLAlchemy	2.0.23	ORM puissant pour PostgreSQL
Uvicorn	0.24.0	Serveur ASGI performant
Psycopg2	2.9.9	Driver PostgreSQL pour Python
Pydantic	2.5.0	Validation des données
Frontend
Technologie	Version	Justification
React	18.2	Bibliothèque UI moderne et réactive
Node.js	18+	Runtime JavaScript
Nginx	Alpine	Serveur web léger (image < 50MB)
Base de données
Technologie	Version	Justification
PostgreSQL	15-alpine	SGBD relationnel robuste, image légère
pgAdmin	4 (latest)	Interface graphique complète
📦 Prérequis
Système d'exploitation
Windows 11 (ou Windows 10 Pro/Enterprise/Education)
Logiciels requis
Logiciel	Version minimale	Lien de téléchargement
Docker Desktop	24.0	docker.com
Git	2.40+	git-scm.com
Python	3.11+	python.org
Node.js	18+	nodejs.org
kubectl	1.28+	Inclus avec Docker Desktop
Configuration Docker Desktop
Activer Kubernetes :

Ouvrir Docker Desktop
Aller dans Settings → Kubernetes
Cocher Enable Kubernetes
Cliquer sur Apply & Restart
Attendre que l'indicateur Kubernetes soit vert
Vérifier l'installation :

Copydocker --version
kubectl version --client
kubectl cluster-info
Ressources système recommandées
RAM : 8 GB minimum (16 GB recommandé)
CPU : 4 cœurs minimum
Disque : 20 GB d'espace libre
Docker Desktop : Allouer au moins 4 GB de RAM et 2 CPUs dans les settings
📁 Structure du projet
microservices-k8s/
│
├── database/                      # Déploiement PostgreSQL (Question 1)
│   ├── configmap.yaml            # Configuration PostgreSQL
│   ├── secret.yaml               # Secrets (mots de passe)
│   ├── deployment.yaml           # Deployment 2 replicas
│   └── service.yaml              # Service ClusterIP
│
├── pgadmin/                      # Interface d'administration BDD
│   ├── deployment.yaml           # Deployment pgAdmin
│   └── service.yaml              # Service NodePort:30200
│
├── backend/                      # API REST FastAPI (Question 2)
│   ├── app/
│   │   ├── main.py              # Code FastAPI
│   │   └── __init__.py
│   ├── requirements.txt         # Dépendances Python
│   ├── Dockerfile               # Image Docker backend
│   ├── configmap.yaml           # Configuration backend
│   ├── deployment.yaml          # Deployment 2 replicas
│   └── service.yaml             # Service NodePort:30100
│
├── frontend/                     # Interface React (Question 3)
│   ├── app/
│   │   ├── src/
│   │   │   ├── App.js          # Composant principal React
│   │   │   ├── App.css         # Styles
│   │   │   └── index.js
│   │   ├── public/
│   │   │   └── index.html
│   │   └── package.json
│   ├── Dockerfile               # Multi-stage build (React + Nginx)
│   ├── deployment.yaml          # Deployment 2 replicas
│   └── service.yaml             # Service NodePort:30300
│
├── docs/                         # Documentation (Question 5)
│   ├── screenshots/             # Captures d'écran
│   ├── RAPPORT_EXAMEN_DEVOPS.md # Rapport détaillé
│   └── PRESENTATION_PLAN.md     # Plan de présentation
│
├── test-deployment.ps1           # Script de tests automatisés (Question 4)
├── README.md                     # Cette documentation
├── .gitignore                    # Fichiers à ignorer
└── LICENSE                       # Licence (optionnel)
🚀 Installation et déploiement
Étape 0 : Cloner le repository
Copy# Cloner le projet
git clone https://github.com/votre-username/microservices-k8s.git
cd microservices-k8s
📊 Question 1 : Déployer la base de données PostgreSQL
Objectifs
✅ Créer un Deployment avec 2 replicas
✅ Configurer les variables d'environnement
✅ Créer un Service ClusterIP
Déploiement
Copy# Se placer dans le dossier database
cd database

# Appliquer les configurations dans l'ordre
kubectl apply -f configmap.yaml
kubectl apply -f secret.yaml
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml

# Vérifier le déploiement
kubectl get pods -l app=postgres
kubectl get service postgres-service
Résultat attendu
NAME                                  READY   STATUS    RESTARTS   AGE
postgres-deployment-xxxxxxxxx-xxxxx   1/1     Running   0          30s
postgres-deployment-xxxxxxxxx-xxxxx   1/1     Running   0          30s

NAME               TYPE        CLUSTER-IP      EXTERNAL-IP   PORT(S)    AGE
postgres-service   ClusterIP   10.96.xxx.xxx   <none>        5432/TCP   30s
Fichiers clés
configmap.yaml : Variables d'environnement non sensibles

CopyPOSTGRES_DB: myappdb
POSTGRES_USER: admin
POSTGRES_HOST: postgres-service
POSTGRES_PORT: "5432"
secret.yaml : Mot de passe chiffré

CopyPOSTGRES_PASSWORD: SecurePassword123
deployment.yaml : 2 replicas avec health checks et resource limits

service.yaml : ClusterIP (accessible uniquement dans le cluster)

Déployer pgAdmin (Interface d'administration)
Copycd ../pgadmin

kubectl apply -f deployment.yaml
kubectl apply -f service.yaml

# Vérifier
kubectl get pods -l app=pgadmin
Accès : http://localhost:30200

Email : admin@admin.com
Password : admin
🔧 Question 2 : Déployer le Backend FastAPI
Objectifs
✅ Créer un Deployment avec 2 replicas
✅ Configurer la connexion à PostgreSQL
✅ Exposer l'API via un Service NodePort
Étape 1 : Construire l'image Docker
Copycd ../backend

# Construire l'image
docker build -t fastapi-backend:v1 .

# Vérifier que l'image est créée
docker images | findstr fastapi-backend
Étape 2 : Déployer sur Kubernetes
Copy# Appliquer les configurations
kubectl apply -f configmap.yaml
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml

# Vérifier le déploiement
kubectl get pods -l app=backend
kubectl get service backend-service

# Voir les logs
kubectl logs -l app=backend --tail=20
Étape 3 : Tester l'API
Copy# Test health check
curl http://localhost:30100/health

# Tester la page d'accueil
curl http://localhost:30100

# Voir la documentation Swagger
# Ouvrir dans le navigateur : http://localhost:30100/docs
API Endpoints disponibles
Méthode	Endpoint	Description
GET	/	Page d'accueil de l'API
GET	/health	Health check (backend + database)
GET	/items/	Récupérer tous les items
GET	/items/{id}	Récupérer un item par ID
POST	/items/	Créer un nouvel item
DELETE	/items/{id}	Supprimer un item
Résultat attendu
Copy// GET http://localhost:30100/health
{
  "status": "healthy",
  "database": "connected"
}
⚛️ Question 3 : Déployer le Frontend React
Objectifs
✅ Créer un Deployment avec 2 replicas
✅ Exposer le frontend via NodePort
✅ Vérifier l'accès depuis un navigateur
Étape 1 : Construire l'image Docker
Copycd ../frontend

# Construire l'image (peut prendre 5-10 minutes)
docker build -t react-frontend:v1 .

# Vérifier
docker images | findstr react-frontend
Étape 2 : Déployer sur Kubernetes
Copy# Appliquer les configurations
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml

# Vérifier le déploiement
kubectl get pods -l app=frontend
kubectl get service frontend-service
Étape 3 : Accéder au frontend
Ouvrir dans le navigateur : http://localhost:30300

Fonctionnalités du frontend
✅ Affichage du statut backend (healthy/error)
✅ Formulaire d'ajout d'items (nom + description)
✅ Liste dynamique des items
✅ Suppression d'items
✅ Design moderne et responsive
✅ Gestion des erreurs

Test fonctionnel complet
Ouvrir http://localhost:30300
Vérifier que le statut backend est "healthy"
Ajouter un item via le formulaire
Vérifier qu'il apparaît dans la liste
Supprimer l'item
Actualiser la page → les données persistent
✅ Question 4 : Tests et vérifications
Vue d'ensemble complète
Copy# Voir tous les objets Kubernetes
kubectl get all

# Résultat attendu :
# - 7 pods (2 postgres + 1 pgadmin + 2 backend + 2 frontend)
# - 4 services
# - 4 deployments
# - 4 replicasets
Vérifications détaillées
1. État des Pods

Copykubectl get pods
kubectl describe pod <nom-du-pod>
2. État des Deployments

Copykubectl get deployments
kubectl describe deployment postgres-deployment
kubectl describe deployment backend-deployment
kubectl describe deployment frontend-deployment
3. État des Services

Copykubectl get services
kubectl describe service backend-service
4. État des ReplicaSets

Copykubectl get replicasets
Tests de communication
Backend ↔ Database

Copy# Test de connexion
curl http://localhost:30100/health

# Résultat attendu :
# {"status":"healthy","database":"connected"}
Frontend ↔ Backend

Copy# Créer un item via l'API
curl -X POST http://localhost:30100/items/ `
  -H "Content-Type: application/json" `
  -d '{"name":"Test Item","description":"Created via curl"}'

# Récupérer les items
curl http://localhost:30100/items/
Script de tests automatisés
Copy# Exécuter tous les tests
.\test-deployment.ps1
Ce script vérifie automatiquement :

✅ État de tous les pods
✅ État des deployments et services
✅ Connexion backend → database
✅ Fonctionnement de l'API
✅ Accessibilité du frontend
✅ Accessibilité de pgAdmin
✅ Logs des composants
Tests de résilience
Test 1 : Auto-healing (auto-guérison)

Copy# Supprimer un pod backend
kubectl delete pod -l app=backend --force --grace-period=0

# Attendre 5 secondes
Start-Sleep -Seconds 5

# Vérifier que Kubernetes a recréé le pod
kubectl get pods -l app=backend
Résultat attendu : Le pod est automatiquement recréé par Kubernetes.

Test 2 : Scalabilité

Copy# Augmenter à 3 replicas
kubectl scale deployment backend-deployment --replicas=3

# Vérifier
kubectl get pods -l app=backend

# Revenir à 2 replicas
kubectl scale deployment backend-deployment --replicas=2
Test 3 : Load Balancing

Copy# Envoyer plusieurs requêtes
for ($i=1; $i -le 10; $i++) {
    curl http://localhost:30100/
}

# Observer les logs de différents pods répondant
kubectl logs -l app=backend --tail=20
🌐 Accès aux services
URLs d'accès
Service	URL	Description	Credentials
Frontend	http://localhost:30300	Interface utilisateur React	-
Backend API	http://localhost:30100	API REST FastAPI	-
API Docs (Swagger)	http://localhost:30100/docs	Documentation interactive	-
pgAdmin	http://localhost:30200	Gestion de la base de données	Email: admin@admin.com
Password: admin
Configuration de pgAdmin
Pour connecter pgAdmin à la base de données PostgreSQL :

Ouvrir http://localhost:30200
Se connecter avec les credentials ci-dessus
Clic droit sur Servers → Register → Server
Onglet General :
Name : PostgreSQL Microservices
Onglet Connection :
Host : postgres-service
Port : 5432
Maintenance database : myappdb
Username : admin
Password : SecurePassword123
Sauvegarder
Vous pouvez maintenant explorer la table items et voir les données en temps réel.

📝 Commandes utiles
Gestion des Pods
Copy# Lister tous les pods
kubectl get pods

# Lister avec plus de détails
kubectl get pods -o wide

# Filtrer par label
kubectl get pods -l app=backend

# Voir les logs d'un pod
kubectl logs <nom-du-pod>

# Suivre les logs en temps réel
kubectl logs -f <nom-du-pod>

# Logs de tous les pods d'un deployment
kubectl logs -l app=backend --tail=50

# Se connecter à un pod (bash)
kubectl exec -it <nom-du-pod> -- /bin/bash

# Exécuter une commande dans un pod
kubectl exec <nom-du-pod> -- env

# Supprimer un pod
kubectl delete pod <nom-du-pod>
Gestion des Deployments
Copy# Lister les deployments
kubectl get deployments

# Détails d'un deployment
kubectl describe deployment backend-deployment

# Scaler un deployment
kubectl scale deployment backend-deployment --replicas=3

# Mettre à jour l'image d'un deployment
kubectl set image deployment/backend-deployment backend=fastapi-backend:v2

# Voir l'historique des rollouts
kubectl rollout history deployment/backend-deployment

# Rollback au deployment précédent
kubectl rollout undo deployment/backend-deployment

# Redémarrer un deployment (recréer tous les pods)
kubectl rollout restart deployment/backend-deployment
Gestion des Services
Copy# Lister les services
kubectl get services

# Détails d'un service
kubectl describe service backend-service

# Supprimer un service
kubectl delete service backend-service
Debugging
Copy# Décrire un objet (voir les events)
kubectl describe pod <nom-du-pod>
kubectl describe deployment <nom-du-deployment>

# Voir tous les événements du cluster
kubectl get events --sort-by=.metadata.creationTimestamp

# Voir les événements récents
kubectl get events --sort-by=.metadata.creationTimestamp | Select-Object -Last 20

# Vérifier l'utilisation des ressources (si metrics-server est installé)
kubectl top pods
kubectl top nodes
Configuration et Secrets
Copy# Lister les ConfigMaps
kubectl get configmaps

# Voir le contenu d'un ConfigMap
kubectl describe configmap postgres-config

# Lister les Secrets
kubectl get secrets

# Voir le contenu d'un Secret (encodé en base64)
kubectl get secret postgres-secret -o yaml
Nettoyage
Copy# Supprimer tous les objets d'un dossier
kubectl delete -f database/
kubectl delete -f pgadmin/
kubectl delete -f backend/
kubectl delete -f frontend/

# Ou supprimer tout dans le namespace par défaut
kubectl delete all --all

# Supprimer les ConfigMaps et Secrets
kubectl delete configmap --all
kubectl delete secret --all
Informations sur le cluster
Copy# Informations du cluster
kubectl cluster-info

# Version de Kubernetes
kubectl version

# Contexte actuel
kubectl config current-context

# Lister les namespaces
kubectl get namespaces

# Lister les nodes
kubectl get nodes
🔧 Résolution des problèmes
Problème 1 : Les pods ne démarrent pas
Symptôme : kubectl get pods montre des pods en état Pending, CrashLoopBackOff ou Error

Solutions :

Copy# 1. Voir les logs du pod
kubectl logs <nom-du-pod>

# 2. Voir les événements détaillés
kubectl describe pod <nom-du-pod>

# 3. Vérifier les ressources système
kubectl top nodes
kubectl top pods

# 4. Vérifier que Docker Desktop a assez de ressources
# Settings → Resources → Augmenter RAM et CPU
Causes fréquentes :

Manque de RAM/CPU allouée à Docker Desktop
Image Docker non trouvée (vérifier imagePullPolicy: Never)
Erreur dans le code de l'application
Port déjà utilisé
Problème 2 : Backend ne se connecte pas à PostgreSQL
Symptôme : curl http://localhost:30100/health retourne une erreur

Solutions :

Copy# 1. Vérifier que PostgreSQL est bien démarré
kubectl get pods -l app=postgres

# 2. Vérifier les logs du backend
kubectl logs -l app=backend --tail=50

# 3. Vérifier les variables d'environnement du backend
kubectl exec <nom-pod-backend> -- env | findstr POSTGRES

# 4. Tester la connexion depuis le pod backend
kubectl exec -it <nom-pod-backend> -- /bin/bash
# Dans le pod :
apt-get update && apt-get install -y postgresql-client
psql -h postgres-service -U admin -d myappdb
Causes fréquentes :

Nom du service incorrect (doit être postgres-service)
Mot de passe incorrect dans le Secret
PostgreSQL pas encore démarré (attendre 30s)
Problème 3 : Frontend ne communique pas avec le Backend
Symptôme : Le frontend s'affiche mais les données ne se chargent pas

Solutions :

Copy# 1. Vérifier que le backend est accessible
curl http://localhost:30100/health

# 2. Ouvrir la console développeur du navigateur (F12)
# Rechercher des erreurs CORS ou de connexion

# 3. Vérifier les logs du frontend
kubectl logs -l app=frontend --tail=50

# 4. Vérifier que l'URL de l'API est correcte dans le frontend
kubectl exec <nom-pod-frontend> -- cat /usr/share/nginx/html/index.html
Causes fréquentes :

Backend non démarré
Problème CORS (normalement résolu dans notre config)
Mauvaise URL de l'API dans le frontend
Problème 4 : "Port already in use"
Symptôme : Erreur lors de l'application d'un Service NodePort

Solutions :

Copy# 1. Vérifier quel processus utilise le port
netstat -ano | findstr :30100

# 2. Tuer le processus (remplacer <PID> par le numéro)
taskkill /PID <PID> /F

# 3. Ou changer le port dans le fichier service.yaml
# Modifier nodePort: 30100 vers un autre port (30000-32767)
Problème 5 : Images Docker non trouvées
Symptôme : ErrImagePull ou ImagePullBackOff

Solutions :

Copy# 1. Vérifier que les images sont bien construites localement
docker images

# 2. S'assurer que imagePullPolicy est sur "Never"
kubectl get deployment backend-deployment -o yaml | findstr imagePullPolicy

# 3. Reconstruire l'image si nécessaire
cd backend
docker build -t fastapi-backend:v1 .

cd ../frontend
docker build -t react-frontend:v1 .
Problème 6 : Kubernetes ne démarre pas dans Docker Desktop
Symptôme : Indicateur Kubernetes rouge ou orange

Solutions :

Redémarrer Docker Desktop
Réinitialiser Kubernetes :
Settings → Kubernetes → Reset Kubernetes Cluster
Attention : cela supprime tous les déploiements
Augmenter les ressources :
Settings → Resources
RAM : minimum 4 GB
CPU : minimum 2 cœurs
Vérifier que WSL2 est à jour (si utilisé) :
Copywsl --update
Commandes de diagnostic générales
Copy# Voir tous les événements récents
kubectl get events --sort-by=.metadata.creationTimestamp

# Voir l'état détaillé de tous les objets
kubectl get all
kubectl describe all

# Exporter la configuration d'un objet
kubectl get deployment backend-deployment -o yaml

# Vérifier les logs système de Kubernetes (dans Docker Desktop)
# Docker Desktop → Troubleshoot → Show logs
💡 Améliorations possibles
Sécurité
TLS/SSL : Chiffrer les communications avec cert-manager
Secrets externes : Utiliser HashiCorp Vault ou Azure Key Vault
RBAC : Implémenter le contrôle d'accès basé sur les rôles
Network Policies : Isoler les pods par namespace
Scan de vulnérabilités : Intégrer Trivy ou Snyk
Authentication : Ajouter JWT pour l'API
Haute disponibilité
PersistentVolumes : Utiliser des volumes persistants pour PostgreSQL
StatefulSet : Remplacer le Deployment PostgreSQL par un StatefulSet
Backup automatique : Implémenter Velero pour les sauvegardes
Multi-zone : Déployer sur plusieurs availability zones
Ingress Controller : Remplacer NodePort par un Ingress (Nginx/Traefik)
Performance
Cache Redis : Ajouter un cache pour les requêtes fréquentes
CDN : Utiliser Cloudflare pour le frontend
Connection Pooling : Optimiser les connexions PostgreSQL
Pagination : Implémenter la pagination pour les listes
Compression : Activer Gzip dans Nginx
Horizontal Pod Autoscaler : Autoscaling basé sur le CPU/RAM
Monitoring et Observabilité
Prometheus : Collecter les métriques
Grafana : Visualiser les métriques
ELK Stack : Logging centralisé (Elasticsearch, Logstash, Kibana)
Jaeger/Zipkin : Distributed tracing
Alerting : Alertes automatiques sur incidents
CI/CD
GitHub Actions : Pipeline d'intégration continue
Copy- Build Docker images
- Run tests
- Push to registry
- Deploy to Kubernetes
ArgoCD : GitOps pour le déploiement continu
Helm : Package manager pour Kubernetes
Tekton : Cloud-native CI/CD
Architecture
Service Mesh : Istio ou Linkerd pour la gestion avancée du trafic
API Gateway : Kong ou Ambassador
Message Queue : RabbitMQ ou Kafka pour l'asynchrone
Microservices additionnels :
Service d'authentification
Service de notifications
Service de recherche (Elasticsearch)
📊 Résultats attendus
Après un déploiement réussi, vous devriez avoir :

Objets Kubernetes
Type	Nombre	Détails
Pods	7	2 postgres + 1 pgadmin + 2 backend + 2 frontend
Deployments	4	postgres, pgadmin, backend, frontend
ReplicaSets	4	Un par deployment
Services	4	postgres (ClusterIP), 3 NodePort
ConfigMaps	2	postgres-config, backend-config
Secrets	1	postgres-secret
Vérification rapide
Copykubectl get all
Résultat attendu :

NAME                                      READY   STATUS    RESTARTS   AGE
pod/postgres-deployment-xxxxxxxxx-xxxxx   1/1     Running   0          5m
pod/postgres-deployment-xxxxxxxxx-xxxxx   1/1     Running   0          5m
pod/pgadmin-deployment-xxxxxxxxx-xxxxx    1/1     Running   0          5m
pod/backend-deployment-xxxxxxxxx-xxxxx    1/1     Running   0          5m
pod/backend-deployment-xxxxxxxxx-xxxxx    1/1     Running   0          5m
pod/frontend-deployment-xxxxxxxxx-xxxxx   1/1     Running   0          5m
pod/frontend-deployment-xxxxxxxxx-xxxxx   1/1     Running   0          5m

NAME                       TYPE        CLUSTER-IP       EXTERNAL-IP   PORT(S)          AGE
service/postgres-service   ClusterIP   10.96.xxx.xxx    <none>        5432/TCP         5m
service/pgadmin-service    NodePort    10.96.xxx.xxx    <none>        80:30200/TCP     5m
service/backend-service    NodePort    10.96.xxx.xxx    <none>        8000:30100/TCP   5m
service/frontend-service   NodePort    10.96.xxx.xxx    <none>        80:30300/TCP     5m

NAME                                  READY   UP-TO-DATE   AVAILABLE   AGE
deployment.apps/postgres-deployment   2/2     2            2           5m
deployment.apps/pgadmin-deployment    1/1     1            1           5m
deployment.apps/backend-deployment    2/2     2            2           5m
deployment.apps/frontend-deployment   2/2     2            2           5m

NAME                                            DESIRED   CURRENT   READY   AGE
replicaset.apps/postgres-deployment-xxxxxxxxx   2         2         2       5m
replicaset.apps/pgadmin-deployment-xxxxxxxxx    1         1         1       5m
replicaset.apps/backend-deployment-xxxxxxxxx    2         2         2       5m
replicaset.apps/frontend-deployment-xxxxxxxxx   2         2         2       5m
Tests fonctionnels validés
✅ Base de données : 2 pods PostgreSQL en Running
✅ pgAdmin : Accessible et connecté à PostgreSQL
✅ Backend : API REST fonctionnelle avec CRUD complet
✅ Frontend : Interface accessible, communication avec backend OK
✅ Résilience : Auto-healing vérifié (pods recréés automatiquement)
✅ Scalabilité : Scale up/down fonctionnel
✅ Load Balancing : Répartition des requêtes entre replicas
✅ Persistance : Données conservées après redémarrage

🎓 Compétences démontrées
DevOps
✅ Conteneurisation d'applications (Docker)
✅ Orchestration avec Kubernetes
✅ Gestion des configurations (ConfigMaps, Secrets)
✅ Exposition de services (ClusterIP, NodePort)
✅ Monitoring et debugging
✅ Tests de résilience et scalabilité

Développement
✅ API REST avec FastAPI (Python)
✅ Interface moderne avec React
✅ Communication frontend-backend
✅ Gestion d'une base de données PostgreSQL
✅ ORM avec SQLAlchemy

Architecture
✅ Architecture microservices
✅ Haute disponibilité (replicas)
✅ Load balancing
✅ Separation of concerns
✅ 12-factor app principles

Documentation
✅ Documentation technique complète
✅ Guides de déploiement
✅ Résolution des problèmes
✅ Diagrammes d'architecture



Institution : DIT - Dakar Institute of Technology
Professeur : Mr Madické DIOP
Module : DevOps - Licence 3
Année scolaire : 2025/2026

📄 Licence
Ce projet est réalisé dans le cadre de l'examen pratique DevOps 2025/2026 au DIT.

🙏 Remerciements
Mr Madické DIOP pour l'enseignement du module DevOps
DIT - Dakar Institute of Technology pour la formation
Documentation officielle : Kubernetes, Docker, FastAPI, React
Communauté open-source pour les outils utilisés
📞 Support
Pour toute question concernant ce projet :

Date de dernière mise à jour : 9 décembre 2025

⭐ Si ce projet vous a été utile, n'hésitez pas à lui donner une étoile sur GitHub !

🔗 Liens utiles
Documentation Kubernetes
Documentation Docker
Documentation FastAPI
Documentation React
Documentation PostgreSQL
Docker Desktop Download
