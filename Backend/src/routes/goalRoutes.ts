import express from "express";

import { createGoal, getGoal } from "../controllers/goalController.js";

import { authenticateToken } from "../middleware/authMiddleware.js";

const router = express.Router();

router.post("/", authenticateToken, createGoal)

router.get("/", authenticateToken, getGoal)

export default router