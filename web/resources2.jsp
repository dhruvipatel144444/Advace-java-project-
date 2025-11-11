<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="navbar.jsp" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Resources - National Cybersecurity Alliance</title>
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
            }

            .header1 {
                text-align: center;
                padding: 80px 20px 40px;
                margin-top: 60px;
                color:#003366;
                position: relative;
                overflow: hidden;
            }
            .header1 h1 {                                                                                           
                font-size: 2.8rem;
                font-weight: 700;
                margin-bottom: 15px;
            }
            .header1 p {
                max-width: 750px;
                margin: 0 auto;
                font-size: 1.1rem;
                line-height: 1.6;
                opacity: 0.95;
            }

            .nav-tabs {
                display: flex;
                justify-content: center;
                gap: 10px;
                padding: 30px 20px;
                position: sticky;
                top: 0;
                z-index: 100;
            }
            .nav-tab {
                padding: 12px 30px;
                border: 2px solid #e0e0e0;
                border-radius: 50px;
                font-weight: 600;
                font-size: 15px;
                color: #666;
                cursor: pointer;
                transition: all 0.3s ease;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }
            .nav-tab:hover {
                border-color: #667eea;
                color: #667eea;
                transform: translateY(-2px);
            }
            .nav-tab.active {
                background-color:#003366;
                color: white;
                border-color: #003366;
                box-shadow: 0 4px 15px rgba(0, 51, 102, 0.4);
            }

            .sub-tabs {
                display: flex;
                justify-content: center;
                gap: 40px;
                margin: 0 auto 30px;
                border-bottom: 2px solid #e0e0e0;
                max-width: 1200px;
                padding: 0 20px;
            }
            .sub-tab {
                border: none;
                font-weight: 600;
                font-size: 17px;
                color: #666;
                cursor: pointer;
                padding: 12px 20px;
                border-bottom: 3px solid transparent;
                transition: all 0.3s ease;
                position: relative;
            }
            .sub-tab:hover {
                color: #667eea;
            }
            .sub-tab.active {
                color: #003366;
                border-bottom-color: #003366;
            }
            .search-container {
                position: relative;
                margin-bottom: 50px;
                margin-top: -30px;
            }

            .search-bar {
                width: 100%;
                height: 20px;
                padding: 20px 24px;
                font-size: 16px;
                border: none;
                border-radius: 16px;
                outline: none;
                background: #f7fafc;
                transition: all 0.3s ease;
                box-shadow: 0 4px 10px rgba(0, 0, 0, 0.10);
            }

            .search-bar:focus {
                box-shadow: 0 6px 15px rgba(0, 0, 0, 0.15);
            }

            .search-bar::placeholder {
                color: #a0aec0;
            }

            .content-container {
                max-width: 1200px;
                margin: 30px auto;
                padding: 40px;
                background: white;
                border-radius: 20px;
                box-shadow: 0 4px 20px rgba(0,0,0,0.08);
            }

            .articles-container {
                display: flex;
                flex-direction: column;
                gap: 20px;
            }
            .article-card {
                display: flex;
                gap: 25px;
                padding: 25px;
                border-radius: 15px;
                border: 1px solid #f0f0f0;
                transition: all 0.3s ease;
                position: relative;
                overflow: hidden;
            }
            .article-card:hover {
                transform: translateX(5px);
                box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            }
            .article-image {
                width: 180px;
                height: 140px;
                object-fit: cover;
                border-radius: 15px;
                flex-shrink: 0;
            }
            .article-content {
                flex: 1;
                display: flex;
                flex-direction: column;
                gap: 10px;
            }
            .article-content h3 {
                margin: 0;
                font-size: 1.3rem;
                color: #1a1a1a;
                font-weight: 600;
                line-height: 1.4;
            }
            .article-content p {
                margin: 0;
                font-size: 0.95rem;
                color: #666;
                line-height: 1.6;
            }
            .article-footer {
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
            }
            .read-btn:hover {
                gap: 12px;
                color: #764ba2;
            }
            .heart-btn {
                background: none;
                border: none;
                cursor: pointer;
                font-size: 22px;
                color: #ccc;
                transition: all 0.3s ease;
                margin-left: auto;
            }
            .heart-btn:hover {
                color: #ff6b6b;
                transform: scale(1.2);
            }
            .heart-btn.active {
                color: #ff6b6b;
                animation: heartBeat 0.3s ease;
            }
            @keyframes heartBeat {
                0%, 100% {
                    transform: scale(1);
                }
                50% {
                    transform: scale(1.3);
                }
            }

            .videos-section {
                max-width: 1100px;
                margin: 0 auto;
                background: white;
                border-radius: 24px;
                padding: 40px;
                box-shadow: 0 10px 40px rgba(0, 0, 0, 0.08);
            }

            .videos-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 30px;
            }

            .videos-header h1 {
                font-size: 42px;
                color: #003366;
                font-weight: 700;
            }

            .videos-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(380px, 1fr));
                gap: 30px;
            }

            .video-card {
                border-radius: 10px;
                overflow: hidden;
                width: 100%;
                cursor: pointer;
            }

            .video-thumbnail {
                position: relative;
                width: 100%;
                height: 0;
                padding-bottom: 56.25%;
                overflow: hidden;
            }

            .video-thumbnail iframe {
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                border: none;
            }

            .play-overlay {
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                bottom: 0;
                background: rgba(0, 0, 0, 0.3);
                display: flex;
                align-items: center;
                justify-content: center;
                transition: all 0.3s ease;
            }

            .video-card:hover .play-overlay {
                background: rgba(0, 0, 0, 0.5);
            }

            .play-button {
                width: 70px;
                height: 70px;
                background: rgba(255, 255, 255, 0.95);
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                transition: all 0.3s ease;
            }

            .play-button i {
                color: #6b21ff;
                font-size: 28px;
                margin-left: 4px;
            }

            .video-card:hover .play-button {
                transform: scale(1.1);
                background: white;
            }

            .video-info {
                padding: 20px;
                color:#1a1a2e;
            }

            .video-category {
                color: #868e96;
                font-size: 12px;
                font-weight: 600;
                text-transform: uppercase;
                letter-spacing: 1px;
                margin-bottom: 8px;
            }

            .video-title {
                font-size: 18px;
                color: gray;
                line-height: 1.4;
            }

            @media (max-width: 768px) {
                .videos-section {
                    padding: 20px;
                }

                .videos-header h1 {
                    font-size: 32px;
                }

                .videos-grid {
                    grid-template-columns: 1fr;
                }

                .filter-tabs {
                    overflow-x: auto;
                    flex-wrap: nowrap;
                    -webkit-overflow-scrolling: touch;
                }
            }
            @media (max-width: 768px) {
                .header1 h1 {
                    font-size: 2rem;
                }
                .content-container {
                    padding: 20px;
                    margin: 20px;
                }
                .article-card {
                    flex-direction: column;
                }
                .article-image {
                    width: 100%;
                    height: 200px;
                }
                .videos-grid {
                    grid-template-columns: 1fr;
                }
                .nav-tabs {
                    flex-direction: column;
                    gap: 10px;
                }
                .sub-tabs {
                    gap: 20px;
                }
            }

            .title_a {
                margin-bottom: 40px;
            }

            .title_a p {
                font-size: 36px;
                font-weight: 800;
                color: #003366;
                letter-spacing: -1px;
                margin-left:30px;
            }

        </style>

        <script>
        // Main Tab
            function switchMainTab(tabName, event){
            document.querySelectorAll('.nav-tab').forEach(btn => btn.classList.remove('active'));
            document.querySelectorAll('.tab-content').forEach(sec => sec.style.display = 'none');
            document.getElementById(tabName).style.display = 'block';
            if (event && event.currentTarget) event.currentTarget.classList.add('active');
            // Set default sub-tab for main tab
            if (tabName === 'onlineSafety'){
            showSubContent('articles1', document.querySelector('#onlineSafety .sub-tab'));
            } else if (tabName === 'careersEducation'){
            showSubContent('articles2', document.querySelector('#careersEducation .sub-tab'));
            }
            }

        // Sub Tabs
            function showSubContent(id, element){
            const parent = element.closest('.tab-content');
            parent.querySelectorAll('.sub-content').forEach(sc => sc.style.display = 'none');
            parent.querySelectorAll('.sub-tab').forEach(sb => sb.classList.remove('active'));
            document.getElementById(id).style.display = 'block';
            element.classList.add('active');
            }

        // Favorites
         function toggleHeart(button, id, title, description, image, category, link) {
    // Get favorites from localStorage
    let favorites = JSON.parse(localStorage.getItem('favorites')) || { articles: [], videos: [] };
    
    // Check if this article is already in favorites
    const index = favorites.articles.findIndex(a => a.id === id);

    if (index === -1) {
        // Add article to favorites
        favorites.articles.push({ id, title, description, image, category, link });
        button.innerHTML = '<i class="fas fa-heart"></i>';
        alert("Added to favorites!");
    } else {
        // Remove article from favorites
        favorites.articles.splice(index, 1);
        button.innerHTML = '<i class="far fa-heart"></i>';
        alert("Removed from favorites!");
    }
    
    // Save back to localStorage
    localStorage.setItem('favorites', JSON.stringify(favorites));

    // Redirect to favorites page
    window.location.href = 'fav.jsp';
}


            function toggleVideoHeart(element, videoId, videoTitle, videoUrl, videoCategory){
            element.classList.toggle('active');
            let favorites = JSON.parse(localStorage.getItem('favorites')) || {articles:[], videos:[]};
            const existingIndex = favorites.videos.findIndex(item => item.id === videoId);
            if (existingIndex > - 1){
            favorites.videos.splice(existingIndex, 1); element.classList.remove('active'); alert('Removed from favorites!');
            } else {
            favorites.videos.push({id:videoId, title:videoTitle, videoId:videoUrl, category:videoCategory});
            element.classList.add('active');
            if (confirm('Added to favorites! View now?')) window.location.href = 'fav.jsp';
            }
            localStorage.setItem('favorites', JSON.stringify(favorites));
            }

        // Load
            window.onload = function(){
            switchMainTab('onlineSafety');
            let favorites = JSON.parse(localStorage.getItem('favorites')) || {articles:[], videos:[]};
            document.querySelectorAll('.heart-btn').forEach(btn => {
            const id = btn.getAttribute('data-id');
            if (id && favorites.articles.some(a => a.id === id)) btn.classList.add('active');
            });
            }
        </script>
    </head>

    <body>
        <div class="header1">
            <h1>Your Guide To Online Safety</h1>
            <p>Learn how to protect your online life with our articles, videos, and resources covering topics from digital privacy to cybersecurity careers.</p>
        </div>

        <!-- Main Tabs -->
        <div class="nav-tabs">
            <button class="nav-tab" onclick="switchMainTab('onlineSafety', event)">Online Safety & Privacy</button>
            <button class="nav-tab" onclick="switchMainTab('careersEducation', event)">Careers & Education</button>
        </div>

        <!-- Online Safety -->
        <div id="onlineSafety" class="tab-content">
            <div class="sub-tabs">
                <button class="sub-tab" onclick="showSubContent('articles1', this)">Articles</button>
                <button class="sub-tab" onclick="showSubContent('videos1', this)">Videos</button>
            </div>

            <!-- Articles -->
            <div id="articles1" class="sub-content" style="display:block">

                <div class="content-container">
                    <div class="articles-container">
                        <!-- Example Article Card -->
                        <div class="title_a">
                            <p>Articles</p>
                        </div>
                        <div class="search-container">
                            <input type="text" class="search-bar" placeholder="🔍 Search articles...">
                        </div>
                        <div class="article-card">
                            <img src="images/firsta6.jpg" class="article-image">
                            <div class="article-content">
                                <h3>Online Safety Tips For Older Adults</h3>
                                <p>Being online today is now a daily routine for most of us, no matter your age. Learn essential safety practices to protect yourself online.</p>
                                <div class="article-footer">
                                    <a href="ResourceDetailServlet?id=207" class="read-btn">Read <i class="fas fa-arrow-right"></i></a>
                                    <button class="heart-btn" data-id="207" onclick="toggleHeart(this, '207', 'Online Safety Tips For Older Adults', 'Being online today is now a daily routine for most of us, no matter your age. Learn essential safety practices to protect yourself online.', 'images/firsta6.jpg', 'Online Safety', 'ResourceDetailServlet?id=207')"><i class="far fa-heart"></i></button>
                                </div>
                            </div>
                        </div>

                        <div class="article-card">
                            <img src="images/firsta5.jpg" alt="Digital IDs" class="article-image">
                            <div class="article-content">
                                <h3>What You Need to Know about Digital IDs and Mobile Driver's Licenses Cybersecurity</h3>
                                <p>In many parts around the United States and elsewhere around the globe, pulling out your driver's license might now be as simple as unlocking your phone.</p>
                                <div class="article-footer">
                                    <a href="ResourceDetailServlet?id=208" class="read-btn">Read <i class="fas fa-arrow-right"></i></a>
                                    <button class="heart-btn" data-id="208" onclick="toggleHeart(this, '208', 'What You Need to Know about Digital IDs and Mobile Driver\'s Licenses Cybersecurity', 'In many parts around the United States and elsewhere around the globe, pulling out your driver\'s license might now be as simple as unlocking your phone.', 'images/firsta5.jpg', 'Online Safety', 'ResourceDetailServlet?id=208')">
                                        <i class="far fa-heart"></i>
                                    </button>
                                </div>
                            </div>
                        </div>
                        <div class="article-card">
                            <img src="images/firsta4.jpg" alt="Social Security Scams" class="article-image">
                            <div class="article-content">
                                <h3>How to Avoid Social Security Scams: Spot the Red Flags and Protect Yourself</h3>
                                <p>Social Security scams are one of the most common and costly forms of fraud targeting Americans today. Learn how to protect yourself.</p>
                                <div class="article-footer">
                                    <a href="ResourceDetailServlet?id=209" class="read-btn">Read <i class="fas fa-arrow-right"></i></a>
                                    <button class="heart-btn" data-id="209" onclick="toggleHeart(this, '209', 'How to Avoid Social Security Scams: Spot the Red Flags and Protect Yourself', 'Social Security scams are one of the most common and costly forms of fraud targeting Americans today. Learn how to protect yourself.', 'images/firsta4.jpg', 'Online Safety', 'ResourceDetailServlet?id=209')">
                                        <i class="far fa-heart"></i>
                                    </button>
                                </div>
                            </div>
                        </div>
                        <div class="article-card">
                            <img src="images/firsta3.jpg" alt="Charity Scams" class="article-image">
                            <div class="article-content">
                                <h3>How to Avoid Charity Scams</h3>
                                <p>Scammers prey on your kindness and often take advantage of tragic disasters. Here's how to donate safely and protect your money.</p>
                                <div class="article-footer">
                                    <a href="ResourceDetailServlet?id=210" class="read-btn">Read <i class="fas fa-arrow-right"></i></a>
                                    <button class="heart-btn" data-id="210" onclick="toggleHeart(this, '210', 'How to Avoid Charity Scams', 'Scammers prey on your kindness and often take advantage of tragic disasters. Here\\'s how to donate safely and protect your money.', 'images / firsta3.jpg', 'Online Safety', 'ResourceDetailServlet?id = 210')">
                                        <i class="far fa-heart"></i>
                                    </button>
                                </div>
                            </div>
                        </div>

                        <div class="article-card">
                            <img src="images/firsta1.jpg" alt="Document Sharing" class="article-image">
                            <div class="article-content">
                                <h3>Document Sharing Security Tips: How to Stay Safe with Shared Docs</h3>
                                <p>In both our professional and personal lives, shared documents are an integral part of how we connect with others.</p>
                                <div class="article-footer">
                                    <a href="ResourceDetailServlet?id=211" class="read-btn">Read <i class="fas fa-arrow-right"></i></a>
                                    <button class="heart-btn" data-id="211" onclick="toggleHeart(this, '211', 'Document Sharing Security Tips: How to Stay Safe with Shared Docs', 'In both our professional and personal lives, shared documents are an integral part of how we connect with others.', 'images/firsta1.jpg', 'Online Safety', 'ResourceDetailServlet?id=211')">
                                        <i class="far fa-heart"></i>
                                    </button>
                                </div>
                            </div>
                        </div>

                        <div class="article-card">
                            <img src="images/firsta2.jpg" alt="Scammers Target" class="article-image">
                            <div class="article-content">
                                <h3>Why Do Scammers Target Older Adults?</h3>
                                <p>As we spend more of our lives online every year, we're all now targets for scammers and other criminals.</p>
                                <div class="article-footer">
                                    <a href="ResourceDetailServlet?id=212" class="read-btn">Read <i class="fas fa-arrow-right"></i></a>
                                    <button class="heart-btn" data-id="212" onclick="toggleHeart(this, '212', 'Why Do Scammers Target Older Adults?', 'As we spend more of our lives online every year, we\\'re all now targets for scammers and other criminals.', 'images / firsta2.jpg', 'Online Safety', 'ResourceDetailServlet?id = 212')">
                                        <i class="far fa-heart"></i>
                                    </button>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>
            </div>

            <!-- Videos -->
            <div id="videos1" class="sub-content" style="display:none">
                <div class="videos-container">
                    <div class="videos-section">
                        <div class="videos-header">
                            <h1>Videos</h1>
                        </div><br>
                        <div class="search-container">
                            <input type="text" class="search-bar" placeholder="🔍 Search videos...">
                        </div>

                        <div class="videos-grid">
                            <!-- Video 1 - Cybersecurity Awareness -->
                            <div class="video-card" onclick="openVideo('LuRrLRE1Qb8')">
                                <div class="video-thumbnail">
                                    <iframe src="https://www.youtube.com/embed/jESyCaHWez4" allowfullscreen></iframe>
                                </div>
                                <div class="video-info">
                                    <div class="video-category">CYBERSECURITY</div>
                                    <div class="video-title">Cybersecurity Awareness - Protect Your Digital Life</div>
                                </div>
                            </div>

                            <!-- Video 2 - Password Security -->
                            <div class="video-card" onclick="openVideo('aEmF3Iylvr4')">
                                <div class="video-thumbnail">
                                    <iframe src="https://www.youtube.com/embed/aEmF3Iylvr4" allowfullscreen></iframe>
                                </div>
                                <div class="video-info">
                                    <div class="video-category">PASSWORD SECURITY</div>
                                    <div class="video-title">How to Create Strong Passwords</div>
                                </div>
                            </div>

                            <!-- Video 3 - Phishing Scams -->
                            <div class="video-card" onclick="openVideo('Y8KHYbJv7Ek')">
                                <div class="video-thumbnail">
                                    <iframe src="https://www.youtube.com/embed/bWs3L4URGow" allowfullscreen></iframe>
                                </div>
                                <div class="video-info">
                                    <div class="video-category">ONLINE SAFETY</div>
                                    <div class="video-title">What is Phishing? - Stay Safe Online</div>
                                </div>
                            </div>

                            <!-- Video 4 - Two-Factor Authentication -->
                            <div class="video-card" onclick="openVideo('0mvCeNsTa1g')">
                                <div class="video-thumbnail">
                                    <iframe src="https://www.youtube.com/embed/0mvCeNsTa1g" allowfullscreen></iframe>
                                </div>
                                <div class="video-info">
                                    <div class="video-category">AUTHENTICATION</div>
                                    <div class="video-title">Two-Factor Authentication Explained</div>
                                </div>
                            </div>

                            <!-- Video 5 - Social Media Privacy -->
                            <div class="video-card" onclick="openVideo('Hgbv1g-DM1g')">
                                <div class="video-thumbnail">
                                    <iframe src="https://www.youtube.com/embed/wOFnPn4iZms" allowfullscreen></iframe>
                                </div>
                                <div class="video-info">
                                    <div class="video-category">PRIVACY</div>
                                    <div class="video-title">Social Media Privacy Settings Guide</div>
                                </div>
                            </div>

                            <!-- Video 6 - Online Scams -->
                            <div class="video-card" onclick="openVideo('JbC9Xaxw2js')">
                                <div class="video-thumbnail">
                                    <iframe src="https://www.youtube.com/embed/D_TyvQs4yws" allowfullscreen></iframe>
                                </div>
                                <div class="video-info">
                                    <div class="video-category">SCAM AWARENESS</div>
                                    <div class="video-title">How to Spot and Avoid Online Scams</div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Careers & Education -->
        <div id="careersEducation" class="tab-content" style="display:none">
            <div class="sub-tabs">
                <button class="sub-tab" onclick="showSubContent('articles2', this)">Articles</button>
                <button class="sub-tab" onclick="showSubContent('videos2', this)">Videos</button>
            </div>

            <!-- Articles -->
            <div id="articles2" class="sub-content" style="display:block">

                <div class="content-container">
                    <div class="articles-container">
                        <div class="title_a">
                            <p>Articles</p>
                        </div>
                        <div class="search-container">
                            <input type="text" class="search-bar" placeholder="🔍 Search articles...">
                        </div>
                        <div class="article-card">
                            <img src="images/seca1.jpg" alt="Career Paths" class="article-image">
                            <div class="article-content">
                                <h3>Cybersecurity Tips for College Students</h3>
                                <p>Between classes, clubs, jobs, homework, and the occasional nap, today's college students juggle a lot. But there's another task every student should keep on their list: cybersecurity.</p>
                                <div class="article-footer">
                                    <a href="ResourceDetailServlet?id=201" class="read-btn">Read <i class="fas fa-arrow-right"></i></a>
                                    <button class="heart-btn" data-id="201" onclick="toggleHeart(this, '201', 'Cybersecurity Tips for College Students', 'Between classes, clubs, jobs, homework, and the occasional nap, today\\'s college students juggle a lot.But there\\'s another task every student should keep on their list: cybersecurity.', 'images/seca1.jpg', 'Education', 'ResourceDetailServlet?id=201')">
                                        <i class="far fa-heart"></i>
                                    </button>
                                </div>
                            </div>
                        </div>
                        <div class="article-card">
                            <img src="images/seca3.jpg" alt="Career Paths" class="article-image">
                            <div class="article-content">
                                <h3>The Evolution of Ethical Hacking: From Curiosity to Cybersecurity</h3>
                                <p>The term "ethical hacking" was coined in 1995 by IBM Vice President John Patrick, but the practice itself has roots that stretch back much further.</p>
                                <div class="article-footer">
                                    <a href="ResourceDetailServlet?id=202" class="read-btn">Read <i class="fas fa-arrow-right"></i></a>
                                    <button class="heart-btn" data-id="202" onclick="toggleHeart(this, '202', 'The Evolution of Ethical Hacking: From Curiosity to Cybersecurity', 'The term ethical hacking was coined in 1995 by IBM Vice President John Patrick, but the practice itself has roots that stretch back much further.', 'images/seca3.jpg', 'Careers', 'ResourceDetailServlet?id=202')">
                                        <i class="far fa-heart"></i>
                                    </button>
                                </div>
                            </div>
                        </div>

                        <div class="article-card">
                            <img src="images/seca4.jpg" alt="Career Paths" class="article-image">
                            <div class="article-content">
                                <h3>How to Be an Awesome Cyber Mentor</h3>
                                <p>Help close the cyber workforce gap by mentoring the next generation.</p>
                                <div class="article-footer">
                                    <a href="ResourceDetailServlet?id=203" class="read-btn">Read <i class="fas fa-arrow-right"></i></a>
                                    <button class="heart-btn" data-id="203" onclick="toggleHeart(this, '203', 'How to Be an Awesome Cyber Mentor', 'Help close the cyber workforce gap by mentoring the next generation.', 'images/seca4.jpg', 'Careers', 'ResourceDetailServlet?id=203')">
                                        <i class="far fa-heart"></i>
                                    </button>
                                </div>
                            </div>
                        </div>

                        <div class="article-card">
                            <img src="images/seca5.jpg" alt="Career Paths" class="article-image">
                            <div class="article-content">
                                <h3>6 Cybersecurity Certifications Worth Exploring</h3>
                                <p>Cybersecurity certifications typically take time and cost serious money – use our guide to understand how to level up your security career smartly!</p>
                                <div class="article-footer">
                                    <a href="ResourceDetailServlet?id=204" class="read-btn">Read <i class="fas fa-arrow-right"></i></a>
                                    <button class="heart-btn" data-id="204" onclick="toggleHeart(this, '204', '6 Cybersecurity Certifications Worth Exploring', 'Cybersecurity certifications typically take time and cost serious money – use our guide to understand how to level up your security career smartly!', 'images/seca5.jpg', 'Careers', 'ResourceDetailServlet?id=204')">
                                        <i class="far fa-heart"></i>
                                    </button>
                                </div>
                            </div>
                        </div>

                        <div class="article-card">
                            <img src="images/seca6.jpg" alt="Career Paths" class="article-image">
                            <div class="article-content">
                                <h3>How To Write a Cyber Resume and LinkedIn That Gets Results</h3>
                                <p>If you're hunting for a job in cybersecurity, you're aware that your resume and LinkedIn profile are critical to getting hired in this competitive field. But how do you create a resume that gets noticed?</p>
                                <div class="article-footer">
                                    <a href="ResourceDetailServlet?id=205" class="read-btn">Read <i class="fas fa-arrow-right"></i></a>
                                    <button class="heart-btn" data-id="205" onclick="toggleHeart(this, '205', 'How To Write a Cyber Resume and LinkedIn That Gets Results', 'If you\\'re hunting for a job in cybersecurity, you\\'re aware that your resume and LinkedIn profile are critical to getting hired in this competitive field. But how do you create a resume that gets noticed?', 'images/seca6.jpg', 'Careers', 'ResourceDetailServlet?id=205')">
                                        <i class="far fa-heart"></i>
                                    </button>
                                </div>
                            </div>
                        </div>

                        <div class="article-card">
                            <img src="images/seca2.jpg" alt="Start Career" class="article-image">
                            <div class="article-content">
                                <h3>Cyber Groups with Local Chapters You Can Join Today!</h3>
                                <p>Cybersecurity is a community, even if it might not always feel like it with your nose buried in your laptop.</p>
                                <div class="article-footer">
                                    <a href="ResourceDetailServlet?id=206" class="read-btn">Read <i class="fas fa-arrow-right"></i></a>
                                    <button class="heart-btn" data-id="206" onclick="toggleHeart(this, '206', 'Cyber Groups with Local Chapters You Can Join Today!', 'Cybersecurity is a community, even if it might not always feel like it with your nose buried in your laptop.', 'images/seca2.jpg', 'Careers', 'ResourceDetailServlet?id=206')">
                                        <i class="far fa-heart"></i>
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Videos -->
            <div id="videos2" class="sub-content" style="display:none">
                <div class="videos-container">
                    <div class="videos-section">
                        <div class="videos-header">
                            <h1>Videos</h1>
                        </div>
                        <div class="search-container">
                            <input type="text" class="search-bar" placeholder="🔍 Search videos...">
                        </div>

                        <div class="videos-grid">
                            <!-- Video 1 - Cybersecurity Career Path -->
                            <div class="video-card" onclick="openVideo('YgVJMcP9pGA')">
                                <div class="video-thumbnail">
                                    <iframe src="https://www.youtube.com/embed/v7BNtpw53AA" allowfullscreen></iframe>
                                </div>
                                <div class="video-info">
                                    <div class="video-category">CAREER PATH</div>
                                    <div class="video-title">How to Start a Career in Cybersecurity</div>
                                </div>
                            </div>

                            <!-- Video 2 - Ethical Hacking -->
                            <div class="video-card" onclick="openVideo('3Kq1MIfTWCE')">
                                <div class="video-thumbnail">
                                    <iframe src="https://www.youtube.com/embed/3Kq1MIfTWCE" allowfullscreen></iframe>
                                </div>
                                <div class="video-info">
                                    <div class="video-category">ETHICAL HACKING</div>
                                    <div class="video-title">What is Ethical Hacking? Complete Guide</div>
                                </div>
                            </div>

                            <!-- Video 3 - Cybersecurity Certifications -->
                            <div class="video-card" onclick="openVideo('I5cW7Z3JAFM')">
                                <div class="video-thumbnail">
                                    <iframe src="https://www.youtube.com/embed/2iF_S9-OVMI" allowfullscreen></iframe>
                                </div>
                                <div class="video-info">
                                    <div class="video-category">CERTIFICATIONS</div>
                                    <div class="video-title">Top Cybersecurity Certifications for 2024</div>
                                </div>
                            </div>

                            <!-- Video 4 - Day in Life of Cybersecurity -->
                            <div class="video-card" onclick="openVideo('HNoEt9HGGyw')">
                                <div class="video-thumbnail">
                                    <iframe src="https://www.youtube.com/embed/dUjNVzzqTiA" allowfullscreen></iframe>
                                </div>
                                <div class="video-info">
                                    <div class="video-category">CAREER INSIGHTS</div>
                                    <div class="video-title">A Day in the Life of a Cybersecurity Professional</div>
                                </div>
                            </div>

                            <!-- Video 5 - Cybersecurity Skills -->
                            <div class="video-card" onclick="openVideo('sbbQ-5fjH3c')">
                                <div class="video-thumbnail">
                                    <iframe src="https://www.youtube.com/embed/5xWnmUEi1Qw" allowfullscreen></iframe>
                                </div>
                                <div class="video-info">
                                    <div class="video-category">SKILLS</div>
                                    <div class="video-title">Essential Skills for Cybersecurity Jobs</div>
                                </div>
                            </div>

                            <!-- Video 6 - Cybersecurity Education -->
                            <div class="video-card" onclick="openVideo('U_P23SqJaDc')">
                                <div class="video-thumbnail">
                                    <iframe src="https://www.youtube.com/embed/rz0RL4Xue-A" allowfullscreen></iframe>
                                </div>
                                <div class="video-info">
                                    <div class="video-category">EDUCATION</div>
                                    <div class="video-title">Cybersecurity Education and Learning Path</div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script>
            function openVideo(videoId) {
                window.open(`https://www.youtube.com/watch?v=${videoId}`, '_blank');
            }

            // Filter tabs functionality
            const filterTabs = document.querySelectorAll('.filter-tab');
            filterTabs.forEach(tab => {
                tab.addEventListener('click', function() {
                    filterTabs.forEach(t => t.classList.remove('active'));
                    this.classList.add('active');
                });
            });

            // Search functionality
            const searchBars = document.querySelectorAll('.search-bar');
            searchBars.forEach(searchBar => {
                searchBar.addEventListener('input', function(e) {
                    const searchTerm = e.target.value.toLowerCase();
                    const parent = this.closest('.sub-content');
                    
                    // Search in articles
                    const articleCards = parent.querySelectorAll('.article-card');
                    articleCards.forEach(card => {
                        const title = card.querySelector('h3')?.textContent.toLowerCase() || '';
                        const description = card.querySelector('p')?.textContent.toLowerCase() || '';
                        if (title.includes(searchTerm) || description.includes(searchTerm)) {
                            card.style.display = 'flex';
                        } else {
                            card.style.display = 'none';
                        }
                    });

                    // Search in videos
                    const videoCards = parent.querySelectorAll('.video-card');
                    videoCards.forEach(card => {
                        const title = card.querySelector('.video-title')?.textContent.toLowerCase() || '';
                        const category = card.querySelector('.video-category')?.textContent.toLowerCase() || '';
                        if (title.includes(searchTerm) || category.includes(searchTerm)) {
                            card.style.display = 'block';
                        } else {
                            card.style.display = 'none';
                        }
                    });
                });
            });
        </script>
        <%@ include file="Footer.jsp" %>
    </body>
</html>