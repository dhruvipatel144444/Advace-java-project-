import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ResourceDetailServlet")
public class ResourceDetailServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");
        String title = "";
        String date = "";
        String readTime = "";
        String image = "";
        String content = "";

        // Example static data (you can later fetch from DB)
        if ("11".equals(id)) {
            title = "Online Safety Tips For Older Adults";
            date = "Sep 29, 2025";
            readTime = "3 Min Read";
            image = "images/online-safety.jpg";
          content = """
<p>Being online today is now a daily routine for most of us, no matter your age.</p>
<p>But just as you make a habit of locking your front door or fastening your seat belt, you need to adopt a few behaviors to help keep you safe online. Consider the smoke alarm in your hallway or checking if a safety seal is broken on a food container. We learned safety precautions. Just as you made a habit of locking your front door or fastening your seatbelt “back then," new steps are needed now to stay secure in the digital age.</p>

<p>For more tips, check out our Then & Now workbook.</p>

<p><strong>Spot the scams</strong><br>
Then: Con artists tried to get you to buy counterfeit watches or play a rigged game of three-card monte.<br>
Now: Scammers use emails, texts, and phone calls to pressure you into paying them, often with gift cards, wire transfers, or cryptocurrency. Treat any unexpected, urgent request with suspicion, even if it seems like it is coming from someone you know. If anyone demands an unusual payment, it’s a scam – it's not rude to hang up immediately!</p>

<p><strong>Verify independently</strong><br>
Then: You’d double-check a request by calling a neighbor or your bank.<br>
Now: Criminals spoof caller IDs, create fake websites, and even use AI voice clones. If you're suspicious that a scammer is targeting you, don’t respond immediately. Pause and contact a trusted source directly, such as looking up a phone number on an official website instead of the link in a scammy email.</p>

<p><strong>Think before you click</strong><br>
Then: Junk mail went straight into the trash.<br>
Now: Dangerous links in emails, texts, or ads can infect your device instantly. If you didn’t expect it, don’t click links or reply – don't even click the "Unsubscribe" button.</p>

<p><strong>Keep devices up to date</strong><br>
Then: You changed your locks if you lost a house key.<br>
Now: Software updates keep you safe. They patch security holes and protect against hackers. Turn on automatic updates whenever possible.</p>

<p><strong>Use strong passwords</strong><br>
Then: You used a four-digit bank PIN at the ATM.<br>
Now: Criminals use powerful tools to guess short passwords. A strong password should be at least 16 characters long, unique to the account, and include a mix of letters, numbers, and symbols. Use a password manager program to keep track of all your passwords.</p>

<p><strong>Protect your privacy</strong><br>
Then: You kept some things to yourself.<br>
Now: Oversharing on social media can give criminals the clues they need to steal your identity, such as your birthdate and address. Share with care, and review your privacy settings regularly.</p>

<p><strong>Many modern crimes seem invisible today</strong><br>
Then: You could see a house break-in or the empty garage where your stolen car was.<br>
Now: Cybercrime is often invisible. Clicking a bad link may look harmless, but hidden malware can steal data for months without you noticing. You might get scammed and not realize it until months later.</p>

<p>You have the power to stay safe online! Online safety isn’t about fear. It’s about awareness. By understanding how threats have changed, you can take simple steps to protect yourself and your loved ones.</p>

<p>Want to go deeper? Check out our <strong>Then & Now Online Safety Workbook</strong>. It’s packed with easy-to-follow tips, examples, and activities designed to help older adults build confidence and stay secure online. Learn by yourself or with a loved one!</p>
""";

        }
        else if ("1".equals(id)) {
    title = "What You Need to Know about Digital IDs and Mobile Driver’s Licenses Cybersecurity";
    date = "Sep 15, 2025";
    readTime = "3 Min Read";
    image = "images/r1.jpg";
    content = """
<p>In many parts around the United States and elsewhere around the globe, pulling out your driver’s license might now be as simple as unlocking your phone.</p>

<p>Many governments are rolling out digital IDs and mobile driver’s licenses (often abbreviated as mDLs) that live on your smartphone. Instead of carrying a plastic card, you’ll be able to verify your identity with just a tap or scan.</p>

<p>Like many new technologies, digital IDs promise convenience and security. At the same time, though, they raise important cybersecurity and privacy questions.</p>

<p><strong>What is a mobile driver’s license?</strong><br>
A mobile driver’s license goes beyond the plastic card. Instead of living in your wallet, an mDL lives in your phone. It’s a digital credential issued by your state that’s stored in a secure app or mobile wallet, such as Apple Wallet or Google Wallet.</p>

<p>Unlike a physical card, an mDL can allow “selective disclosure.” For example, you can prove you’re over 21 without revealing your full name or home address to the requester. This represents a significant shift in how we share personal information.</p>

<p>In many locales, mDLs are in a development and pilot phase, so they might not be widely available where you live yet.</p>

<p><strong>The cybersecurity benefits of mDL</strong></p>
<ul>
<li>Harder to forge: Cryptographic protections make counterfeiting more difficult compared to physical IDs.</li><br>
        
<li>Tamper detection: Apps show if an ID has been altered or copied.</li><br>
<li>Less data exposure: You can be selective with the personal details you share.</li><br>
<li>Remote management: If your phone is lost or stolen, you can often revoke the digital ID – you can't do that with a physical card.</li>
</ul>
<br>
<p><strong>Risks to watch out for</strong></p>
<ul>
<li>Hacking and malware: If your phone is compromised, a bad actor could gain access to your digital ID.</li><br>
              
<li>Fake apps: Scammers may try to trick you into downloading fraudulent ID apps.</li><br>
<li>Privacy issues: Without strong laws, businesses or governments can request more data than necessary.</li><br>
<li>Inconsistent standards: Protections vary by state and country.</li><br>
</ul>
<br>
<p><strong>How to stay safe with a digital ID</strong></p>
<ul>
<li>Only use official apps or wallets.</li><br>
<li>Keep your phone secure with passcode/biometrics.</li><br>
<li>Update regularly.</li><br>
<li>Know your rights and opt for selective disclosure.</li><br>
<li>Stay skeptical of screenshots or sharing requests.</li><br>
</ul>
<br>
<p><strong>A new technology to identify yourself</strong><br>
Digital IDs and mobile driver’s licenses are on the horizon, bringing convenience, but also new cybersecurity considerations. They can offer stronger protections than a plastic card, but only if users and policymakers stay alert to the risks. As adoption grows, keep practicing good phone security, stay informed, and think before you share any digital info. A digital ID might become your most important credential, and you should treat it that way. For more cybersecurity tips, join our free email newsletter!</p>
""";
} else if ("2".equals(id)) {
    title = "Best Vacation and Travel Cybersecurity Tips";
    date = "May 27, 2025";
    readTime = "4 Min Read";
    image = "images/r2.jpg";
    content = """
<p>Whether you're lounging on a beach or hiking through the mountains, these days, you probably stay connected during your trip.</p>

<p>From snapping vacation selfies to booking hotels on the go to discovering five-star restaurants, travel and tech go hand in hand.</p>

<p>Unfortunately, cybercriminals know this too. No matter whether your bags are packed or not yet, read on for some simple vacation online safety tips to protect your devices, data, and peace of mind while on vacay mode.</p>

<p><strong>Before you go: Prepare your tech</strong></p>
<ul>
<li>Take Only What You Need – limit devices to reduce risk.</li><br>
              
<li>Update your devices and apps – install latest updates and enable automatic updates.</li><br>
<li>Turn on device locks – use strong PINs, passcodes, or biometrics.</li><br>
<li>Enable “Find My Device” features – set up remote tracking tools.</li><br>
<li>Adjust privacy settings – review app and social media privacy and disable unnecessary location tracking.</li><br>
<li>Back up your data – to cloud or external storage.</li><br>
</ul><br>

<p><strong>While you travel: stay smart on the go</strong></p>
<ul>
<li>Manage location sharing – only when necessary.</li><br>
<li>Think before you post – avoid sharing real-time updates.</li><br>
<li>Avoid public Wi-Fi risks – use VPN or phone hotspot.</li><br>
<li>Secure your devices – keep with you or in hotel safe.</li><br>
<li>Disable auto-connect – for Wi-Fi and Bluetooth.</li><br>
<li>Be cautious with public computers – log out completely.</li><br>
</ul>

<p><strong>Welcome home: Wrap up your trip safely</strong></p><br>
<ul>
<li>Review account activity – email, social media, finances.</li><br>
<li>Remove unused travel apps.</li><br>
<li>Sign up for cybersecurity newsletters for ongoing tips.</li><br>
</ul>
<br>
<p>Additional Resources:</p>
<ul>
<li>FCC: Cybersecurity Tips for International Travelers</li><br>
<li>CISA: Cybersecurity While Traveling Tip Sheet</li><br>
<li>ID Theft Center: Travel Safe Blog</li><br>
<li>NerdWallet: How to Travel Safely</li><br>
<li>Consumer Reports: Cyber Safety While Traveling</li><br>
<li>Iris Powered by Generali: 10 Summer Vacation Identity Protection Tips</li><br>
<li>AARP: Fraud Watch Network</li><br>
<li>State Department: High-Risk Area Travelers</li><br>
</ul>
""";
} else if ("3".equals(id)) {
    title = "6 Cybersecurity Certifications Worth Exploring";
    date = "Sep 22, 2025";
    readTime = "5 Min Read";
    image = "images/r3.jpg";
    content = """
<p>Cybersecurity certifications typically take time and cost serious money – use our guide to understand how to level up your security career smartly!</p>

<p>Whether you’re just dipping your toes into cybersecurity or you’re a seasoned pro looking to level up, certifications can be your weapon to getting the career and the higher salary you deserve!</p>

<p>But with dozens of options out there, where should you start? Let’s break down some of the most respected cybersecurity certifications so you know what they are, who they’re for, and why they matter.</p>

<p><strong>1. CompTIA Security+</strong><br>
Entry-level, globally recognized certification that proves you know the basics of network security, compliance, threats, and risk management.</p>

<p><strong>2. (ISC)² CISSP</strong><br>
Advanced, prestigious certification covering security architecture, risk management, and organizational security practices.</p>

<p><strong>3. GIAC GSEC</strong><br>
Mid-level, vendor-neutral cert for IT professionals wanting to pivot into security or broaden their skills.</p>

<p><strong>4. Offensive Security OSCP</strong><br>
Hands-on penetration testing certification focusing on practical skills.</p>

<p><strong>5. ISACA CISA</strong><br>
Certification for IT auditors, compliance professionals, emphasizing governance and regulatory standards.</p>

<p><strong>6. GIAC GCIH</strong><br>
Certified Incident Handler proving the ability to detect, respond to, and resolve cybersecurity incidents.</p>

<p>Bottom line: Choose a certification based on your career goal. CompTIA Security+ for beginners, GSEC for IT professionals moving into security, CISSP for leadership, CISA for compliance/auditing, OSCP for hands-on penetration testing, and GCIH for incident response.</p>
""";
} else if ("4".equals(id)) {
    title = "How You Can Help Secure Smaller Vendors";
    date = "Jun 9, 2025";
    readTime = "3 Min Read";
    image = "images/r4.jpg";
    content = """
<p>If you work in third-party risk management (TPRM), you face a growing challenge: how to keep your supply chain secure when many vendors are small businesses with limited cybersecurity resources?</p>

<p>These small vendors may not even have dedicated IT staff, let alone a security team. Still, they often handle sensitive data and connect directly to enterprise systems. This represents a vulnerability for not just these businesses, but everyone partnered with them.</p>

<p><strong>1. Communicate clear, prioritized expectations</strong><br>
Provide a simple security checklist and set expectations proportionate to the risk.</p>

<p><strong>2. Offer vendors tools and templates</strong><br>
Share low-cost cybersecurity tools and templates for policies, incident response plans, or acceptable use guidelines.</p>

<p><strong>3. Promote the basics</strong><br>
Patch known vulnerabilities, use strong passwords, enable MFA, back up data, and train staff on phishing scams.</p>

<p><strong>4. Position cybersecurity as part of the business relationship</strong><br>
Include obligations in contracts, request assessments, and foster cooperation.</p>

<p><strong>5. Wield your influence</strong><br>
Encourage vendors to participate in webinars, awareness months, and provide resources or feedback.</p>

<p>Cybersecurity is a team sport. Helping smaller vendors stay secure reduces risk and builds resilient partnerships.</p>
""";
}

