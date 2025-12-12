<?php
// Headers CORS
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');
header('Content-Type: application/json; charset=utf-8');

$json = array(
    array(
        'id' => 1,
        'title' => 'Barbecue',
        'garniture' => 'La garniture',
        'image' => 'http://localhost:3000/static/images/pizzas/pizza-bbq.jpg',
        'price' => 6.5
    ),
    array(
        'id' => 2,
        'title' => 'Hawaï',
        'garniture' => 'La garniture',
        'image' => 'http://localhost:3000/static/images/pizzas/pizza-hawai.jpg',
        'price' => 9.5
    ),
    array(
        'id' => 3,
        'title' => 'Epinards',
        'garniture' => 'La garniture',
        'image' => 'http://localhost:3000/static/images/pizzas/pizza-epinards.jpg',
        'price' => 8.5
    ),
    array(
        'id' => 4,
        'title' => 'Végétarienne',
        'garniture' => 'La garniture',
        'image' => 'http://localhost:3000/static/images/pizzas/pizza-vegetable.jpg',
        'price' => 10.5
    )
);

echo json_encode($json);
?>

