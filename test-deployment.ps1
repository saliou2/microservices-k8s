# Script de test pour le déploiement Kubernetes
Write-Host "======================================" -ForegroundColor Cyan
Write-Host "  Tests de déploiement Kubernetes" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""

# Test 1: Vérifier tous les pods
Write-Host "TEST 1: État des Pods" -ForegroundColor Yellow
kubectl get pods
Write-Host ""

# Test 2: Vérifier les deployments
Write-Host "TEST 2: État des Deployments" -ForegroundColor Yellow
kubectl get deployments
Write-Host ""

# Test 3: Vérifier les services
Write-Host "TEST 3: État des Services" -ForegroundColor Yellow
kubectl get services
Write-Host ""

# Test 4: Vérifier les ReplicaSets
Write-Host "TEST 4: État des ReplicaSets" -ForegroundColor Yellow
kubectl get replicasets
Write-Host ""

# Test 5: Tester la connexion Backend -> Database
Write-Host "TEST 5: Connexion Backend -> Database" -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "http://localhost:30101/health" -Method Get
    Write-Host "✅ Backend Status: $($response.status)" -ForegroundColor Green
    Write-Host "✅ Database Status: $($response.database)" -ForegroundColor Green
} catch {
    Write-Host "❌ Erreur de connexion au backend" -ForegroundColor Red
}
Write-Host ""

# Test 6: Tester l'API Backend - Récupérer les items
Write-Host "TEST 6: API Backend - Liste des items" -ForegroundColor Yellow
try {
    $items = Invoke-RestMethod -Uri "http://localhost:30101/items/" -Method Get
    Write-Host "✅ Nombre d'items: $($items.Count)" -ForegroundColor Green
} catch {
    Write-Host "❌ Erreur lors de la récupération des items" -ForegroundColor Red
}
Write-Host ""

# Test 7: Créer un item de test
Write-Host "TEST 7: API Backend - Créer un item de test" -ForegroundColor Yellow
try {
    $body = @{
        name = "Test Item"
        description = "Item créé automatiquement par le script de test"
    } | ConvertTo-Json

    $newItem = Invoke-RestMethod -Uri "http://localhost:30101/items/" -Method Post -Body $body -ContentType "application/json"
    Write-Host "✅ Item créé avec ID: $($newItem.id)" -ForegroundColor Green
} catch {
    Write-Host "❌ Erreur lors de la création de l'item" -ForegroundColor Red
}
Write-Host ""

# Test 8: Vérifier le frontend
Write-Host "TEST 8: Vérifier le Frontend" -ForegroundColor Yellow
try {
    $response = Invoke-WebRequest -Uri "http://localhost:3000" -UseBasicParsing
    if ($response.StatusCode -eq 200) {
        Write-Host "✅ Frontend accessible sur http://localhost:3000" -ForegroundColor Green
    }
} catch {
    Write-Host "❌ Frontend inaccessible" -ForegroundColor Red
}
Write-Host ""

# Test 9: Vérifier pgAdmin
Write-Host "TEST 9: Vérifier pgAdmin" -ForegroundColor Yellow
try {
    $response = Invoke-WebRequest -Uri "http://localhost:8080" -UseBasicParsing
    if ($response.StatusCode -eq 200) {
        Write-Host "✅ pgAdmin accessible sur http://localhost:8080" -ForegroundColor Green
    }
} catch {
    Write-Host "❌ pgAdmin inaccessible" -ForegroundColor Red
}
Write-Host ""

# Test 10: Logs des différents composants
Write-Host "TEST 10: Derniers logs des composants" -ForegroundColor Yellow
Write-Host "--- Logs Backend ---" -ForegroundColor Cyan
kubectl logs -l app=backend --tail=5
Write-Host ""
Write-Host "--- Logs Frontend ---" -ForegroundColor Cyan
kubectl logs -l app=frontend --tail=5
Write-Host ""

# Test 11: Ressources utilisées
Write-Host "TEST 11: Utilisation des ressources" -ForegroundColor Yellow
kubectl top pods 2>$null
if ($LASTEXITCODE -ne 0) {
    Write-Host "⚠️  Metrics server non disponible (normal pour Docker Desktop)" -ForegroundColor Yellow
}
Write-Host ""

# Résumé
Write-Host "======================================" -ForegroundColor Cyan
Write-Host "  Résumé des tests" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "URLs d'accès:" -ForegroundColor Green
Write-Host "  - Frontend:  http://localhost:3000" -ForegroundColor White
Write-Host "  - Backend:   http://localhost:30101" -ForegroundColor White
Write-Host "  - API Docs:  http://localhost:30101/docs" -ForegroundColor White
Write-Host "  - pgAdmin:   http://localhost:8080" -ForegroundColor White
Write-Host ""
