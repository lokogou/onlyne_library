<?php
include 'db_connect.php';

// Supposons que l'ID du lecteur est 1 pour cet exemple simple
$id_lecteur = 1;

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $action = $_POST['action'] ?? '';

    if ($action === 'add' && isset($_POST['book_id'])) {
        $book_id = $_POST['book_id'];
        
        // Vérifier si le livre est déjà dans la liste de lecture
        $sql_check = "SELECT id FROM liste_lecture WHERE id_lecteur = :id_lecteur AND id_livre = :id_livre";
        $stmt_check = $conn->prepare($sql_check);
        $stmt_check->execute(['id_lecteur' => $id_lecteur, 'id_livre' => $book_id]);
        
        if ($stmt_check->rowCount() == 0) {
            $sql = "INSERT INTO liste_lecture (id_livre, id_lecteur, status_emprunt) VALUES (:id_livre, :id_lecteur, 'wishlist')";
            $stmt = $conn->prepare($sql);
            $stmt->execute(['id_livre' => $book_id, 'id_lecteur' => $id_lecteur]);
        }
    } elseif ($action === 'remove' && isset($_POST['liste_id'])) {
        $liste_id = $_POST['liste_id'];
        $sql = "DELETE FROM liste_lecture WHERE id = :liste_id AND id_lecteur = :id_lecteur";
        $stmt = $conn->prepare($sql);
        $stmt->execute(['liste_id' => $liste_id, 'id_lecteur' => $id_lecteur]);
    }
}

header("Location: wishlist.php");
exit;
?>
