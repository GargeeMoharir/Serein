import express from "express";

import { getUsers, createUsers, loginUser } from "../controllers/userController.js";

import { authenticateToken } from "../middleware/authMiddleware.js";   

const router = express.Router();

router.get("/", authenticateToken, getUsers);

router.post("/", createUsers);

router.post("/login", loginUser);

export default router;
