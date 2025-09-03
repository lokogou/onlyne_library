<?php
$servername = "localhost";
$username = "root"; 
$password = "Wilson123";
$dbname = "bibliotheque_projet_semaine_6";

try {
    $conn = new PDO("mysql:host=$servername;dbname=$dbname", $username, $password);
    // Définir le mode d'erreur PDO à exception
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch(PDOException $e) {
    die("La connexion a échoué : " . $e->getMessage());
}
?>
