/* background.js — Subtle Floating Particles */
document.addEventListener("DOMContentLoaded", () => {
  const bg = document.createElement("canvas");
  bg.id = "bgCanvas";
  document.body.appendChild(bg);
  const ctx = bg.getContext("2d");

  function resize() {
    bg.width = window.innerWidth;
    bg.height = window.innerHeight;
  }
  resize();
  window.addEventListener("resize", resize);

  const dots = Array.from({ length: 40 }, () => ({
    x: Math.random() * bg.width,
    y: Math.random() * bg.height,
    r: Math.random() * 2 + 1,
    dx: (Math.random() - 0.5) * 0.2,
    dy: (Math.random() - 0.5) * 0.2,
  }));

  function draw() {
    ctx.clearRect(0, 0, bg.width, bg.height);

    ctx.fillStyle = "#f8fafc";
    ctx.fillRect(0, 0, bg.width, bg.height);

    ctx.fillStyle = "rgba(0, 102, 204, 0.2)";
    dots.forEach(dot => {
      ctx.beginPath();
      ctx.arc(dot.x, dot.y, dot.r, 0, Math.PI * 2);
      ctx.fill();

      dot.x += dot.dx;
      dot.y += dot.dy;

      if (dot.x < 0 || dot.x > bg.width) dot.dx *= -1;
      if (dot.y < 0 || dot.y > bg.height) dot.dy *= -1;
    });

    requestAnimationFrame(draw);
  }

  draw();
});
