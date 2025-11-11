<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>About Us - National Cybersecurity Alliance</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>
<style>
/* Reset */
* { margin: 0; padding: 0; box-sizing: border-box; }
body {
    font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
    background: #f4f7fb;
    color: #1a1a2e;
    line-height: 1.6;
}

/* Hero Section */
.hero {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 100px 80px 80px;
    position: relative;
    height:780px;
    overflow: hidden;
}
.hero-text {
    flex: 1;
    max-width: 600px;
}
.hero-text h1 {
    font-size: 3rem;
    font-weight: 700;
    color: #003366;
    margin-bottom: 20px;
}
.hero-text .tagline {
    font-size: 1.2rem;
    color: #4a5568;
    font-style: italic;
}
.globe-container {
    width: 400px;
    height: 400px;
    position: relative;
}
.globe {
    width: 100%;
    height: 100%;
    border-radius: 50%;
    background: radial-gradient(circle at 30% 30%, rgba(255,255,255,0.3), transparent),
                linear-gradient(135deg, #e8f0f7 0%, #d8e5f2 100%);
    box-shadow: 0 20px 60px rgba(0,51,102,0.15);
    position: relative;
    border: 3px solid rgba(255,255,255,0.5);
    animation: rotate 25s linear infinite;
}
@keyframes rotate {
    from { transform: rotate(0deg); }
    to { transform: rotate(360deg); }
}
.floating-dot {
    position: absolute;
    width: 8px;
    height: 8px;
    background: #4aa6ff;
    border-radius: 50%;
    animation: float 6s ease-in-out infinite;
}
.dot-1 { top: 10%; left: 20%; animation-delay: 0s; }
.dot-2 { top: 30%; right: 10%; animation-delay: 1s; }
.dot-3 { bottom: 20%; left: 15%; animation-delay: 2s; }
.dot-4 { bottom: 10%; right: 20%; animation-delay: 3s; }
@keyframes float {
    0%,100% { transform: translateY(0px); opacity: 0.6; }
    50% { transform: translateY(-15px); opacity: 1; }
}

/* Section Titles */
section h2 {
    font-size: 2.5rem;
    color: #003366;
    text-align: center;
    margin-bottom: 40px;
}

/* Who We Are */
.who-we-are {
    padding: 80px 40px;
    background: #ffffff;
}
.who-we-are p {
    text-align: center;
    color: #4a5568;
    max-width: 850px;
    margin: 0 auto 20px;
    font-size: 1.1rem;
}

/* Info Cards */
.cards-container {
    display: flex;
    justify-content: center;
    flex-wrap: wrap;
    gap: 30px;
    margin-top: 40px;
}
.info-card {
    background: #f8f9fb;
    width: 280px;
    padding: 30px;
    border-radius: 16px;
    text-align: center;
    box-shadow: 0 8px 20px rgba(0,0,0,0.05);
    transition: all 0.4s ease;
}
.info-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 12px 30px rgba(0,70,150,0.15);
    background: linear-gradient(135deg, #7cbfff, #a0d8ff);
    color: white;
}
.info-card .icon {
    font-size: 3rem;
    margin-bottom: 15px;
    color: #4aa6ff;
}
.info-card:hover .icon {
    color: white;
}
.info-card h3 {
    font-size: 1.3rem;
    margin-bottom: 10px;
}

/* Mission & Vision */
.mission-vision {
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
    gap: 40px;
    margin-top: 60px;
}
.mission, .vision {
    background: #e8f0f7;
    padding: 30px;
    border-radius: 16px;
    width: 300px;
    text-align: center;
}
.mission h3, .vision h3 {
    margin-bottom: 15px;
    color: #003366;
}
.mission p, .vision p {
    color: #4a5568;
}

/* Responsive */
@media (max-width:1024px) { .hero { flex-direction: column; text-align:center; padding:80px 40px; } }
@media (max-width:768px) {
    .hero-text h1 { font-size:2rem; }
    .globe-container { width: 300px; height: 300px; margin-top: 30px; }
    .cards-container { flex-direction: column; align-items:center; }
    .mission-vision { flex-direction: column; align-items:center; }
}
</style>
</head>
<body>
<jsp:include page="navbar.jsp" />

<!-- Hero Section -->
<section class="hero">
    <div class="hero-text">
        <h1>Empowering a More Secure, Interconnected World</h1>
        <p class="tagline">Together, we build a safer digital future for everyone.</p>
    </div>
    <div class="globe-container">
        <div class="globe">
            <div class="floating-dot dot-1"></div>
            <div class="floating-dot dot-2"></div>
            <div class="floating-dot dot-3"></div>
            <div class="floating-dot dot-4"></div>
        </div>
    </div>
</section>

<!-- Who We Are -->
<section class="who-we-are">
    <h2>Who We Are</h2>
    <p>The National Cybersecurity Alliance is a non-profit organization on a mission to create a more secure, interconnected world.</p>
    <p>We work together with one goal in mind: to make cybersecurity easier and more accessible for everyone.</p>

    <div class="cards-container">
        <div class="info-card">
            <div class="icon"><i class="fas fa-shield-alt"></i></div>
            <h3>Cybersecurity Advocacy</h3>
            <p>We educate families and organizations to protect against cybercrime.</p>
        </div>
        <div class="info-card">
            <div class="icon"><i class="fas fa-handshake"></i></div>
            <h3>Strong Partnerships</h3>
            <p>We partner with governments and corporations to amplify our digital safety message.</p>
        </div>
        <div class="info-card">
            <div class="icon"><i class="fas fa-globe"></i></div>
            <h3>Accessibility & Awareness</h3>
            <p>Making cybersecurity easy and accessible so everyone benefits safely from technology.</p>
        </div>
    </div>

    <div class="mission-vision">
        <div class="mission">
            <h3>Our Mission</h3>
            <p>Empower individuals and organizations with knowledge, resources, and tools for safe digital experiences.</p>
        </div>
        <div class="vision">
            <h3>Our Vision</h3>
            <p>A world where everyone can enjoy technology confidently and securely.</p>
        </div>
    </div>
</section>

<jsp:include page="Footer.jsp" />
</body>
</html>
