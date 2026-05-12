import jwt from "jsonwebtoken";

export const authenticateToken = (req: any, res: any, next: any) => {
    try {
        const authHeader = req.headers.authorization;

        if(!authHeader) {
            return res.status(401).json({
                error: "Access token required"
            })
        }

        const token = authHeader.split(" ")[1];

        const decoded = jwt.verify(
            token,
            process.env.JWT_SECRET as string
        );

        req.user = decoded;

        next();

    }
    catch(error) {

        res.status(403).json({
            error: "Invalid or Expired token"
        })
    }
};