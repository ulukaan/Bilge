<!doctype html>
<html lang="tr">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><?= htmlspecialchars($title, ENT_QUOTES, 'UTF-8') ?> · Bilge</title>
  <link rel="stylesheet" href="/assets/css/app.css">
</head>
<body>
  <main class="shell">
    <aside class="sidebar">
      <div class="brand">BILGE<span>OSINT PLATFORM</span></div>
      <nav>
        <a class="active" href="/">Genel Bakış</a>
        <a href="/research">Araştırmalar</a>
        <a href="/entities">Kişiler ve Kurumlar</a>
        <a href="/sources">Kaynak Arşivi</a>
        <a href="/claims">Bulgular</a>
        <a href="/relationships">İlişki Haritası</a>
        <a href="/reports">Rapor Merkezi</a>
      </nav>
    </aside>
    <section class="content">
      <header class="topbar">
        <div><small>ARAŞTIRMA OPERASYONU</small><h1><?= htmlspecialchars($title, ENT_QUOTES, 'UTF-8') ?></h1></div>
        <span class="status">Sistem taslağı</span>
      </header>
      <div class="notice">
        <strong>Başlangıç paneli</strong>
        <p>Bu arayüz iskeletidir. Canlı veri veya tamamlanmış araştırma işlevi içermez.</p>
      </div>
      <div class="cards">
        <article class="card"><small>Açık araştırmalar</small><strong>—</strong><span>Veri bağlantısı bekleniyor</span></article>
        <article class="card"><small>İnceleme kuyruğu</small><strong>—</strong><span>Veri bağlantısı bekleniyor</span></article>
        <article class="card"><small>Kaynak kayıtları</small><strong>—</strong><span>Veri bağlantısı bekleniyor</span></article>
        <article class="card"><small>Raporlar</small><strong>—</strong><span>Veri bağlantısı bekleniyor</span></article>
      </div>
    </section>
  </main>
  <script src="/assets/js/app.js" defer></script>
</body>
</html>