else if ("101".equals(id)) { // Event 1: Convene Florida 2026
    title = "Convene: Florida 2026";
    date = "Mar 3 - 4, 2026";
    readTime = "Onsite Event";
    image = "images/u1.jpg";
    content = """
<h3>Onsite Event</h3>
<p><strong>Event date:</strong> Mar 3, 2026 | <span style='color:#008000;'>4 months FROM NOW</span></p>

<h2>Convene: Florida 2026</h2>
<p>At the Intersection of People and Security. March 3 - 4, 2026.</p>

<p><strong>Time left to Convene: Florida 2026</strong><br>
4 months<br>
9 days</p>

<p>Built by and for the community of professionals who care about people, culture and the real-world impact of security, Convene is your conference.</p>
<p>Learn from experts about the latest in security awareness, phishing campaigns, social engineering, behavioral science, managing human risk and more exciting topics!</p>

<p>The National Cybersecurity Alliance welcomes you to join peers who are tackling human risk from every angle – in the workplace, at home and in the community. Join us and connect, share and Convene.</p>

<p>Across two days, you’ll hear fresh perspectives that move beyond the basics, from preventing sextortion to the ins and outs of simulated phishing...</p>

<p><strong>The Venue & Hotel</strong><br>
Sheraton Sand Key<br>
1160 Gulf Blvd, Clearwater Beach, FL 33767<br>
Book your room by February 13th to receive a special discounted rate of $199/night plus applicable fees here.
</p>
<table style="border-collapse: collapse; width: 100%; margin-bottom: 16px; border: 1px solid #ccc; font-family: Arial, sans-serif;">
  <thead>
    <tr style="background-color: #f8f8f8;">
      <th style="padding: 12px 16px; text-align: left; font-size: 16px;">Dates</th>
      <th style="padding: 12px 16px; text-align: left; font-size: 16px;">Cost</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td style="padding: 12px 16px; line-height: 1.6;">
        Super Early Bird Tickets<br>October 6 - 31, 2025
      </td>
      <td style="padding: 12px 16px; line-height: 1.6;">$399</td>
    </tr>
    <tr style="background-color: #fafafa;">
      <td style="padding: 12px 16px; line-height: 1.6;">
        Early Bird Tickets<br>November 1 - December 15, 2025
      </td>
      <td style="padding: 12px 16px; line-height: 1.6;">$449</td>
    </tr>
    <tr>
      <td style="padding: 12px 16px; line-height: 1.6;">
        Standard Tickets<br>December 16, 2025 - February 15, 2026
      </td>
      <td style="padding: 12px 16px; line-height: 1.6;">$499</td>
    </tr>
    <tr style="background-color: #fafafa;">
      <td style="padding: 12px 16px; line-height: 1.6;">
        Last-Minute Tickets<br>February 16 - March 2, 2026
      </td>
      <td style="padding: 12px 16px; line-height: 1.6;">$520</td>
    </tr>
  </tbody>
</table>
<p>For group, nonprofit, or government discounts — contact <a href="mailto:allie@staysafeonline.org">allie@staysafeonline.org</a></p>

<p><a href="https://www.eventbrite.com/" target="_blank" style="color:red;font-weight:bold;text-decoration:none;">🎟 Get your ticket to Convene!</a></p>
""";

    
    
    
    
} else if ("102".equals(id)) { // Event 2: Cybersecurity Awareness Month
    title = "Cybersecurity Awareness Month Virtual Kick-off";
    date = "Oct 1, 2025";
    readTime = "Virtual Event";
    image = "images/u2.jpg";
    content = """
<h3>Virtual Event</h3>
<p><strong>Event date:</strong> Oct 1, 2025 | <span style='color:#c00;'>3 weeks AGO</span></p>

<h2>Cybersecurity Awareness Month Virtual Kick-off</h2>
<p>In honor of Cybersecurity Awareness Month.</p>

<p><strong>Webinar Available On-Demand</strong><br>Event Concluded</p>

<p>For more than two decades, Cybersecurity Awareness Month has been dedicated to teaching everyone how to stay safe and secure online...</p>

<p>Join the National Cybersecurity Alliance as we kick off Cybersecurity Awareness Month 2025 with government and industry leadership to explore recent and emerging federal initiatives, AI, and national security challenges.</p>

<p><strong>Sponsorships</strong><br>
Contact <a href="mailto:Max@staysafeonline.org">Max@staysafeonline.org</a> to learn more.
</p>

<p><a href="https://www.eventbrite.com/" target="_blank" style="color:red;font-weight:bold;text-decoration:none;">🎟 Book Your Event Ticket</a></p>
""";
}
        
        
        
        
else if ("201".equals(id)) {
            title = "Cybersecurity Tips for College Students";
            date = "Aug 18, 2025";
            readTime = "7 Min Read";
            image = "images/seca1.jpg";
            content = """
<h3>Cybersecurity Tips for College Students</h3>
<p>Between classes, clubs, jobs, homework, and the occasional nap, today's college students juggle a lot...</p>
<p><strong>1. Don’t sleep on your school email</strong><br>
Your .edu email address serves as a gateway to your accounts and data...</p>
<p><strong>2. Use strong, unique passwords</strong><br>
Never reuse the same password for multiple accounts...</p>
<p><strong>3. Turn on MFA</strong><br>
Adds an extra layer of security like a door bolt...</p>
<p><strong>4. Watch for scams</strong><br>
Phishing and fake DMs can happen anywhere...</p>
<p><strong>5. Keep devices updated</strong><br>
Updates fix critical security flaws...</p>
<p><strong>6. Backup your stuff</strong><br>
Use Google Drive or external hard drives...</p>
<p><strong>7. Lock your devices</strong><br>
Always secure your laptop and phone...</p>
<p><strong>8. Clean up your digital footprint</strong><br>
Review your privacy settings and delete old accounts...</p>
<p><strong>9. Know where to get help</strong><br>
Your school IT team is there for support...</p>
<p><strong>10. Be smart with AI</strong><br>
Use AI wisely — not for cheating!</p>
""";
        }

        else if ("202".equals(id)) {
            title = "The Evolution of Ethical Hacking: From Curiosity to Cybersecurity";
            date = "Aug 15, 2024";
            readTime = "4 Min Read";
            image = "images/seca3.jpg";
            content = """
<h3>The Evolution of Ethical Hacking</h3>
<p>The term 'ethical hacking' was coined in 1995 by IBM VP John Patrick, but its history goes much deeper...</p>
<p><strong>The Birth of the Hacker:</strong> In the 1960s, hacking meant optimizing systems creatively at MIT...</p>
<p><strong>Phreakers and Tiger Teams (1970s):</strong> Phone hackers explored telecom networks...</p>
<p><strong>The Rise of Black Hat Hackers:</strong> In the 1980s–90s, hacking became linked to cybercrime...</p>
<p><strong>Cybercrime Today:</strong> In 2023, global losses exceeded $12.5 billion...</p>
<p><strong>The Renaissance of Ethical Hackers:</strong> Professionals now protect systems legally...</p>
<p><strong>How Ethical Hackers Safeguard Businesses:</strong> Penetration testing and vulnerability scanning are key...</p>
<p><strong>Conclusion:</strong> Ethical hackers play a vital role in keeping the digital world safe.</p>
""";
        }
 
 else if ("203".equals(id)) {
    title = "How to Be an Awesome Cyber Mentor";
    date = "Jul 30, 2024";
    readTime = "6 Min Read";
    image = "images/seca4.jpg";
    content = """
<h3>How to Be an Awesome Cyber Mentor</h3>
<p><strong>Careers and Education</strong></p>
<p>Help close the cyber workforce gap by mentoring the next generation.</p>

<p>There is an extreme need for more workers in cyber, privacy, risk, and related fields. You might be aware of this – maybe a position at your organization has gone unfilled for a long time. Did you know you can do something about this (and it doesn't involve taking on two full-time jobs)?</p>

<p><strong>Become a mentor.</strong> With a few hours of time per year, you can help shape, educate, and prepare the next generation of cyber workers. You can help close the gap, and you might even help launch the career of someone who never pictured themselves in this industry.</p>

<p>Here's what the average mentee will expect of you:</p>
<ul>
<li>1–2 hours of your time per month</li>
<li>Some communication every so often</li>
<li>A willing attitude</li>
</ul>

<p>Not very demanding, is it? We'll break down some more details of mentorship and help you get started today.</p>

<h4>You can empower the next generation</h4>
<p>The internet is deeply integrated into our lives, yet poor security and privacy habits persist across age groups. You can have a hand in how the industry evolves by mentoring others.</p>

<p>The industry needs more pathways to welcome new talent. Mentorship widens that road. The field needs not only computer scientists but also communicators, marketers, designers, and writers. By becoming a mentor, you can help guide those with unique skills into cyber—even if they never imagined being here.</p>

<h4>What makes for a good mentor</h4>
<ol>
<li><strong>At least 3 years of professional experience.</strong> Mentees expect practical insight from your work experience. If you’re new, consider finding your own mentor first.</li>
<li><strong>1–2 hours per month.</strong> Schedule regular meetings—monthly works great. Respect your time and theirs. Mentorship doesn’t have to be formal, but it should be consistent.</li>
<li><strong>Passion for the industry.</strong> Be positive, kind, and encouraging. Your enthusiasm will inspire your mentee more than you think.</li>
</ol>

<h4>The mentor experience</h4>
<p>Every mentorship is unique. You might mentor a student or someone switching careers. Your goal: help them define career goals and take clear steps toward them. It’s not about giving them a job—it’s about helping them grow.</p>

<h4>You could get a mentor!</h4>
<p>Even seasoned professionals have mentors. If you’re early in your career, find someone to guide you. Mentorship helps at every level, from entry-level to CEO.</p>

<h4>Where to find someone to mentor</h4>
<p>You can find mentees on LinkedIn, through your network, or via mentorship programs. The National Cybersecurity Alliance also has an HBCU mentorship program connecting experienced mentors with aspiring professionals.</p>

<h4>Get involved right now</h4>
<p>Mentorship only takes a few hours but can shape someone’s entire career. Your advice can ripple through generations of cybersecurity professionals.</p>
""";
}

