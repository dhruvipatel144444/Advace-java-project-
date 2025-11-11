<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="navbar.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Favorites - National Cybersecurity Alliance</title>
<link rel="stylesheet" href="css/style.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
* {
  box-sizing: border-box;
}

body {
  font-family: 'Poppins', sans-serif;
  margin: 0;
  background: linear-gradient(135deg, #f5f7fa 0%, #e8eef5 100%);
  color: #1a1a1a;
  min-height: 100vh;
}

.hero-section {
  text-align: center;
  padding: 100px 20px 60px;
  margin-top: 60px;
  background: linear-gradient(135deg, #003366 0%, #004d99 100%);
  color: white;
  position: relative;
  overflow: hidden;
}

.hero-section::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1440 320"><path fill="rgba(255,255,255,0.1)" d="M0,96L48,112C96,128,192,160,288,160C384,160,480,128,576,122.7C672,117,768,139,864,149.3C960,160,1056,160,1152,138.7C1248,117,1344,75,1392,53.3L1440,32L1440,320L1392,320C1344,320,1248,320,1152,320C1056,320,960,320,864,320C768,320,672,320,576,320C480,320,384,320,288,320C192,320,96,320,48,320L0,320Z"></path></svg>') no-repeat bottom;
  background-size: cover;
  opacity: 0.3;
}

.hero-section h1 {
  font-size: 3rem;
  font-weight: 700;
  margin-bottom: 15px;
  position: relative;
  z-index: 1;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 15px;
}

.hero-section h1 i {
  color: #ff6b6b;
  animation: pulse 2s infinite;
}

@keyframes pulse {
  0%, 100% { transform: scale(1); }
  50% { transform: scale(1.1); }
}

.hero-section p {
  max-width: 700px;
  margin: 0 auto;
  font-size: 1.2rem;
  line-height: 1.6;
  position: relative;
  z-index: 1;
  opacity: 0.95;
}

.favorites-stats {
  display: flex;
  justify-content: center;
  gap: 40px;
  margin-top: 30px;
  position: relative;
  z-index: 1;
}

.stat-item {
  text-align: center;
}

.stat-number {
  font-size: 2.5rem;
  font-weight: 700;
  display: block;
  color: #ffd700;
}

.stat-label {
  font-size: 0.95rem;
  opacity: 0.9;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.filter-tabs {
  display: flex;
  justify-content: center;
  gap: 15px;
  padding: 40px 20px 30px;
  flex-wrap: wrap;
}

.filter-tab {
  padding: 12px 30px;
  border: 2px solid #e0e0e0;
  border-radius: 50px;
  background: white;
  font-weight: 600;
  font-size: 15px;
  color: #666;
  cursor: pointer;
  transition: all 0.3s ease;
  text-transform: uppercase;
  letter-spacing: 0.5px;
  display: flex;
  align-items: center;
  gap: 8px;
}

.filter-tab:hover {
  border-color: #667eea;
  color: #667eea;
  transform: translateY(-2px);
  box-shadow: 0 4px 15px rgba(102, 126, 234, 0.2);
}

.filter-tab.active {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border-color: #667eea;
  box-shadow: 0 4px 20px rgba(102, 126, 234, 0.4);
}

.favorites-container {
  max-width: 1200px;
  margin: 0 auto 60px;
  padding: 0 20px;
}

.empty-state {
  text-align: center;
  padding: 80px 20px;
  background: white;
  border-radius: 20px;
  box-shadow: 0 4px 20px rgba(0,0,0,0.08);
}

.empty-state-icon {
  font-size: 5rem;
  color: #e0e0e0;
  margin-bottom: 20px;
}

.empty-state h2 {
  font-size: 2rem;
  color: #1a1a1a;
  margin-bottom: 15px;
}

.empty-state p {
  font-size: 1.1rem;
  color: #666;
  margin-bottom: 30px;
}

.browse-btn {
  display: inline-block;
  padding: 14px 40px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  text-decoration: none;
  border-radius: 50px;
  font-weight: 600;
  transition: all 0.3s ease;
  box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
}

.browse-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 25px rgba(102, 126, 234, 0.4);
}

.content-grid {
  display: grid;
  gap: 25px;
}

.fav-card {
  background: white;
  border-radius: 20px;
  overflow: hidden;
  box-shadow: 0 4px 20px rgba(0,0,0,0.08);
  transition: all 0.3s ease;
  display: flex;
  gap: 25px;
  padding: 25px;
  position: relative;
}

.fav-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 8px 30px rgba(0,0,0,0.15);
}

