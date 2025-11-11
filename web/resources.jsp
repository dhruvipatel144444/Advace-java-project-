<%-- 
    Document   : resources
    Created on : 07-Nov-2025, 3:18:04 am
    Author     : Aman
--%>

<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Admin | Resource Management</title>
  <link rel="stylesheet" href="css/admin.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>
 <aside class="sidebar">
  <h2 class="sidebar-title"><i class="fa-solid fa-shield-halved"></i> Admin Panel</h2>
  <ul class="sidebar-menu">
    <li><a href="admin.jsp" class="active"><i class="fa-solid fa-gauge"></i> Dashboard</a></li>
    <li><a href="users.jsp"><i class="fa-solid fa-users"></i> Users</a></li>
    <li><a href="resources.jsp"><i class="fa-solid fa-layer-group"></i> Resources Management</a></li>
    <li><a href="adminReviews.jsp"><i class="fa-solid fa-star"></i> Reviews</a></li>
    <li><a href="LogoutServlet" class="logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a></li>
  </ul>
</aside>
<main class="dashboard">
  <div class="admin-content">
    <h2>Resources Management</h2>
    <p class="subtext">Add new learning resources like videos and tutorials for users.</p>

    <div class="resource-container">
      <form id="resourceForm" class="resource-form" enctype="multipart/form-data">
        <label for="videoTitle">Video Title</label>
        <input type="text" id="videoTitle" placeholder="Enter video title" required>

        <label for="videoLink">Video Link (YouTube or MP4 URL)</label>
        <input type="url" id="videoLink" placeholder="Paste YouTube or video URL">

        <div class="divider">
          <span>OR</span>
        </div>

        <label for="videoFile">Upload Video from Device</label>
        <input type="file" id="videoFile" accept="video/*">

        <button type="button" id="addVideoBtn">Add Video</button>
      </form>

      <h3 class="video-list-heading">📺 Video Library (Static Preview)</h3>
      <div id="videoList" class="video-list">
        <p class="subtext">No videos added yet.</p>
      </div>
    </div>
  </div>
</main>
  <script>
    const addVideoBtn = document.getElementById("addVideoBtn");
    const videoList = document.getElementById("videoList");
    const titleInput = document.getElementById("videoTitle");
    const linkInput = document.getElementById("videoLink");
    const fileInput = document.getElementById("videoFile");

    addVideoBtn.addEventListener("click", () => {
      const title = titleInput.value.trim();
      const link = linkInput.value.trim();
      const file = fileInput.files[0];

      if (!title) {
        alert("Please enter a video title.");
        return;
      }

      let videoElement = "";
      if (link) {
        // YouTube link handling
        if (link.includes("youtube.com") || link.includes("youtu.be")) {
          const embedLink = link.replace("watch?v=", "embed/").replace("youtu.be/", "youtube.com/embed/");
          videoElement = `<iframe src="${embedLink}" frameborder="0" allowfullscreen></iframe>`;
        } else {
          // Direct video file URL
          videoElement = `<video controls><source src="${link}" type="video/mp4"></video>`;
        }
      } else if (file) {
        const fileURL = URL.createObjectURL(file);
        videoElement = `<video controls><source src="${fileURL}" type="${file.type}"></video>`;
      } else {
        alert("Please provide a video link or upload a file.");
        return;
      }

      const newVideo = document.createElement("div");
      newVideo.classList.add("video-card");
      newVideo.innerHTML = `
        <h4>${title}</h4>
        ${videoElement}
        <button class="delete-btn">Remove</button>
      `;

      const subtext = videoList.querySelector(".subtext");
      if (subtext) subtext.remove();

      videoList.appendChild(newVideo);
      titleInput.value = "";
      linkInput.value = "";
      fileInput.value = "";

      newVideo.querySelector(".delete-btn").addEventListener("click", () => {
        newVideo.remove();
        if (videoList.children.length === 0) {
          videoList.innerHTML = '<p class="subtext">No videos added yet.</p>';
        }
      });
    });
  </script>
</body>
</html>

