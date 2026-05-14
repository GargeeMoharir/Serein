import { error } from "node:console";
import prisma from "../prisma/client.js";
import bcrypt from "bcrypt";
import jwt from "jsonwebtoken";

export const getUsers = async (req:any, res: any) => {
    try {
        const users = await prisma.user.findMany({
            select: {
                id: true,
                email: true,
                username: true,
                createdAt: true
            },
        });
        res.json(users);
    } 
    
    catch (error) {

        console.log(error);

        res.status(500).json({
        error: "Failed to fetch users",
        });
    }
}

export const getCurrentUser = async(req:any, res: any) => {
    try {
        const userId = req.user.userId 

        const currentUser = await prisma.user.findUnique({
            where: {
                id: userId,
            },

            select: {
                id: true,
                email: true,
                username: true,
                createdAt: true,
            }
        });

        if(!currentUser) {
            res.status(404).json({
                error: "User not found"
            })
        }

        res.json(currentUser)
    }
    catch(error) {
        console.log(error)

        res.status(500).json({
            error: "Unable to fetch user"
        })
    }
}

export const createUsers = async (req:any, res: any) => {
    try {
        const {email, password} = req.body;

        const baseUsername = email.split("@")[0];

        const randomNumber = Math.floor(1000 + Math.random() * 9000);

        const userName = `${baseUsername}_${randomNumber}`;

        if(!email || !password) {
            return res.status(400).json({
                error: "Email and Password are required"
            });
        }

        const existingUser = await prisma.user.findUnique({
            where: {
                email,
            }
        });

        if(existingUser) {
            return res.status(409).json ({
                error: "User already exists"
            });
        }

        const hashedPassword = await bcrypt.hash(password, 10)

        const newUser = await prisma.user.create({
           data: {
            email,
            username: userName,
            password: hashedPassword,
           },
        });

        const {password: _, ...safeUser } = newUser;

        res.status(201).json(safeUser);
    }
    catch(error) {
        console.log(error);

         res.status(500).json({
        error: "Failed to create users",
        });
    }
}

export const loginUser = async (req: any, res: any) => {
    try {
        const {email, password} = req.body

        if(!email || !password ) {
            return res.status(400).json ({
                error: "Email and Password Required"
            })
        }

        const user = await prisma.user.findUnique ({
            where: {
                email,
            }
        });

        if(!user) {
            res.status(404).json ({
                error: "User not found"
            })
        }

        const isPasswordCorrect = await bcrypt.compare(
            password,
            user!.password,
        );

        if(!isPasswordCorrect) {
            res.status(401).json ({
                error: "Invalid login credentials"
            });
        }
        
        const token = jwt.sign(
            {
                userId: user!.id,
                email: user!.email
            },

            process.env.JWT_SECRET as string,

            {
                expiresIn: "7d",
            }
        );

        const {password: _, ...safeUser} = user!;

        res.status(200).json ({
            message: "Login Successful",
            user: safeUser,
            token
        });
    }
    catch(error) {
         console.log(error);

         res.status(500).json({
            error: "Login Failed",
        });
    }
}