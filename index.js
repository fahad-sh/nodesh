const express = require("express");
const app = express();


const PORT = process.env.PORT || 3000;


app.get("/", (req, res) => {
  res.send("🚀 Welcome to NodeSh Project!");
});

app.get("/api/hello", (req, res) => {
  res.json({ message: "Hello from NodeSh API!" });
});

app.listen(PORT, "0.0.0.0", () => {
  console.log(`✅ Server running on http://localhost:${PORT}`);
});