else if ("204".equals(id)) {
    title = "6 Cybersecurity Certifications Worth Exploring";
    date = "Sep 22, 2025";
    readTime = "5 Min Read";
    image = "images/seca5.jpg";
    content = """
<h3>6 Cybersecurity Certifications Worth Exploring</h3>
<p><strong>Careers and Education</strong></p>
<p>Cybersecurity certifications can take time and cost money – use this guide to level up your career smartly!</p>

<p>Whether you’re just starting out or already a pro, certifications can help you get the job and salary you deserve. Let’s explore some of the top certifications, who they’re for, and why they matter.</p>

<h4>1. CompTIA Security+</h4>
<p><strong>What it is:</strong> Entry-level certification covering basics of network security, compliance, threats, and risk management.</p>
<p><strong>Who it’s for:</strong> Beginners or IT professionals transitioning into security.</p>
<p><strong>Why it’s valuable:</strong> Globally recognized, no formal prerequisites, great first step for newcomers.</p>

<h4>2. (ISC)² CISSP</h4>
<p><strong>What it is:</strong> One of the most prestigious certifications for cybersecurity leaders and managers.</p>
<p><strong>Who it’s for:</strong> Experienced professionals aiming for roles like CISO or security manager.</p>
<p><strong>Why it’s valuable:</strong> Gold-standard credential requiring 5 years of experience. Globally respected for deep expertise.</p>

<h4>3. GIAC GSEC</h4>
<p><strong>What it is:</strong> Proves understanding of information security concepts like cryptography, defense in depth, and authentication.</p>
<p><strong>Who it’s for:</strong> IT professionals moving toward security roles.</p>
<p><strong>Why it’s valuable:</strong> Vendor-neutral, mid-level credential that adds credibility and skill recognition.</p>

<h4>4. Offensive Security OSCP</h4>
<p><strong>What it is:</strong> A hands-on certification focused on penetration testing. Known for its 24-hour practical exam.</p>
<p><strong>Who it’s for:</strong> Penetration testers, red team members, or ethical hackers.</p>
<p><strong>Why it’s valuable:</strong> Real-world hacking skills, globally respected, demonstrates deep technical expertise.</p>

<h4>5. ISACA CISA</h4>
<p><strong>What it is:</strong> Focuses on IT auditing, control, and assurance. Ideal for professionals in governance, compliance, or risk.</p>
<p><strong>Who it’s for:</strong> IT auditors, compliance officers, risk managers.</p>
<p><strong>Why it’s valuable:</strong> Recognized worldwide, especially in finance, healthcare, and government.</p>

<h4>6. GIAC GCIH</h4>
<p><strong>What it is:</strong> Focuses on detecting, responding to, and handling cyber incidents.</p>
<p><strong>Who it’s for:</strong> Security professionals in incident response or SOC environments.</p>
<p><strong>Why it’s valuable:</strong> Proves you can handle real cyberattacks and coordinate responses effectively.</p>

<h4>Bottom line: Which certification is right for you?</h4>
<ul>
<li>Beginners: <strong>CompTIA Security+</strong></li>
<li>IT professionals entering security: <strong>GSEC</strong></li>
<li>Leaders: <strong>CISSP</strong></li>
<li>Auditors: <strong>CISA</strong></li>
<li>Incident responders: <strong>GCIH</strong></li>
<li>Pen testers: <strong>OSCP</strong></li>
</ul>

<p>Remember: certifications aren’t just badges — they represent your skills, dedication, and growth in cybersecurity.</p>
""";
}

