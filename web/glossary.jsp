<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cyber Security Glossary</title>
    <style>
       * {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    min-height: 100vh;
    color: #333;
}

.container1 {
    max-width: 1100px;
    margin: 0 auto;
    margin-top: 8%;
}

.header1 {
    background: white;
    border-radius: 20px;
    padding: 60px 50px;
    margin-bottom: 40px;
    box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
    text-align: center;
    position: relative;
    overflow: hidden;
}

.header1::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    height: 6px;
    background: linear-gradient(90deg, #667eea, #764ba2, #f093fb, #4facfe);
    background-size: 300% 100%;
    animation: gradientShift 3s ease infinite;
}

@keyframes gradientShift {
    0%, 100% { background-position: 0% 50%; }
    50% { background-position: 100% 50%; }
}

.header1 h1 {
    font-size: 56px;
    font-weight: 700;
background-color: #003366;
    -webkit-text-fill-color: transparent;
    background-clip: text;
    margin-bottom: 15px;
    letter-spacing: -1px;
}

.header1 p {
    font-size: 18px;
    color: #666;
    font-weight: 400;
}

/* Alphabet Navigation Container */
.alphabet-nav {
    background: white;
    border-radius: 20px;
    padding: 30px;
    margin-bottom: 40px;
    box-shadow: 0 10px 40px rgba(0, 0, 0, 0.15);
    display: flex;
    flex-wrap: wrap;
    gap: 12px;
    justify-content: center;
    align-items: center;
}

.alphabet-nav a {
    width: 45px;
    height: 45px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    text-decoration: none;
    border-radius: 12px;
    font-weight: 600;
    font-size: 16px;
    transition: all 0.3s ease;
    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
}

.alphabet-nav a:hover {
    transform: translateY(-3px) scale(1.1);
    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.6);
}

/* Main Content Container */
.glossary-content {
    background: white;
    border-radius: 20px;
    padding: 50px;
    box-shadow: 0 20px 60px rgba(0, 0, 0, 0.2);
}

.letter-section {
    margin-bottom: 60px;
    padding-bottom: 40px;
    border-bottom: 2px solid #f0f0f0;
}

.letter-section:last-child {
    border-bottom: none;
}

.letter-title {
    font-size: 72px;
    font-weight: 800;
   background-color:#003366;
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
    margin-bottom: 30px;
    display: inline-block;
    position: relative;
}

.term-card {
    background: linear-gradient(135deg, #f8f9ff 0%, #ffffff 100%);
    border-radius: 16px;
    padding: 35px;
    margin-bottom: 25px;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
    position: relative;
    transition: all 0.3s ease;
    border-left: 4px solid transparent;
}

.term-card:hover {
    transform: translateX(5px);
    box-shadow: 0 8px 30px rgba(102, 126, 234, 0.2);
    border-left-color:#003366;
}

.term-title {
    font-size: 26px;
    font-weight: 700;
    color: #2d3748;
    margin-bottom: 15px;
    display: flex;
    align-items: center;
    gap: 10px;
}


.term-description {
    font-size: 16px;
    line-height: 1.8;
    color: #4a5568;
    margin-bottom: 18px;
}



.favorite-icon {
    position: absolute;
    top: 35px;
    right: 35px;
    width: 28px;
    height: 28px;
    cursor: pointer;
    opacity: 0.3;
    transition: all 0.3s ease;
    filter: drop-shadow(0 2px 4px rgba(0,0,0,0.1));
}

.favorite-icon:hover {
    opacity: 1;
    transform: scale(1.2);
}

.favorite-icon.active {
    opacity: 1;
}

.favorite-icon svg {
    width: 100%;
    height: 100%;
    fill: none;
    stroke: #667eea;
    transition: all 0.3s ease;
}

.favorite-icon:hover svg,
.favorite-icon.active svg {
    fill: #667eea;
    stroke: #667eea;
}

/* Responsive Design */
@media (max-width: 768px) {
    .header1 h1 {
        font-size: 36px;
    }
    
    .header1 p {
        font-size: 16px;
    }
    
    .glossary-content {
        padding: 30px 20px;
    }
    
    .letter-title {
        font-size: 48px;
    }
    
    .term-card {
        padding: 25px;
    }
    
    .alphabet-nav {
        padding: 20px;
        gap: 8px;
    }
    
    .alphabet-nav a {
        width: 38px;
        height: 38px;
        font-size: 14px;
    }
}

/* Scroll to top button */
.scroll-top {
    position: fixed;
    bottom: 30px;
    right: 30px;
    width: 50px;
    height: 50px;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    border-radius: 50%;
    cursor: pointer;
    display: none;
    align-items: center;
    justify-content: center;
    font-size: 24px;
    box-shadow: 0 4px 20px rgba(102, 126, 234, 0.5);
    transition: all 0.3s ease;
    z-index: 1000;
}

.scroll-top:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 30px rgba(102, 126, 234, 0.7);
}

