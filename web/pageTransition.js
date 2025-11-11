/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */


document.addEventListener("DOMContentLoaded", () => {
  // Fade in when the page loads
  document.body.classList.add("fade-enter");
  setTimeout(() => {
    document.body.classList.add("fade-enter-active");
  }, 10);

  // Fade out on link click
  document.querySelectorAll("a[href]").forEach(link => {
    if (link.hostname === window.location.hostname) {
      link.addEventListener("click", e => {
        e.preventDefault();
        const url = link.getAttribute("href");
        document.body.classList.add("fade-exit-active");
        setTimeout(() => (window.location = url), 400);
      });
    }
  });
});