.fav-card::before {
  content: '';
  position: absolute;
  left: 0;
  top: 0;
  bottom: 0;
  width: 5px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  transform: scaleY(0);
  transition: transform 0.3s ease;
}

.fav-card:hover::before {
  transform: scaleY(1);
}


.fav-content {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.fav-category {
  display: inline-block;
  padding: 5px 15px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border-radius: 20px;
  font-size: 0.75rem;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 0.5px;
  align-self: flex-start;
}

.fav-content h3 {
  margin: 0;
  font-size: 1.4rem;
  color: #1a1a1a;
  font-weight: 600;
  line-height: 1.4;
}

.fav-content p {
  margin: 0;
  font-size: 0.95rem;
  color: #666;
  line-height: 1.6;
  flex: 1;
}

.fav-footer {
  display: flex;
  align-items: center;
  gap: 15px;
  margin-top: auto;
}

.read-btn {
  color: #667eea;
  font-weight: 600;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  gap: 8px;
  transition: all 0.3s ease;
  padding: 8px 20px;
  border-radius: 50px;
  background: rgba(102, 126, 234, 0.1);
}

.read-btn:hover {
  background: rgba(102, 126, 234, 0.2);
  gap: 12px;
}

.remove-btn {
  background: none;
  border: none;
  cursor: pointer;
  font-size: 24px;
  color: #ff6b6b;
  transition: all 0.3s ease;
  margin-left: auto;
  padding: 8px;
  border-radius: 50%;
}

.remove-btn:hover {
  background: rgba(255, 107, 107, 0.1);
  transform: scale(1.1) rotate(10deg);
}

.video-fav-card {
  background: white;
  border-radius: 20px;
  overflow: hidden;
  box-shadow: 0 4px 20px rgba(0,0,0,0.08);
  transition: all 0.3s ease;
}

.video-fav-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 8px 30px rgba(0,0,0,0.15);
}

.video-fav-card iframe {
  width: 100%;
  height: 250px;
  border: none;
}

.video-fav-info {
  padding: 20px;
}

.video-fav-info h4 {
  margin: 0 0 15px;
  font-size: 1.2rem;
  color: #1a1a1a;
  font-weight: 600;
}

.video-fav-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.videos-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
  gap: 30px;
}

.clear-all-section {
  text-align: center;
  margin-top: 40px;
  padding: 30px;
  background: white;
  border-radius: 20px;
  box-shadow: 0 4px 20px rgba(0,0,0,0.08);
}

.clear-all-btn {
  padding: 14px 40px;
  background: linear-gradient(135deg, #ff6b6b 0%, #ee5a6f 100%);
  color: white;
  border: none;
  border-radius: 50px;
  font-weight: 600;
  font-size: 1rem;
  cursor: pointer;
  transition: all 0.3s ease;
  box-shadow: 0 4px 15px rgba(255, 107, 107, 0.3);
  display: inline-flex;
  align-items: center;
  gap: 10px;
}

.clear-all-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 25px rgba(255, 107, 107, 0.4);
}

@media (max-width: 768px) {
  .hero-section h1 {
    font-size: 2rem;
  }
  
  .hero-section p {
    font-size: 1rem;
  }
  
  .favorites-stats {
    flex-direction: column;
    gap: 20px;
  }
  
  .fav-card {
    flex-direction: column;
  }
  
  .fav-image {
    width: 100%;
    height: 200px;
  }
  
  .videos-grid {
    grid-template-columns: 1fr;
  }
  
  .filter-tabs {
    flex-direction: column;
    gap: 10px;
  }
}

.fade-in {
  animation: fadeIn 0.5s ease;
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}.fav-image {
  width: 200px;
  height: 150px;
  object-fit: cover;
  border-radius: 15px;
  flex-shrink: 0;
}
</style>
</head>
<body>

<div class="hero-section">
  <h1><i class="fas fa-heart"></i> My Favorites</h1>
  <p>All your saved articles and videos in one place. Keep track of the content you love and want to revisit.</p>
  
  <div class="favorites-stats">
    <div class="stat-item">
      <span class="stat-number" id="totalArticles">0</span>
      <span class="stat-label">Articles</span>
    </div>
    <div class="stat-item">
      <span class="stat-number" id="totalVideos">0</span>
      <span class="stat-label">Videos</span>
    </div>
    <div class="stat-item">
      <span class="stat-number" id="totalFavorites">0</span>
      <span class="stat-label">Total Saved</span>
    </div>
  </div>
</div>

<div class="favorites-container" style="margin-top:10%;">
  <div id="favoritesContent"></div>
  
  <div class="clear-all-section" id="clearAllSection" style="display: none;">
    <h3 style="margin-bottom: 15px;">Want to start fresh?</h3>
    <button class="clear-all-btn" onclick="clearAllFavorites()">
      <i class="fas fa-trash-alt"></i> Clear All Favorites
    </button>
  </div>
