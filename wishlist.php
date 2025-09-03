<?php
include 'db_connect.php';

// Supposons que l'ID du lecteur est 1 pour cet exemple simple
$id_lecteur = 1;

$sql = "SELECT l.id, l.titre, l.auteur, ll.id as liste_id
        FROM livres l
        JOIN liste_lecture ll ON l.id = ll.id_livre
        WHERE ll.id_lecteur = :id_lecteur AND ll.status_emprunt = 'wishlist'";
$stmt = $conn->prepare($sql);
$stmt->execute(['id_lecteur' => $id_lecteur]);
$wishlist_books = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ma Liste de Lecture</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <header>
        <div class="container">
            <h1>Ma Liste de Lecture</h1>
            <nav>
                <a href="index.html">Accueil</a>
            </nav>
        </div>
    </header>

    <main class="container">
        <?php if ($wishlist_books): ?>
            <?php foreach ($wishlist_books as $book): ?>
                <div class="book-item">
                    <h2><?php echo htmlspecialchars($book['titre']); ?></h2>
                    <p>Auteur: <?php echo htmlspecialchars($book['auteur']); ?></p>
                    <form action="wishlist_action.php" method="POST" style="display:inline;">
                        <input type="hidden" name="liste_id" value="<?php echo $book['liste_id']; ?>">
                        <button type="submit" name="action" value="remove" class="remove-button">Retirer de la liste</button>
                    </form>
                </div>
            <?php endforeach; ?>
        <?php else: ?>
            <p>Votre liste de lecture est vide.</p>
        <?php endif; ?>
    </main>
</body>
</html>

