
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>National Cybersecurity Alliance - Home</title>

    <!-- Google font (optional) -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">

    <style>
        /* ---------- Reset & base ---------- */
        *{box-sizing:border-box}
        body{margin:0;font-family:'Inter',sans-serif;background: linear-gradient(to bottom right, #e8e3f5 0%, #e3ecf7 50%, #dff0fa 100%);}
        a{text-decoration:none;color:inherit}
        .container{width:90%;max-width:1350px;margin:0 auto}

          /* ---------- Footer ---------- */
        .footer {
            background: linear-gradient(135deg, #0a1628 0%, #162642 100%);
            color: #fff;
            padding: 60px 0 30px;
            margin-top: 30px;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 20px;
        }

        .footer-top {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 60px;
            flex-wrap: wrap;
            gap: 30px;
        }

        .footer-brand {
            max-width: 400px;
        }

        .footer-logo {
            display: flex;
            gap: 15px;
            align-items: center;
            margin-bottom: 25px;
            
        }

      .logo-icon {
    width: 200px;
    height: 60px;
    background: #f7f7f7; /* soft light gray */
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 24px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.05);
}



        .logo-text {
            line-height: 1.3;
        }

        .logo-text .logo-main {
            font-weight: 700;
            font-size: 18px;
            letter-spacing: 0.5px;
        }

        .logo-text .logo-sub {
            font-size: 16px;
            opacity: 0.9;
        }

        .newsletter-section {
            margin-bottom: 25px;
        }

        .newsletter-title {
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 15px;
            color: #8fa8c7;
            font-weight: 600;
        }

        .newsletter {
            display: flex;
            gap: 10px;
        }

        .newsletter-input {
            padding: 12px 16px;
            border-radius: 8px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            background: rgba(255, 255, 255, 0.05);
            color: #fff;
            min-width: 250px;
            font-size: 14px;
        }

        .newsletter-input::placeholder {
            color: rgba(255, 255, 255, 0.5);
        }

        .newsletter-btn {
            background: linear-gradient(135deg, #5b4de8 0%, #4a3cc7 100%);
            border: none;
            padding: 12px 24px;
            border-radius: 8px;
            color: #fff;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .newsletter-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(91, 77, 232, 0.4);
        }

        .footer-right {
            display: flex;
            align-items: center;
            gap: 30px;
        }

        .language-selector {
            display: flex;
            align-items: center;
            gap: 8px;
            background: rgba(255, 255, 255, 0.05);
            padding: 10px 16px;
            border-radius: 8px;
            cursor: pointer;
            border: 1px solid rgba(255, 255, 255, 0.1);
            font-size: 14px;
        }

        .social-icons {
            display: flex;
            gap: 12px;
        }

        .social-link {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 42px;
            height: 42px;
            border-radius: 8px;
            background: rgba(255, 255, 255, 0.05);
            color: #fff;
            font-weight: 600;
            text-decoration: none;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
        }

        .social-link:hover {
            background: rgba(255, 255, 255, 0.1);
            transform: translateY(-3px);
            border-color: rgba(255, 255, 255, 0.2);
        }

        .footer-content {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 40px;
            margin-bottom: 50px;
        }

        .footer-column h4 {
            font-size: 13px;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            margin-bottom: 20px;
            color: #8fa8c7;
            font-weight: 600;
        }

        .footer-column ul {
            list-style: none;
            padding: 0;
        }

        .footer-column ul li {
            margin-bottom: 12px;
        }

        .footer-column ul li a {
            color: rgba(255, 255, 255, 0.85);
            text-decoration: none;
            font-size: 15px;
            transition: all 0.2s ease;
            display: inline-block;
        }

        .footer-column ul li a:hover {
            color: #fff;
            transform: translateX(5px);
        }

        .footer-bottom {
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            padding-top: 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 13px;
            color: rgba(255, 255, 255, 0.6);
            flex-wrap: wrap;
            gap: 20px;
        }

        .footer-bottom-left {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .footer-bottom-links {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
        }

        .footer-bottom-links a {
            color: rgba(255, 255, 255, 0.6);
            text-decoration: none;
            transition: color 0.2s ease;
        }

        .footer-bottom-links a:hover {
            color: #fff;
        }

        @media (max-width: 768px) {
            .footer-top {
                flex-direction: column;
            }

            .footer-right {
                flex-direction: column;
                align-items: flex-start;
            }

            .newsletter {
                flex-direction: column;
            }

            .newsletter-input {
                min-width: 100%;
            }

            .footer-content {
                grid-template-columns: repeat(2, 1fr);
                gap: 30px;
            }

            .footer-bottom {
                flex-direction: column;
                align-items: flex-start;
            }
        }
      
        

      
    </style>
</head>
<body>

 
   <!-- FOOTER -->
    <footer class="footer" id="about">
        <div class="container">
            <div class="footer-top">
                <div class="footer-brand">
                    <div class="footer-logo">
                        <div class="logo-icon"><div class="logo">
    <img src="images/logo_main.png" alt="Cyber Nexus Logo">
</div>
</div>
                        
                    </div>

                   
                </div>

                <div class="footer-right">
                    

                    <div class="social-icons">
                        <a class="social-link" href="#" title="Facebook">f</a>
                        <a class="social-link" href="#" title="LinkedIn">in</a>
                        <a class="social-link" href="#" title="X/Twitter">X</a>
                    </div>
                </div>
            </div>

            <div class="footer-content">
                <div class="footer-column">
                    <h4>Resources</h4>
                    <ul>
                        <li><a href="#">Online Safety and Privacy</a></li>
                        <li><a href="#">Careers and Education</a></li>
                        <li><a href="#">All Resources</a></li>
                        <li><a href="resources.jsp">All Articles and Resources</a></li>
                        <li><a href="#">All Press Stories and Awards</a></li>
                    </ul>
                </div>

                <div class="footer-column">
                    <h4>Cyber Glossary</h4>
                    <ul>
                        <li><a href="#">Malware</a></li>
                        <li><a href="#">Phishing</a></li>
                        <li><a href="#">Ransomware</a></li>
                        <li><a href="#">Encryption</a></li>
                        <li><a href="glossary.jsp">View All Terms</a></li>
                    </ul>
                </div>

                <div class="footer-column">
                    <h4>About Us</h4>
                    <ul>
                        <li><a href="about.jsp">About Us</a></li>
                        <li><a href="#">Our Mission</a></li>
                        <li><a href="#">Contact</a></li>
                        <li><a href="#">Careers</a></li>
                 
                    </ul>
                </div>

                <div class="footer-column">
                    <h4>Legal</h4>
                    <ul>
                        <li><a href="#">Privacy Policy</a></li>
                        <li><a href="#">Terms of Service<</a></li>
                        <li><a href="#">Cookie Policy</a></li>
                        <li><a href="#">Safe Word</a></li>
                        <li><a href="#">Then & Now</a></li>
                    </ul>
                </div>
            </div>

            <div class="footer-bottom">
                
                <div class="footer-bottom-links">
                    <a href="#">Cy Pres</a>
                    <a href="#">Privacy Policy</a>
                    <a href="#">Code of Conduct</a>
                    <a href="#">Brand Assets</a>
                    <a href="#">Cookie Settings</a>
                </div>
            </div>
        </div>
    </footer>

  
</body>
</html>
