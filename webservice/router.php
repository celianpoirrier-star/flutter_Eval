<?php
// Routeur pour le serveur PHP intégré
// Ce fichier gère toutes les routes de l'API

// Headers CORS pour permettre les requêtes depuis Flutter
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

// Gérer les requêtes OPTIONS (preflight CORS)
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit;
}

// Récupérer le chemin de la requête
$requestUri = $_SERVER['REQUEST_URI'];
$requestPath = parse_url($requestUri, PHP_URL_PATH);

// Nettoyer le chemin (enlever les slashes en trop)
$requestPath = rtrim($requestPath, '/');

// Router les requêtes
if ($requestPath === '/api/pizzas' || $requestPath === '/api/pizzas/') {
    // Définir le Content-Type JSON
    header('Content-Type: application/json; charset=utf-8');
    
    // Inclure le fichier API des pizzas
    $apiFile = __DIR__ . '/api/pizzas/index.php';
    if (file_exists($apiFile)) {
        require $apiFile;
        exit;
    } else {
        http_response_code(500);
        echo json_encode(['error' => 'API file not found']);
        exit;
    }
}

// Servir les fichiers statiques (images)
if (strpos($requestPath, '/static/') === 0) {
    $filePath = __DIR__ . $requestPath;
    if (file_exists($filePath) && is_file($filePath)) {
        $mimeType = mime_content_type($filePath);
        header('Content-Type: ' . $mimeType);
        readfile($filePath);
        exit;
    }
}

// Si aucune route ne correspond, retourner 404 JSON
http_response_code(404);
header('Content-Type: application/json; charset=utf-8');
echo json_encode([
    'error' => 'Route not found',
    'path' => $requestPath,
    'method' => $_SERVER['REQUEST_METHOD']
]);
?>