else if ("205".equals(id)) {
    title = "How To Write a Cyber Resume and LinkedIn That Gets Results";
    date = "Feb 3, 2025";
    readTime = "4 Min Read";
    image = "images/seca6.jpg";
    content = """
<h3>How To Write a Cyber Resume and LinkedIn That Gets Results</h3>
<p><strong>Careers and Education</strong></p>

<p>Looking for a cybersecurity job? Your resume and LinkedIn profile are your first impression. Here’s how to make them stand out.</p>

<h4>Tips for a great cybersecurity resume</h4>
<ol>
<li><strong>Keep it simple and clear:</strong> Use short sections, bullet points, and a clean layout. Avoid long paragraphs.</li>
<li><strong>Focus on relevant skills:</strong> List recent experience, projects, and certifications. Include even small internships.</li>
<li><strong>Tailor it to the job:</strong> Use keywords from the job posting and emphasize tools like SIEM, Python, or ethical hacking.</li>
<li><strong>Use numbers:</strong> Write results like “Reduced phishing attacks by 30%” or “Detected 100+ threats per week.”</li>
<li><strong>Proofread:</strong> No spelling mistakes — recruiters notice.</li>
</ol>

<h4>How to optimize your LinkedIn</h4>
<ol>
<li><strong>Use keywords:</strong> Add cybersecurity terms like “SOC Analyst,” “Penetration Testing,” or “Incident Response.”</li>
<li><strong>Strong headline and summary:</strong> Example – “Cybersecurity Analyst | SIEM | Threat Intelligence.”</li>
<li><strong>Engage with the community:</strong> Like, comment, and share security posts to grow visibility.</li>
<li><strong>Build a network:</strong> Connect with professionals politely. Send personalized messages.</li>
</ol>

<p>Remember: A well-structured resume and LinkedIn profile open doors. Let your skills shine, and let your achievements speak for you!</p>
""";
}

