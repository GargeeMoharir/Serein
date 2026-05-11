import prisma from "../prisma/client.js";

export const getUsers = async (req:any, res: any) => {
    try {
        const users = await prisma.user.findMany();
        res.json(users);
    } 
    catch (error) {

        console.log(error);

        res.status(500).json({
        error: "Failed to fetch users",
        });
    }
};

export const createUsers = async (req:any, res: any) => {
    try {
        const {email, password} = req.body;

        const newUser = await prisma.user.create({
           data: {
            email,
            password,
           },
        });
        res.status(201).json(newUser);
    }
    catch(error) {
        console.log(error);

         res.status(500).json({
        error: "Failed to fetch users",
        });
    }
}