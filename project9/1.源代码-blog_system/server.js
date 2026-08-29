const express = require("express");
const bodyParser = require("body-parser");
const cors = require("cors");
require("dotenv").config();

const app = express();
const port = process.env.PORT || 3000;

app.use(cors());
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));

// static frontend
app.use(express.static("public"));

// routes
app.use("/api", require("./routes/auth"));
app.use("/api/articles", require("./routes/articles"));
app.use("/api", require("./routes/comments"));
app.use("/api", require("./routes/notifications"));
app.use("/api/admin", require("./routes/admin"));

// error handler
const errorHandler = require("./middleware/errorHandler");
app.use(errorHandler);

// 启动服务器
app.listen(port, () => {
  console.log(`Server running on http://localhost:${port}`);
});