else if ("206".equals(id)) {
    title = "Cyber Groups with Local Chapters You Can Join Today!";
    date = "Jan 28, 2025";
    readTime = "6 Min Read";
    image = "images/seca2.jpg";
    content = """
<h3>Cyber Groups with Local Chapters You Can Join Today!</h3>
<p><strong>Careers and Education</strong></p>
<p>Cybersecurity is a community. Here are 10 great groups to connect, learn, and grow your career.</p>

<h4>1. ISC²</h4>
<p>Known for certifications like CISSP, ISC² chapters offer networking and education opportunities globally.</p>

<h4>2. Convene</h4>
<p>National Cybersecurity Alliance’s own in-person event held twice a year—connecting people and ideas across the country.</p>

<h4>3. ISACA</h4>
<p>Perfect for those in IT governance, risk management, and auditing. Offers workshops and certifications.</p>

<h4>4. OWASP</h4>
<p>Focuses on web application security. Offers free tools, workshops, and open-source projects for learners.</p>

<h4>5. ISSA</h4>
<p>Affordable membership for cybersecurity professionals with great educational events and research access.</p>

<h4>6. WiCyS</h4>
<p>Women in CyberSecurity – a supportive network offering mentorship and professional growth for women in cyber.</p>

<h4>7. CSA</h4>
<p>Cloud Security Alliance – dedicated to cloud computing safety. Perfect for cloud security learners and experts.</p>

<h4>8. InfraGard</h4>
<p>A partnership between the FBI and private sector to protect national infrastructure. Requires U.S. citizenship.</p>

<h4>9. FIRST</h4>
<p>Connects global incident response teams to share strategies and improve collaboration.</p>

<h4>10. SANS Institute</h4>
<p>Offers top-tier cybersecurity training, forums, and community discussions for professionals at all levels.</p>

<h4>Why join a cybersecurity group?</h4>
<ul>
<li>Networking opportunities</li>
<li>Education and training</li>
<li>Career growth</li>
<li>Community support</li>
</ul>

<p>Remember: Cyber is a team sport. Join a professional group today and stay connected in your security journey!</p>
""";
}
else if ("207".equals(id)) {
    title = "Online Safety Tips For Older Adults";
    date = "Sep 29, 2025";
    readTime = "3 Min Read";
    image = "images/firsta6.jpg";
    content = """
<h3>Online Safety Tips For Older Adults</h3>
<p><strong>Online Safety and Privacy</strong></p>
<p>Being online today is now a daily routine for most of us, no matter your age. But just as you make a habit of locking your front door or fastening your seat belt, you need to adopt a few behaviors to help keep you safe online.</p>

<h4>Spot the scams</h4>
<p>Scammers now use emails, texts, and phone calls to pressure you into paying them, often with gift cards or cryptocurrency. Treat any unexpected, urgent request with suspicion. If anyone demands an unusual payment, it’s a scam – hang up immediately!</p>

<h4>Verify independently</h4>
<p>Criminals spoof caller IDs and create fake websites. Always verify by contacting a trusted source directly using official numbers or websites.</p>

<h4>Think before you click</h4>
<p>Dangerous links in emails or ads can infect your device instantly. If you didn’t expect it, don’t click!</p>

<h4>Keep devices up to date</h4>
<p>Software updates patch security holes and protect against hackers. Turn on automatic updates.</p>

<h4>Use strong passwords</h4>
<p>Use long, unique passwords and a password manager to store them safely.</p>

<h4>Protect your privacy</h4>
<p>Oversharing on social media can give criminals the clues they need to steal your identity. Share with care.</p>

<h4>Stay safe online!</h4>
<p>Online safety isn’t about fear—it’s about awareness. By understanding how threats have changed, you can protect yourself and your loved ones.</p>
""";
}

