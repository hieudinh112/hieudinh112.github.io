---
layout: about
title: About
permalink: /
subtitle: Ph.D. student · Chemistry and Chemical Biology, Harvard University

# The name, subtitle and links are shown in the left column below (see the <aside> in the page body).
# The profile photo at the top of that <aside> is photo/Hieu_Dinh_profile.jpg.

selected_papers: false # set to true to list papers marked as "selected={true}" on this page
social: false # the links are in the left column instead

announcements:
  enabled: false # includes a list of news items
  scrollable: true # adds a vertical scroll bar if there are more than 3 news items
  limit: 5 # leave blank to include all the news in the `_news` folder

latest_posts:
  enabled: false
  scrollable: true # adds a vertical scroll bar if there are more than 3 new posts items
  limit: 3 # leave blank to include all the blog posts
---

<style>
  .post-header { display: none; }
  .about-layout { display: flex; gap: 3rem; align-items: flex-start; margin-top: 1.5rem; }
  .about-side { flex: 0 0 15rem; }
  .about-main { flex: 1; min-width: 0; }
  .about-main p { text-align: justify; hyphens: auto; }
  .about-photo { width: 12rem; height: 12rem; border-radius: 50%; border: 1px solid var(--global-divider-color); background: var(--global-bg-color); margin-bottom: 1.5rem; object-fit: cover; display: block; }
  .about-name { font-size: 1.6rem; font-weight: 400; margin: 0 0 0.5rem; }
  .about-subtitle { color: var(--global-text-color-light); margin-bottom: 1.25rem; }
  .about-links { list-style: none; padding: 0; margin: 0; }
  .about-links li { margin: 0.5rem 0; display: flex; align-items: center; gap: 0.75rem; }
  .about-links i { width: 1.1rem; text-align: center; color: var(--global-text-color); }
  .about-links a { color: var(--global-text-color); }
  .about-links a:hover { color: var(--global-theme-color); }
  @media (max-width: 767px) { .about-layout { flex-direction: column; gap: 1.5rem; } .about-side { flex: none; } }
  .about-email { position: relative; flex-wrap: wrap; }
  .about-email-popup { position: absolute; top: 1.8rem; left: 0; z-index: 10; display: flex; align-items: center; gap: 0.6rem; white-space: nowrap; padding: 0.5rem 0.75rem; border: 1px solid var(--global-divider-color); border-radius: 0.4rem; background: var(--global-bg-color); box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15); }
  .about-email-popup[hidden] { display: none; }
  .about-email-popup button { font-size: 0.8rem; padding: 0.1rem 0.5rem; border: 1px solid var(--global-divider-color); border-radius: 0.3rem; background: transparent; color: var(--global-text-color); cursor: pointer; }
</style>

<div class="about-layout">
<aside class="about-side">
  <!-- Profile photo: photo/Hieu_Dinh_profile.jpg is photo/Hieu_Dinh.png with the black side bars cropped off and resized for the web. -->
  <img class="about-photo" src="/photo/Hieu_Dinh_profile.jpg" alt="Hieu Q. Dinh">
  <h1 class="about-name">Hieu Q. Dinh</h1>
  <p class="about-subtitle">Ph.D. student · Chemistry and Chemical Biology, Harvard University</p>
  <ul class="about-links">
    <li><i class="fa-solid fa-building-columns"></i> Harvard University</li>
    <li class="about-email"><i class="fa-solid fa-envelope"></i> <a href="mailto:%68%69%65%75%64%69%6E%68@%67.%68%61%72%76%61%72%64.%65%64%75" id="about-email-toggle" aria-expanded="false" aria-controls="about-email-popup">Email</a>
      <div class="about-email-popup" id="about-email-popup" hidden>
        <a id="about-email-address" href="mailto:%68%69%65%75%64%69%6E%68@%67.%68%61%72%76%61%72%64.%65%64%75"></a>
        <button type="button" id="about-email-copy">Copy</button>
      </div>
    </li>
    <li><i class="ai ai-google-scholar"></i> <a href="https://scholar.google.com/citations?user=7Ek0Z5IAAAAJ" target="_blank" rel="noopener">Google Scholar</a></li>
    <li><i class="ai ai-orcid"></i> <a href="https://orcid.org/0000-0003-1216-1234" target="_blank" rel="noopener">ORCID</a></li>
    <li><i class="fa-brands fa-github"></i> <a href="https://github.com/hieudinh112" target="_blank" rel="noopener">GitHub</a></li>
    <li><i class="fa-brands fa-linkedin"></i> <a href="https://www.linkedin.com/in/hieu-d-05a7b7192/" target="_blank" rel="noopener">LinkedIn</a></li>
  </ul>
</aside>
<div class="about-main" markdown="1">

I'm a Ph.D. student in Chemistry and Chemical Biology at Harvard University, working with [Prof. Joonho Lee](https://joonholeegroup.com/) on periodic electronic structure methods.
My research focuses on numerical methods, software engineering, and scientific computing to enable chemical simulations that were previously inaccessiable.
Currently focusing on enabling fast and efficient hybrid Density Functional Theory (DFT) and Density Functional Perturbation Theory (DFPT) for condesned-phase simulation at the thermodynamic limit within the all-electron Gaussian basis framework. 

Before coming to Harvard University, I obtained my B.S. in Computer Science and Chemistry at the Massachusetts Institute of Technology (MIT). There, I worked with [Prof. Yogesh Surendranath](https://www.interphases.org/home/) on investigating the electrochemical behavior of bipolar membranes.

#### Research

**Periodic exact exchange.** Developing efficient algorithms for exact exchange in condensed-phase systems using Gaussian basis sets and tensor factorizations.

**Coulomb and integral algorithms.** Combining range separation, density fitting, Fourier transforms, and integral screening to accelerate all-electron periodic calculations.

**Correlated materials.** Collaborating on many-body methods and energy decomposition to connect electronic structure with the properties and interactions of solids.

</div>
</div>

<script>
  (function () {
    var toggle = document.getElementById("about-email-toggle");
    var popup = document.getElementById("about-email-popup");
    var address = document.getElementById("about-email-address");
    var copy = document.getElementById("about-email-copy");
    var email = decodeURIComponent(toggle.getAttribute("href").replace("mailto:", ""));
    address.textContent = email;
    function setOpen(open) {
      popup.hidden = !open;
      toggle.setAttribute("aria-expanded", open ? "true" : "false");
    }
    toggle.addEventListener("click", function (e) {
      e.preventDefault();
      setOpen(popup.hidden);
    });
    copy.addEventListener("click", function () {
      navigator.clipboard.writeText(email).then(function () {
        copy.textContent = "Copied";
        setTimeout(function () { copy.textContent = "Copy"; }, 1500);
      });
    });
    document.addEventListener("click", function (e) {
      if (!popup.hidden && !e.target.closest(".about-email")) setOpen(false);
    });
    document.addEventListener("keydown", function (e) {
      if (e.key === "Escape") setOpen(false);
    });
  })();
</script>
