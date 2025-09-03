<?php
include 'db_connect.php';

$query = $_GET['query'] ?? '';
$search_type = $_GET['search_type'] ?? 'titre';

$sql = "SELECT * FROM livres WHERE $search_type LIKE :query";
$stmt = $conn->prepare($sql);
$stmt->execute(['query' => "%$query%"]);
$books = $stmt->fetchAll(PDO::FETCH_ASSOC);

$result_html = '';
if ($books) {
    foreach ($books as $book) {
        $result_html .= '<div class="book-item">';
        $result_html .= '<h2>' . htmlspecialchars($book['titre']) . '</h2>';
        $result_html .= '<p>Auteur: ' . htmlspecialchars($book['auteur']) . '</p>';
        $result_html .= '<a href="details.php?id=' . $book['id'] . '" class="details-button">Voir les détails</a>';
        $result_html .= '</div>';
    }
} else {
    $result_html = '<p>Aucun livre trouvé correspondant à votre recherche.</p>';
}

echo $result_html;
?>