else if ("208".equals(id)) {
    title = "What You Need to Know about Digital IDs and Mobile Driver’s Licenses";
    date = "Sep 15, 2025";
    readTime = "3 Min Read";
    image = "images/firsta5.jpg";
    content = """
<h3>What You Need to Know about Digital IDs and Mobile Driver’s Licenses</h3>
<p><strong>Online Safety and Privacy</strong></p>
<p>Many governments are rolling out digital IDs and mobile driver’s licenses (mDLs) that live on your smartphone, allowing easy identity verification with enhanced security.</p>

<h4>Benefits</h4>
<ul>
<li>Harder to forge and tamper detection</li>
<li>Selective disclosure of information</li>
<li>Remote management if phone is lost</li>
</ul>

<h4>Risks</h4>
<ul>
<li>Hacking and malware threats</li>
<li>Fake apps mimicking official ones</li>
<li>Privacy concerns from overcollection of data</li>
</ul>

<h4>Stay Safe</h4>
<ul>
<li>Use only official apps</li>
<li>Enable phone security and updates</li>
<li>Opt for selective data sharing</li>
<li>Be skeptical of ID screenshot requests</li>
</ul>

<p>Digital IDs bring convenience and security, but only if users stay alert and informed. Treat your digital ID as your most important credential!</p>
""";
}

