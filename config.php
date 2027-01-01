<?php
session_start();
define('DB_HOST','127.0.0.1'); define('DB_NAME','burger_shop'); define('DB_USER','root'); define('DB_PASS','');
define('BASE_URL','/BurgerShop');
try {
 $pdo=new PDO('mysql:host='.DB_HOST.';dbname='.DB_NAME.';charset=utf8mb4',DB_USER,DB_PASS,array(PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION,PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC));
} catch(PDOException $e) { die('Database connection failed. Import database/burger_shop.sql and check config.php.'); }
