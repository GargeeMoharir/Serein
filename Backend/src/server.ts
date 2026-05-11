import userRoutes from "./routes/userRoutes.js";
import express from "express";
import cors from "cors";

const app = express();

app.use(cors());
app.use(express.json());

app.use("/users", userRoutes)

app.get("/", (req, res) => {
  res.send("Serein Backend Running");
});

const PORT = 3000;

app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});