else if ("209".equals(id)) {
    title = "How to Avoid Social Security Scams";
    date = "Sep 8, 2025";
    readTime = "4 Min Read";
    image = "images/firsta4.jpg";
    content = """
<h3>How to Avoid Social Security Scams</h3>
<p><strong>Online Safety and Privacy</strong></p>
<p>Criminals impersonate Social Security officials to steal your money or data. Learn to identify and avoid these scams:</p>

<h4>Common tactics</h4>
<ul>
<li>Unexpected calls claiming there is an issue with your account.</li>
<li>Threats of arrest or legal action.</li>
<li>Requests for gift cards, wire transfers, or cryptocurrency.</li>
</ul>

<h4>Protect yourself</h4>
<ul>
<li>Social Security officials will never demand payment via gift cards or cryptocurrency.</li>
<li>Never share personal information on unsolicited calls.</li>
<li>Verify by contacting the official Social Security office directly.</li>
<li>Report scams to the FTC immediately.</li>
</ul>

<p>Being cautious and informed helps you avoid financial loss and identity theft.</p>
""";
}

else if ("210".equals(id)) {
    title = "Tips to Keep Your Online Banking Secure";
    date = "Aug 25, 2025";
    readTime = "5 Min Read";
    image = "images/firsta3.jpg";
    content = """
<h3>Tips to Keep Your Online Banking Secure</h3>
<p><strong>Online Safety and Privacy</strong></p>
<p>Online banking is convenient but can be a target for cybercriminals. Protect your finances with these tips:</p>

<h4>Use strong authentication</h4>
<p>Enable two-factor authentication (2FA) whenever possible and use complex, unique passwords.</p>

<h4>Check for secure connections</h4>
<p>Always access banking sites with HTTPS and avoid using public Wi-Fi for transactions.</p>

<h4>Monitor accounts regularly</h4>
<p>Set up alerts and review statements for suspicious activity.</p>

<h4>Be cautious with emails and messages</h4>
<p>Phishing attempts often mimic banks. Verify the sender and never click suspicious links.</p>

<h4>Update software</h4>
<p>Keep your apps, devices, and antivirus software up to date.</p>

<p>Stay alert and follow these steps to safeguard your money online.</p>
""";
}

