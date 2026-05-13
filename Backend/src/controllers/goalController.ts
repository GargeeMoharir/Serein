import prisma from "../prisma/client.js";

export const createGoal = async(req:any, res:any) => {
    try {
        const {title, description } = req.body;

        if(!title) {
            res.status(400).json({
                error: "Title is required"
            });
        }

        const userId = req.user.userId;

        const newGoal = await prisma.goal.create({
            data: {
                title,
                description,
                userId,
            },
        });

        res.status(201).json(newGoal);
    }
    catch(error) {
        console.log(error);

        res.status(500).json({
            error: "Unable to create goal"
        })
    }
}

export const getGoal = async(req:any, res: any) => {
    try {

        const userId = req.user.userId

        const goals = await prisma.goal.findMany({
            where: {
                userId,
            },

            orderBy: {
                createdAt: "desc"
            }
        });

        res.status(200).json(goals)
    }
    catch(error) {
        console.log(error)

        res.status(500).json({
            error: "Failed to fetch goals"
        })
    }
}