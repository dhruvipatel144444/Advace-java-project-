/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */

/* background.js — Soft Gradient Animation */
document.addEventListener("DOMContentLoaded", () => {
  const bg = document.createElement("div");
  bg.id = "gradient-bg";
  document.body.prepend(bg);

  const colors = [
    [240, 246, 255],
    [225, 236, 250],
    [245, 248, 252],
    [230, 242, 255]
  ];

  let step = 0;
  const colorIndices = [0, 1, 2, 3];
  const gradientSpeed = 0.002;

  function updateGradient() {
    const c0 = colors[colorIndices[0]];
    const c1 = colors[colorIndices[1]];
    const c2 = colors[colorIndices[2]];
    const c3 = colors[colorIndices[3]];

    const istep = 1 - step;
    const color1 = `rgb(${Math.round(istep * c0[0] + step * c1[0])},${Math.round(istep * c0[1] + step * c1[1])},${Math.round(istep * c0[2] + step * c1[2])})`;
    const color2 = `rgb(${Math.round(istep * c2[0] + step * c3[0])},${Math.round(istep * c2[1] + step * c3[1])},${Math.round(istep * c2[2] + step * c3[2])})`;

    bg.style.background = `linear-gradient(120deg, ${color1}, ${color2})`;

    step += gradientSpeed;
    if (step >= 1) {
      step %= 1;
      colorIndices[0] = colorIndices[1];
      colorIndices[2] = colorIndices[3];
      colorIndices[1] = (colorIndices[1] + Math.floor(1 + Math.random() * (colors.length - 1))) % colors.length;
      colorIndices[3] = (colorIndices[3] + Math.floor(1 + Math.random() * (colors.length - 1))) % colors.length;
    }

    requestAnimationFrame(updateGradient);
  }

  updateGradient();
});