else if ("211".equals(id)) {
    title = "Protecting Your Devices from Malware and Viruses";
    date = "Jul 30, 2025";
    readTime = "4 Min Read";
    image = "images/firsta1.jpg";
    content = """
<h3>Protecting Your Devices from Malware and Viruses</h3>
<p><strong>Online Safety and Privacy</strong></p>
<p>Devices today are constantly at risk from malware and viruses. Follow these strategies to stay safe:</p>

<h4>Install security software</h4>
<p>Use trusted antivirus and anti-malware programs and keep them updated.</p>

<h4>Update regularly</h4>
<p>Apply operating system and software updates to patch security vulnerabilities.</p>

<h4>Avoid suspicious downloads</h4>
<p>Only download apps and files from trusted sources.</p>

<h4>Be careful with email attachments</h4>
<p>Do not open unexpected attachments or click links from unknown senders.</p>

<h4>Use strong passwords and 2FA</h4>
<p>Protect accounts that can install or access your devices.</p>

<p>Consistent security practices help prevent infections and protect your personal data.</p>
""";
}

else if ("212".equals(id)) {
    title = "Safe Practices for Social Media Use";
    date = "Jul 15, 2025";
    readTime = "5 Min Read";
    image = "images/firsta2.jpg";
    content = """
<h3>Safe Practices for Social Media Use</h3>
<p><strong>Online Safety and Privacy</strong></p>
<p>Social media is a great way to connect, but it can also expose you to privacy and security risks. Follow these best practices:</p>

<h4>Check privacy settings</h4>
<p>Adjust settings to control who can see your posts, friend lists, and personal info.</p>

<h4>Think before sharing</h4>
<p>Avoid posting sensitive information like home address, phone number, or financial details.</p>

<h4>Be skeptical of friend requests</h4>
<p>Verify unknown contacts before accepting them.</p>

<h4>Use strong, unique passwords</h4>
<p>Consider a password manager to keep track of different accounts.</p>

<h4>Enable two-factor authentication</h4>
<p>Add an extra layer of protection against unauthorized access.</p>

<h4>Monitor your accounts</h4>
<p>Look out for unusual activity and report suspicious messages immediately.</p>

<p>Safe social media habits protect your privacy, prevent scams, and help you enjoy online connections securely.</p>
""";
}


        request.setAttribute("title", title);
        request.setAttribute("date", date);
        request.setAttribute("readTime", readTime);
        request.setAttribute("image", image);
        request.setAttribute("content", content);

        // Forward to JSP
        request.getRequestDispatcher("resource_details.jsp").forward(request, response);
    }
}
