/* Hand the login token from the system browser back to the MovieCine APK. */
(function () {
  var link = document.body && document.body.getAttribute("data-link");
  if (!link) return;
  setTimeout(function () {
    window.location.href = link;
  }, 150);
})();
