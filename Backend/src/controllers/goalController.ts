import { error } from "node:console";
import prisma from "../prisma/client.js";

export const createGoal = async(req:any, res:any) => {
    try {
        const {title, eneryBalance, deadline } = req.body;

        if(!title) {
            res.status(400).json({
                error: "Title is required"
            });
        }

        const userId = req.user.userId;

        const newGoal = await prisma.goal.create({
            data: {
                title,
                eneryBalance,
                deadline,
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

export const updateGoal = async(req: any, res: any) => {
    try {
        const goalId = Number(req.params.id);

        const userId = req.user.userId;

        const {title, eneryBalance, deadline} = req.body;

        const existingGoal = await prisma.goal.findUnique({
            where: {
                id: goalId,
            }
        });

        if(!existingGoal) {
            return res.status(404).json ({
                error: "Goal not found"
            });
        }

        if(existingGoal!.userId != userId) {
            return res.status(403).json ({
                error: "Unauthorized access"
            });
        }

        const updateGoal = await prisma.goal.update({
            where: {
                id: goalId,
            },

            data: {
                title,
                eneryBalance,
                deadline
            },
        });

        res.status(200).json(updateGoal)
    }
    catch(error) {
        console.log(error);

        res.status(500).json({
            error: "Failed to update goal"
        })
    }
};

export const deleteGoal = async(req: any, res: any) => {
    try {
        const goalId = Number(req.params.id);

        const userId = req.user.userId;

        const existingGoal = await prisma.goal.findUnique({
            where: {
                id: goalId,
            },
        });

        if(!existingGoal) {
            return res.status(404).json({
                error: "No goal found"
            });
        }

        if(existingGoal.userId != userId) {
            return res.status(403).json({
                error: "Unauthorized access"
            });
        }

        await prisma.goal.delete({
            where: {
                id: goalId,
            }
        });

        res.status(200).json({
            message: "Goal deleted successfully"
        })
    }
    catch(error) {
        console.log(error)

        res.status(500).json({
            error: "Unable to delete goal"
        })
    }
}