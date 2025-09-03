<?php
include 'db_connect.php';

if (isset($_GET['id'])) {
    $book_id = $_GET['id'];
    $sql = "SELECT * FROM livres WHERE id = :id";
    $stmt = $conn->prepare($sql);
    $stmt->execute(['id' => $book_id]);
    $book = $stmt->fetch(PDO::FETCH_ASSOC);

    if (!$book) {
        header("Location: index.html");
        exit;
    }
} else {
    header("Location: index.html");
    exit;
}
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Détails du Livre</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <header>
        <div class="container">
            <h1>Détails du Livre</h1>
            <nav>
                <a href="index.html">Accueil</a>
                <a href="wishlist.php">Ma liste de lecture</a>
            </nav>
        </div>
    </header>

    <main class="container">
        <div class="book-details">
            <h2><?php echo htmlspecialchars($book['titre']); ?></h2>
            <p><strong>Auteur:</strong> <?php echo htmlspecialchars($book['auteur']); ?></p>
            <p><strong>Maison d'édition:</strong> <?php echo htmlspecialchars($book['maison_edition']); ?></p>
            <p><strong>Description:</strong></p>
            <p><?php echo nl2br(htmlspecialchars($book['description'])); ?></p>
            <p><strong>Exemplaires disponibles:</strong> <?php echo $book['nombre_exemplaire']; ?></p>
            <form action="wishlist_action.php" method="POST" style="margin-top: 20px;">
                <input type="hidden" name="book_id" value="<?php echo $book['id']; ?>">
                <button type="submit" name="action" value="add" class="add-to-wishlist-button">Ajouter à la liste de lecture</button>
            </form>
        </div>
    </main>
</body>
</html>

