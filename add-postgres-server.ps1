# Script pour ajouter automatiquement le serveur Postgres dans pgAdmin via l'API REST

# Configuration
$PGADMIN_EMAIL = "admin@admin.com"
$PGADMIN_PASSWORD = "admin123"
$PGADMIN_URL = "http://localhost:8080"
$POSTGRES_HOST = "postgres-service.devops-app.svc.cluster.local"
$POSTGRES_USER = "devops_user"
$POSTGRES_PASSWORD = "devops_password123"
$POSTGRES_DB = "devops_db"
$POSTGRES_PORT = 5432

Write-Host "=== Script d'ajout de serveur Postgres dans pgAdmin ===" -ForegroundColor Green
Write-Host "pgAdmin URL: $PGADMIN_URL" -ForegroundColor Cyan
Write-Host "Postgres Host: $POSTGRES_HOST" -ForegroundColor Cyan

# Etape 1: Se connecter a pgAdmin (authentification)
Write-Host "`n[1/4] Authentification sur pgAdmin..." -ForegroundColor Yellow
$loginPayload = @{
    email    = $PGADMIN_EMAIL
    password = $PGADMIN_PASSWORD
    save     = $true
} | ConvertTo-Json

try {
    $loginResponse = Invoke-RestMethod -Uri "$PGADMIN_URL/login/username" `
        -Method Post `
        -ContentType "application/x-www-form-urlencoded" `
        -Body "email=$PGADMIN_EMAIL&password=$PGADMIN_PASSWORD&save=on" `
        -SessionVariable session
    Write-Host "[OK] Authentification reussie" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] Erreur d'authentification: $_" -ForegroundColor Red
    exit 1
}

# Etape 2: Recuperer les groupes de serveurs (pour obtenir le group_id par defaut)
Write-Host "`n[2/4] Recuperation des groupes de serveurs..." -ForegroundColor Yellow
try {
    $groupsResponse = Invoke-RestMethod -Uri "$PGADMIN_URL/api/v1/server_groups" `
        -Method Get `
        -WebSession $session
    $defaultGroup = $groupsResponse.data[0]  # Prendre le premier groupe
    $groupId = $defaultGroup.id
    Write-Host "[OK] Groupe trouve: $($defaultGroup.name) (ID: $groupId)" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] Erreur lors de la recuperation des groupes: $_" -ForegroundColor Red
    exit 1
}

# Etape 3: Creer la connexion serveur Postgres
Write-Host "`n[3/4] Creation de la connexion serveur Postgres..." -ForegroundColor Yellow

$serverPayload = @{
    name               = "Postgres (devops_db)"
    host               = $POSTGRES_HOST
    port               = $POSTGRES_PORT
    username           = $POSTGRES_USER
    password           = $POSTGRES_PASSWORD
    maintenance_db     = $POSTGRES_DB
    db                 = $POSTGRES_DB
    ssl_mode           = "prefer"
    group_id           = $groupId
    comment            = "Serveur Postgres devops automatiquement configure"
    connect_timeout    = 10
    shared             = $true
} | ConvertTo-Json

try {
    $serverResponse = Invoke-RestMethod -Uri "$PGADMIN_URL/api/v1/servers" `
        -Method Post `
        -ContentType "application/json" `
        -Body $serverPayload `
        -WebSession $session
    $serverId = $serverResponse.id
    Write-Host "[OK] Serveur cree avec succes (ID: $serverId)" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] Erreur lors de la creation du serveur: $_" -ForegroundColor Red
    exit 1
}

# Etape 4: Verifier la connexion au serveur
Write-Host "`n[4/4] Verification de la connexion au serveur..." -ForegroundColor Yellow
Start-Sleep -Seconds 2  # Laisser le temps a pgAdmin de traiter

try {
    $statusResponse = Invoke-RestMethod -Uri "$PGADMIN_URL/api/v1/servers/$serverId/status" `
        -Method Get `
        -WebSession $session
    
    if ($statusResponse.data.connected) {
        Write-Host "[OK] Connexion au serveur Postgres reussie!" -ForegroundColor Green
        Write-Host "  Status: $($statusResponse.data.status)" -ForegroundColor Gray
    } else {
        Write-Host "[WARN] Serveur cree mais connexion echouee (verifier les credentials)" -ForegroundColor Yellow
        Write-Host "  Status: $($statusResponse.data.status)" -ForegroundColor Gray
    }
} catch {
    Write-Host "[WARN] Impossible de verifier le status: $_" -ForegroundColor Yellow
}

Write-Host "`n=== Resume ===" -ForegroundColor Green
Write-Host "Serveur Postgres ajoute dans pgAdmin:" -ForegroundColor Cyan
Write-Host "  . Nom: Postgres (devops_db)" -ForegroundColor Gray
Write-Host "  . Host: $POSTGRES_HOST" -ForegroundColor Gray
Write-Host "  . Port: $POSTGRES_PORT" -ForegroundColor Gray
Write-Host "  . User: $POSTGRES_USER" -ForegroundColor Gray
Write-Host "  . Database: $POSTGRES_DB" -ForegroundColor Gray
Write-Host "`nOuvre pgAdmin a: http://localhost:8080" -ForegroundColor Cyan
Write-Host "Identifiant: $PGADMIN_EMAIL / admin123" -ForegroundColor Cyan

