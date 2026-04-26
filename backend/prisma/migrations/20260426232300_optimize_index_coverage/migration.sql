-- DropIndex
DROP INDEX "Application_positionId_idx";

-- DropIndex
DROP INDEX "Interview_applicationId_idx";

-- DropIndex
DROP INDEX "InterviewStep_interviewFlowId_idx";

-- CreateIndex
CREATE INDEX "Education_candidateId_idx" ON "Education"("candidateId");

-- CreateIndex
CREATE INDEX "Resume_candidateId_idx" ON "Resume"("candidateId");

-- CreateIndex
CREATE INDEX "WorkExperience_candidateId_idx" ON "WorkExperience"("candidateId");