</div>

<script>
const defaultImage = '<%=request.getContextPath()%>/images/profile2.png';

function loadFavorites() {
  const favorites = JSON.parse(localStorage.getItem('favorites')) || { articles: [], videos: [] };
  displayFavorites('all', favorites);
  updateStats(favorites);
}

function displayFavorites(filter = 'all', favoritesData) {
  if (!favoritesData) {
    favoritesData = JSON.parse(localStorage.getItem('favorites')) || { articles: [], videos: [] };
  }

  const container = document.getElementById('favoritesContent');
  const articles = favoritesData.articles || [];
  const videos = favoritesData.videos || [];

  let html = '';

  // === Articles ===
  if ((filter === 'all' || filter === 'articles') && articles.length > 0) {
    html += '<div class="content-grid fade-in">';
    articles.forEach(article => {
      html += `
        <div class="fav-card" data-type="article" data-id="${article.id}">
          <img src="${article.image || defaultImage}" 
               alt="${article.title || 'Article'}" 
               class="fav-image" 
               onerror="this.src='${defaultImage}'">
          <div class="fav-content">
            <span class="fav-category">${article.category || ''}</span>
            <h3>${article.title || 'Untitled'}</h3>
            <p>${article.description || ''}</p>
            <div class="fav-footer">
              <a href="${article.link || '#'}" class="read-btn" target="_blank">
                Read Article <i class="fas fa-arrow-right"></i>
              </a>
              <button class="remove-btn" onclick="removeFavorite('article', '${article.id}')">
                <i class="fas fa-heart-broken"></i>
              </button>
            </div>
          </div>
        </div>
      `;
    });
    html += '</div>';
  }

  // === Videos ===
  if ((filter === 'all' || filter === 'videos') && videos.length > 0) {
    if (html !== '') html += '<br><br>';
    html += '<div class="videos-grid fade-in">';
    videos.forEach(video => {
      html += `
        <div class="video-fav-card" data-type="video" data-id="${video.id}">
          <iframe src="https://www.youtube.com/embed/${video.videoId || ''}" 
                  title="${video.title || 'Video'}" allowfullscreen></iframe>
          <div class="video-fav-info">
            <span class="fav-category">${video.category || ''}</span>
            <h4>${video.title || 'Untitled'}</h4>
            <div class="video-fav-footer">
              <a href="#" class="read-btn" onclick="return false;">
                <i class="fas fa-play"></i> Watch Now
              </a>
              <button class="remove-btn" onclick="removeFavorite('video', '${video.id}')">
                <i class="fas fa-heart-broken"></i>
              </button>
            </div>
          </div>
        </div>
      `;
    });
    html += '</div>';
  }

  // === No favorites ===
  if (articles.length === 0 && videos.length === 0) {
    html = `
      <div class="empty-state">
        <i class="empty-state-icon fas fa-heart"></i>
        <h2>No favorites yet!</h2>
        <p>Save articles and videos you like to see them here.</p>
      </div>
    `;
    document.getElementById('clearAllSection').style.display = 'none';
  } else {
    document.getElementById('clearAllSection').style.display = 'block';
  }

  container.innerHTML = html;
}

function removeFavorite(type, id) {
  if (!confirm('Remove this from your favorites?')) return;

  let favorites = JSON.parse(localStorage.getItem('favorites')) || { articles: [], videos: [] };

  if (type === 'article') {
    favorites.articles = favorites.articles.filter(a => a.id !== id);
  } else {
    favorites.videos = favorites.videos.filter(v => v.id !== id);
  }

  localStorage.setItem('favorites', JSON.stringify(favorites));
  displayFavorites('all', favorites);
  updateStats(favorites);
}

function clearAllFavorites() {
  if (!confirm('Are you sure you want to remove all favorites?')) return;

  localStorage.removeItem('favorites');
  displayFavorites('all', { articles: [], videos: [] });
  updateStats({ articles: [], videos: [] });
}

function updateStats(favoritesData) {
  const totalArticles = (favoritesData.articles || []).length;
  const totalVideos = (favoritesData.videos || []).length;
  const totalFavorites = totalArticles + totalVideos;

  document.getElementById('totalArticles').textContent = totalArticles;
  document.getElementById('totalVideos').textContent = totalVideos;
  document.getElementById('totalFavorites').textContent = totalFavorites;
}

window.onload = loadFavorites;
</script>

<%@ include file="Footer.jsp" %>
</body>
</html>
