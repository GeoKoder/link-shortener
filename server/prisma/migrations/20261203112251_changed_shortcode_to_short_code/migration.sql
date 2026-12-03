/*
  Warnings:

  - You are about to drop the column `shortcode` on the `Link` table. All the data in the column will be lost.
  - A unique constraint covering the columns `[shortCode]` on the table `Link` will be added. If there are existing duplicate values, this will fail.
  - Added the required column `shortCode` to the `Link` table without a default value. This is not possible if the table is not empty.

*/
-- DropIndex
DROP INDEX "Link_shortcode_idx";

-- DropIndex
DROP INDEX "Link_shortcode_key";

-- AlterTable
ALTER TABLE "Link" DROP COLUMN "shortcode",
ADD COLUMN     "shortCode" TEXT NOT NULL;

-- CreateIndex
CREATE UNIQUE INDEX "Link_shortCode_key" ON "Link"("shortCode");

-- CreateIndex
CREATE INDEX "Link_shortCode_idx" ON "Link"("shortCode");