.scroll-top.show {
    display: flex;
}
    </style>
</head>
<body>
    
    <jsp:include page="navbar.jsp" />
    <div class="container1">
        <div class="header1">
            <h1>Cyber Security Glossary</h1>
            <p>Comprehensive guide to cybersecurity terminology</p>
        </div>

        <!-- A Section --><div class="alphabet-nav">
        <div class="letter-section">
            
            <div class="letter-title">A</div>
            
            <div class="term-card">
               
                <div class="term-title">AI Tools</div>
                <div class="term-description">Software programs that use AI techniques to achieve specific goals. This includes Generative AI such as ChatGPT, Copilot, and DALL-E.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Artificial Intelligence (AI)</div>
                <div class="term-description">The application of mathematics and software code to teach computers how to understand, synthesize, and generate knowledge in ways similar to how people do it.</div>
            </div>

            <div class="term-card">
                
                <div class="term-title">Advanced Persistent Threat (APT)</div>
                <div class="term-description">A prolonged and targeted cyberattack in which an intruder gains access to a network and remains undetected for an extended period, typically to steal data rather than cause damage.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Antivirus Software</div>
                <div class="term-description">A program designed to detect, prevent, and remove malicious software (malware) from computer systems and networks to protect against various cyber threats.</div>
            </div>
       
        <!-- B Section -->
        <div class="letter-section">
            <div class="letter-title">B</div>
            
            <div class="term-card">
              
                <div class="term-title">Backing Up</div>
                <div class="term-description">The process of copying data for recovery purposes in case the original data is lost or corrupted.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Bad Actor</div>
                <div class="term-description">Someone who tries to steal information or exploit computer systems and networks maliciously. These cybercriminals operate outside the rules with the intent of doing damage or nabbing information.</div>
            </div>

            <div class="term-card">
              
                <div class="term-title">Botnet</div>
                <div class="term-description">A network of private computers infected with malicious software and controlled as a group without the owners' knowledge to perform various malicious activities such as DDoS attacks or spam distribution.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Brute Force Attack</div>
                <div class="term-description">A trial-and-error method used by attackers to decode encrypted data such as passwords or encryption keys by trying many possibilities until the correct one is found.</div>
            </div>
        </div>

        <!-- C Section -->
        <div class="letter-section">
            <div class="letter-title">C</div>
            
            <div class="term-card">
              
                <div class="term-title">Cryptography</div>
                <div class="term-description">The practice and study of techniques for secure communication in the presence of adversaries, involving creating written or generated codes that allow information to be kept secret.</div>
            </div>

            <div class="term-card">
              
                <div class="term-title">Cyber Attack</div>
                <div class="term-description">An attempt by hackers to damage or destroy a computer network or system, often to steal sensitive data, disrupt operations, or cause harm to the targeted organization.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Cloud Security</div>
                <div class="term-description">A set of policies, controls, procedures, and technologies that work together to protect cloud-based systems, data, and infrastructure from threats and vulnerabilities.</div>
            </div>

            <div class="term-card">
              
                <div class="term-title">Command and Control (C&C)</div>
                <div class="term-description">The infrastructure that attackers use to send commands to compromised systems and receive data from them, typically used in botnet operations and advanced persistent threats.</div>
            </div>
        </div>

        <!-- D Section -->
        <div class="letter-section">
            <div class="letter-title">D</div>
            
            <div class="term-card">
                
                <div class="term-title">Data Breach</div>
                <div class="term-description">A security incident in which sensitive, protected, or confidential data is accessed, copied, transmitted, viewed, stolen, or used by an unauthorized individual or entity.</div>
            </div>

            <div class="term-card">
              
                <div class="term-title">DDoS Attack (Distributed Denial of Service)</div>
                <div class="term-description">A malicious attempt to disrupt the normal traffic of a targeted server, service, or network by overwhelming it with a flood of internet traffic from multiple sources.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Dark Web</div>
                <div class="term-description">A part of the internet that is intentionally hidden and requires specific software, configurations, or authorization to access, often used for anonymous communication and illegal activities.</div>
            </div>

            <div class="term-card">
             
                <div class="term-title">Digital Forensics</div>
                <div class="term-description">The process of uncovering and interpreting electronic data for use in a court of law or to investigate cybercrimes and security incidents.</div>
            </div>
        </div>

        <!-- E Section -->
        <div class="letter-section">
            <div class="letter-title">E</div>
            
            <div class="term-card">
               
                <div class="term-title">Encryption</div>
                <div class="term-description">The process of converting information or data into a code to prevent unauthorized access, ensuring that only authorized parties can read and process the data.</div>
            </div>

            <div class="term-card">
                
                <div class="term-title">Endpoint Security</div>
                <div class="term-description">The practice of securing endpoints or entry points of end-user devices such as desktops, laptops, and mobile devices from being exploited by malicious actors and campaigns.</div>
            </div>

            <div class="term-card">
              
                <div class="term-title">Exploit</div>
                <div class="term-description">A piece of software, data, or sequence of commands that takes advantage of a bug or vulnerability to cause unintended behavior or gain unauthorized access to a computer system.</div>
            </div>

            <div class="term-card">
                
                <div class="term-title">Ethical Hacking</div>
                <div class="term-description">The authorized practice of bypassing system security to identify potential data breaches and threats in a network, performed by professionals to improve an organization's security posture.</div>
            </div>
        </div>

        <!-- F Section -->
        <div class="letter-section">
            <div class="letter-title">F</div>
            
            <div class="term-card">
              
                <div class="term-title">Firewall</div>
                <div class="term-description">A network security system that monitors and controls incoming and outgoing network traffic based on predetermined security rules, acting as a barrier between trusted and untrusted networks.</div>
            </div>

            <div class="term-card">
                
                <div class="term-title">Phishing</div>
                <div class="term-description">A fraudulent attempt to obtain sensitive information by disguising oneself as a trustworthy entity in electronic communication, typically through deceptive emails or websites.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Forensic Analysis</div>
                <div class="term-description">The detailed examination of digital evidence to identify, preserve, recover, analyze, and present facts and opinions about the digital information in legal proceedings or investigations.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Two-Factor Authentication (2FA)</div>
                <div class="term-description">An extra layer of security requiring not only a password and username but also something that only the user has access to, such as a physical token or mobile device code.</div>
            </div>
        </div>

        <!-- G Section -->
        <div class="letter-section">
            <div class="letter-title">G</div>
            
            <div class="term-card">
                
                <div class="term-title">Gray Hat Hacker</div>
                <div class="term-description">A computer security expert who may sometimes violate laws or typical ethical standards but does not have the malicious intent typical of a black hat hacker.</div>
            </div>

            <div class="term-card">
                
                <div class="term-title">GDPR (General Data Protection Regulation)</div>
                <div class="term-description">A comprehensive data protection law in the European Union that regulates how organizations handle and protect personal data of EU citizens.</div>
            </div>

            <div class="term-card">
                
                <div class="term-title">Gateway</div>
                <div class="term-description">A network point that acts as an entrance to another network, often serving as a critical security checkpoint for traffic entering or leaving a network.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Governance</div>
                <div class="term-description">The framework of rules, practices, and processes by which an organization ensures accountability, fairness, and transparency in its cybersecurity operations and data management.</div>
            </div>
        </div>

        <!-- H Section -->
        <div class="letter-section">
            <div class="letter-title">H</div>
            
            <div class="term-card">
              
                <div class="term-title">Hacker</div>
                <div class="term-description">An individual who uses computer programming skills to gain unauthorized access to systems and networks, which can be for malicious purposes or ethical security testing.</div>
            </div>

            <div class="term-card">
                
                <div class="term-title">Honeypot</div>
                <div class="term-description">A decoy system or network set up to attract cyberattackers and detect, deflect, or study hacking attempts to gain insight into attack methods and improve security.</div>
            </div>

            <div class="term-card">
                
                <div class="term-title">HTTPS (Hypertext Transfer Protocol Secure)</div>
                <div class="term-description">An extension of HTTP that uses encryption to secure communications over a computer network, commonly used for secure communication over the internet.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Hash Function</div>
                <div class="term-description">A mathematical algorithm that converts an input into a fixed-size string of characters, which appears random, commonly used for data integrity verification and password storage.</div>
            </div>
        </div>

        <!-- I Section -->
        <div class="letter-section">
            <div class="letter-title">I</div>
            
            <div class="term-card">
                
                <div class="term-title">Identity Theft</div>
                <div class="term-description">The fraudulent acquisition and use of a person's private identifying information, usually for financial gain, such as credit card fraud or opening accounts in someone else's name.</div>
            </div>

            <div class="term-card">
                
                <div class="term-title">Intrusion Detection System (IDS)</div>
                <div class="term-description">A device or software application that monitors a network or systems for malicious activity or policy violations and produces reports to a management station.</div>
            </div>

            <div class="term-card">
                
                <div class="term-title">IP Address</div>
                <div class="term-description">A unique numerical label assigned to each device connected to a computer network that uses the Internet Protocol for communication, serving as the device's identifier.</div>
            </div>

            <div class="term-card">
                
                <div class="term-title">Incident Response</div>
                <div class="term-description">An organized approach to addressing and managing the aftermath of a security breach or cyberattack, with the goal of handling the situation to limit damage and reduce recovery time and costs.</div>
            </div>
        </div>

        <!-- J Section -->
        <div class="letter-section">
            <div class="letter-title">J</div>
            
            <div class="term-card">
               
                <div class="term-title">JavaScript Injection</div>
                <div class="term-description">A type of attack where malicious JavaScript code is injected into web applications, allowing attackers to manipulate web pages and steal sensitive information from users.</div>
            </div>

            <div class="term-card">
                               <div class="term-title">Jailbreaking</div>
                <div class="term-description">The process of removing software restrictions imposed by the operating system on devices like smartphones and tablets, which can expose the device to security vulnerabilities.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Jump Box</div>
                <div class="term-description">A hardened computer on a network used to access and manage devices in separate security zones, serving as a secure gateway between different network segments.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">JSON Web Token (JWT)</div>
                <div class="term-description">A compact, URL-safe means of representing claims to be transferred between two parties, commonly used for authentication and authorization in web applications.</div>
            </div>
        </div>

        <!-- K Section -->
        <div class="letter-section">
            <div class="letter-title">K</div>
            
            <div class="term-card">
               
                <div class="term-title">Keylogger</div>
                <div class="term-description">Malicious software or hardware that records every keystroke made on a computer, often used to steal passwords, credit card numbers, and other sensitive information.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Kerberos</div>
                <div class="term-description">A network authentication protocol designed to provide strong authentication for client-server applications using secret-key cryptography and a trusted third party.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Kill Chain</div>
                <div class="term-description">A model describing the stages of a cyberattack from reconnaissance to data exfiltration, used by security professionals to understand and prevent attacks at each stage.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Known Vulnerability</div>
                <div class="term-description">A security weakness in software or hardware that has been discovered and documented, making it a potential target for exploitation if not patched.</div>
            </div>
        </div>

        <!-- L Section -->
        <div class="letter-section">
            <div class="letter-title">L</div>
            
            <div class="term-card">
               
                <div class="term-title">Least Privilege</div>
                <div class="term-description">A security principle that gives users only the minimum levels of access needed to perform their job functions, reducing the potential damage from accidents or malicious intent.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Logic Bomb</div>
                <div class="term-description">Malicious code intentionally inserted into software that executes a harmful function when specific conditions are met, such as a particular date or event.</div>
            </div>

            <div class="term-card">
                
                <div class="term-title">Log File</div>
                <div class="term-description">A file that records events, transactions, or messages generated by an application, operating system, or network device, crucial for security monitoring and incident investigation.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Lateral Movement</div>
                <div class="term-description">The technique attackers use to progressively move through a network in search of key assets and data after gaining initial access to the system.</div>
            </div>
        </div>

        <!-- M Section -->
        <div class="letter-section">
            <div class="letter-title">M</div>
            
            <div class="term-card">
               
                <div class="term-title">Malware</div>
                <div class="term-description">Malicious software designed to harm, exploit, or otherwise compromise computer systems, networks, or devices, including viruses, worms, trojans, ransomware, and spyware.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Multi-Factor Authentication (MFA)</div>
                <div class="term-description">A security system that requires more than one method of authentication from independent categories of credentials to verify the user's identity for a login or transaction.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Man-in-the-Middle Attack (MITM)</div>
                <div class="term-description">A cyberattack where an attacker secretly intercepts and potentially alters communications between two parties who believe they are directly communicating with each other.</div>            </div>

            <div class="term-card">
              
                <div class="term-title">Metadata</div>
                <div class="term-description">Data that provides information about other data, such as when a file was created, modified, or accessed, which can be valuable for security analysis and forensic investigations.</div>            </div>
        </div>

        
        
        
        <!-- N Section -->
        <div class="letter-section">
            <div class="letter-title">N</div>
            
            <div class="term-card">
               
                <div class="term-title">Network Security</div>
                <div class="term-description">The practice of protecting computer networks from intruders, whether targeted attackers or opportunistic malware, through hardware and software technologies.</div>
            </div>
         <div class="term-card">
               
                <div class="term-title">NIST (National Institute of Standards and Technology)</div>
                <div class="term-description">A U.S. government agency that develops cybersecurity standards, guidelines, and best practices to help organizations better manage and reduce cybersecurity risks.</div>
            </div>
         <div class="term-card">
              
                <div class="term-title">Network Segmentation</div>
                <div class="term-description">The practice of dividing a computer network into smaller segments to improve performance and security by limiting the spread of threats within the network.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Non-Repudiation</div>
                <div class="term-description">A security principle that ensures individuals or entities cannot deny their actions, providing proof of the origin and integrity of data for accountability purposes.</div>
            </div>
        
        </div>
        
        <!-- O Section -->
        <div class="letter-section">
            <div class="letter-title">O</div>
            
            <div class="term-card">
              
                <div class="term-title">OWASP (Open Web Application Security Project)</div>
                <div class="term-description">A nonprofit organization focused on improving software security through community-led open-source projects, including the OWASP Top 10 list of web application security risks.</div>
            </div>

            <div class="term-card">
              
                <div class="term-title">OAuth</div>
                <div class="term-description">An open standard for access delegation commonly used to grant websites or applications limited access to user information without exposing passwords.</div>            </div>

            <div class="term-card">
                
                <div class="term-title">Operating System Security</div>
                <div class="term-description">Measures and techniques used to protect operating systems from threats, including proper configuration, patch management, and access controls.</div>
            </div>

            <div class="term-card">
                
                <div class="term-title">One-Time Password (OTP)</div>
                <div class="term-description">A password that is valid for only one login session or transaction, providing enhanced security by preventing replay attacks and password theft.</div>
            </div>
        </div>

        <!-- P Section -->
        <div class="letter-section">
            <div class="letter-title">P</div>
            
            <div class="term-card">
               
                <div class="term-title">Penetration Testing</div>
                <div class="term-description">An authorized simulated cyberattack on a computer system performed to evaluate the security of the system and identify vulnerabilities that could be exploited by attackers.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Patch Management</div>
                <div class="term-description">The process of identifying, acquiring, testing, and installing software updates to address vulnerabilities and improve security and functionality.</div>
            </div>

            <div class="term-card">
             
                <div class="term-title">Public Key Infrastructure (PKI)</div>
                <div class="term-description">A framework of policies, procedures, and technologies for creating, managing, distributing, and revoking digital certificates to enable secure electronic communication.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Privilege Escalation</div>
                <div class="term-description">An attack technique where an attacker exploits a vulnerability to gain elevated access to resources that are normally protected from an application or user.</div>
            </div>
        </div>

        <!-- Q Section -->
        <div class="letter-section">
            <div class="letter-title">Q</div>
            
            <div class="term-card">
              
                <div class="term-title">Quarantine</div>
                <div class="term-description">The isolation of files, programs, or systems suspected of containing malware to prevent them from spreading or causing further damage while being analyzed.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Quantum Cryptography</div>
                <div class="term-description">An emerging encryption technology that uses quantum mechanics principles to secure data transmission, offering theoretically unbreakable security.</div>
            </div>

            <div class="term-card">
              
                <div class="term-title">Query Injection</div>
                <div class="term-description">A code injection technique used to attack data-driven applications by inserting malicious code into queries, including SQL injection and NoSQL injection attacks.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Quality Assurance (QA) Security</div>
                <div class="term-description">The process of testing software applications for security vulnerabilities and ensuring security requirements are met throughout the development lifecycle.</div>
            </div>
        </div>

        <!-- R Section -->
        <div class="letter-section">
            <div class="letter-title">R</div>
            
            <div class="term-card">
                
                <div class="term-title">Ransomware</div>
                <div class="term-description">A type of malware that encrypts a victim's files and demands payment in exchange for the decryption key, preventing access to data until the ransom is paid.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Risk Assessment</div>
                <div class="term-description">The process of identifying, analyzing, and evaluating cybersecurity risks to determine the likelihood and impact of potential threats to organizational assets.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Rootkit</div>
                <div class="term-description">A collection of malicious software tools that enable unauthorized access to a computer or network while actively hiding its presence from users and security software.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Remote Access Trojan (RAT)</div>
                <div class="term-description">Malware that allows an attacker to remotely control an infected computer, enabling data theft, surveillance, and further system compromise.</div>
            </div>
        </div>

        <!-- S Section -->
        <div class="letter-section">
            <div class="letter-title">S</div>
            
            <div class="term-card">
             
                <div class="term-title">Social Engineering</div>
                <div class="term-description">Psychological manipulation tactics used to trick people into divulging confidential information, bypassing security measures, or performing actions that compromise security.</div>
            </div>

            <div class="term-card">
             
                <div class="term-title">SQL Injection</div>
                <div class="term-description">A code injection technique that exploits vulnerabilities in database-driven applications by inserting malicious SQL statements into entry fields for execution.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Spyware</div>
                <div class="term-description">Malicious software that secretly monitors and collects information about a user's activities, browsing habits, and personal data without their knowledge or consent.</div>
            </div>

            <div class="term-card">
                
                <div class="term-title">Security Information and Event Management (SIEM)</div>
                <div class="term-description">A solution that provides real-time analysis of security alerts generated by applications and network hardware, helping organizations detect and respond to threats.</div>
            </div>
        </div>

        <!-- T Section -->
        <div class="letter-section">
            <div class="letter-title">T</div>
            
            <div class="term-card">
               
                <div class="term-title">Trojan Horse</div>
                <div class="term-description">Malicious software disguised as legitimate software that tricks users into installing it, providing attackers with unauthorized access to the victim's system.</div>
            </div>

            <div class="term-card">
              
                <div class="term-title">Threat Intelligence</div>
                <div class="term-description">Evidence-based knowledge about existing or emerging threats that helps organizations understand the risks they face and make informed security decisions.</div>
            </div>

            <div class="term-card">
              
                <div class="term-title">TLS/SSL (Transport Layer Security/Secure Sockets Layer)</div>
                <div class="term-description">Cryptographic protocols that provide secure communications over computer networks, commonly used to secure web browsing, email, and other data transfers.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Tokenization</div>
                <div class="term-description">A data security technique that replaces sensitive data with non-sensitive substitute tokens, reducing the risk of data exposure during storage and transmission.</div>
            </div>
        </div>

        <!-- U Section -->
        <div class="letter-section">
            <div class="letter-title">U</div>
            
            <div class="term-card">
               
                <div class="term-title">User Authentication</div>
                <div class="term-description">The process of verifying the identity of a user attempting to access a system or application, typically through credentials like passwords, biometrics, or tokens.</div>
            </div>

            <div class="term-card">
                
                <div class="term-title">URL Filtering</div>
                <div class="term-description">A security technique that blocks access to specific websites or web pages based on predefined policies to prevent access to malicious or inappropriate content.</div>
            </div>

          
        </div>

        
          <!-- V Section -->
        <div class="letter-section">
            <div class="letter-title">V</div>
            
            <div class="term-card">
               
                <div class="term-title">Vulnerability</div>
                <div class="term-description">A weakness in a system, application, or network that can be exploited by threats to gain unauthorized access, cause damage, or compromise security.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">VPN (Virtual Private Network)</div>
                <div class="term-description">A secure, encrypted connection over a public network that allows users to transmit data privately and securely, as if directly connected to a private network.</div>
            </div>

            <div class="term-card">
                
                <div class="term-title">Virus</div>
                <div class="term-description">A type of malicious software that attaches itself to legitimate programs or files and spreads from one computer to another, potentially causing damage or stealing data.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Vishing (Voice Phishing)</div>
                <div class="term-description">A social engineering attack conducted over the phone where attackers impersonate legitimate organizations to trick victims into revealing sensitive information.</div>
            </div>
        </div>

        <!-- W Section -->
        <div class="letter-section">
            <div class="letter-title">W</div>
            
            <div class="term-card">
                
                <div class="term-title">Worm</div>
                <div class="term-description">A self-replicating malware that spreads across networks without user intervention, consuming bandwidth and potentially delivering malicious payloads to infected systems.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Whitelisting</div>
                <div class="term-description">A security approach that only allows pre-approved applications, IP addresses, or email addresses to access systems or networks, blocking everything else by default.</div>
            </div>

            <div class="term-card">
              
                <div class="term-title">Web Application Firewall (WAF)</div>
                <div class="term-description">A security solution that monitors, filters, and blocks HTTP traffic to and from web applications, protecting against common web-based attacks like SQL injection and XSS.</div>
            </div>

            <div class="term-card">
                
                <div class="term-title">WiFi Security</div>
                <div class="term-description">Measures and protocols used to protect wireless networks from unauthorized access and eavesdropping, including encryption standards like WPA2 and WPA3.</div>
            </div>
        </div>

        <!-- X Section -->
        <div class="letter-section">
            <div class="letter-title">X</div>
            
            <div class="term-card">
               
                <div class="term-title">XSS (Cross-Site Scripting)</div>
                <div class="term-description">A web security vulnerability that allows attackers to inject malicious scripts into web pages viewed by other users, potentially stealing data or hijacking sessions.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">XML Injection</div>
                <div class="term-description">An attack technique where malicious XML code is injected into an application to exploit vulnerabilities in XML parsing, potentially leading to data theft or system compromise.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">X.509 Certificate</div>
                <div class="term-description">A digital certificate standard used in public key infrastructure to verify the identity of entities and establish secure communications over networks.</div>            </div>

            <div class="term-card">
                
                <div class="term-title">XSRF/CSRF (Cross-Site Request Forgery)</div>
                <div class="term-description">An attack that tricks authenticated users into executing unwanted actions on a web application by exploiting their existing session credentials.</div>
            </div>
        </div>

        <!-- Y Section -->
        <div class="letter-section">
            <div class="letter-title">Y</div>
            
            <div class="term-card">
                
                <div class="term-title">YARA Rules</div>
                <div class="term-description">A pattern-matching tool used by security researchers to identify and classify malware samples based on textual or binary patterns in files and processes.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Yellow Team</div>
                <div class="term-description">Security professionals who develop and maintain security tools, automation, and frameworks that support both red team (offensive) and blue team (defensive) operations.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Yubikey</div>
                <div class="term-description">A hardware authentication device that provides strong two-factor, multi-factor, and passwordless authentication to protect access to computers, networks, and online services.</div>
            </div>

            <div class="term-card">

                <div class="term-title">Year Zero Exploit</div>
                <div class="term-description">A vulnerability that is discovered and exploited before the software vendor becomes aware of it, leaving no time for patches or defenses to be developed.</div>
            </div>
        </div>

        <!-- Z Section -->
        <div class="letter-section">
            <div class="letter-title">Z</div>
            
            <div class="term-card">
                
                <div class="term-title">Zero-Day Exploit</div>
                <div class="term-description">A cyberattack that exploits a previously unknown software vulnerability before the vendor has had an opportunity to create a patch or fix for the security flaw.</div>
            </div>

            <div class="term-card">
               
                <div class="term-title">Zero Trust Architecture</div>
                <div class="term-description">A security model that requires strict identity verification for every person and device trying to access resources on a network, regardless of whether they are inside or outside the network perimeter.</div>
            </div>

            <div class="term-card">
              
                <div class="term-title">Zombie Computer</div>
                <div class="term-description">A computer connected to the internet that has been compromised by malware, allowing it to be remotely controlled to perform malicious tasks without the owner's knowledge.</div>
            </div>

            <div class="term-card">
                
                <div class="term-title">Zone Transfer</div>
                <div class="term-description">The process of copying DNS records from a primary DNS server to a secondary server, which if misconfigured can expose sensitive network information to attackers.</div>
            </div>
        </div>
        

        
        </div>
        
        
    </div>
        
        
    </div>
    
    <jsp:include page="Footer.jsp" />
</body>

</html>