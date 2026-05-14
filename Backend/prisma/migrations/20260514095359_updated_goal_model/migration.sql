/*
  Warnings:

  - You are about to drop the column `description` on the `Goal` table. All the data in the column will be lost.
  - Added the required column `deadline` to the `Goal` table without a default value. This is not possible if the table is not empty.
  - Added the required column `eneryBalance` to the `Goal` table without a default value. This is not possible if the table is not empty.

*/
-- AlterTable
ALTER TABLE "Goal" DROP COLUMN "description",
ADD COLUMN     "deadline" TIMESTAMP(3) NOT NULL,
ADD COLUMN     "eneryBalance" TEXT NOT NULL,
ADD COLUMN     "progress" INTEGER NOT NULL DEFAULT 0;
