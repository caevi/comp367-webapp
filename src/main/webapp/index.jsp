<html>
<body>
<h2 id="msg"></h2>

<script>
  const name = "Carlo";
  const hour = new Date().getHours();
  const greeting = (hour < 12) ? "Good morning" : "Good afternoon";
  document.getElementById("msg").innerText =
    `${greeting}, ${name}, Welcome to COMP367`;
</script>

</body>
</html>