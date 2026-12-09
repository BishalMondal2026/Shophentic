<?php
header('Content-Type: application/xml; charset=UTF-8');
require_once __DIR__ . '/db.php';

function xmlEscape(string $value): string {
  return htmlspecialchars($value, ENT_QUOTES | ENT_XML1, 'UTF-8');
}

$scheme = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off') ? 'https' : 'http';
$host = $_SERVER['HTTP_HOST'] ?? 'shophentic.bishalmondal.online';
$baseUrl = $scheme . '://' . $host;

// Defaults
$today = date('Y-m-d');
$latestPostDate = $today;
$posts = [];

try {
  // Fetch published posts for sitemap
  $stmt = $pdo->prepare('SELECT id, slug, created_at FROM posts WHERE status = "published" ORDER BY created_at DESC');
  $stmt->execute();
  $posts = $stmt->fetchAll();
  if (!empty($posts)) {
    $latestPostDate = substr($posts[0]['created_at'], 0, 10);
  }
} catch (Exception $e) {
  // Fallback: no posts
  $posts = [];
}

// Helper to build a URL block
function urlBlock(string $loc, string $lastmod, string $changefreq, string $priority): string {
  return "  <url>\n" .
         "    <loc>" . xmlEscape($loc) . "</loc>\n" .
         "    <lastmod>" . xmlEscape($lastmod) . "</lastmod>\n" .
         "    <changefreq>" . xmlEscape($changefreq) . "</changefreq>\n" .
         "    <priority>" . xmlEscape($priority) . "</priority>\n" .
         "  </url>\n";
}

echo "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n";
echo "<urlset xmlns=\"http://www.sitemaps.org/schemas/sitemap/0.9\">\n";

// Core pages
// Home: lastmod = latest post date (or today if none)
echo urlBlock($baseUrl . '/', $latestPostDate, 'daily', '1.0');
// About: monthly
echo urlBlock($baseUrl . '/about', $today, 'monthly', '0.8');
// Blog listing: lastmod = latest post
echo urlBlock($baseUrl . '/blog', $latestPostDate, 'daily', '0.9');

// Blog posts
foreach ($posts as $p) {
  $id = $p['id'];
  $slug = $p['slug'] ?? '';
  $lastmod = substr($p['created_at'] ?? $today, 0, 10);
  $path = '/blog/' . ($slug !== '' ? $slug : $id);
  echo urlBlock($baseUrl . $path, $lastmod, 'weekly', '0.7');
}

echo "</urlset>\n";
