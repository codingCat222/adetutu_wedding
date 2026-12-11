BEGIN TRY

BEGIN TRAN;

IF COL_LENGTH('[dbo].[Guest]', 'paymentProof') IS NULL
BEGIN
    ALTER TABLE [dbo].[Guest] ADD [paymentProof] NVARCHAR(MAX);
END;

IF COL_LENGTH('[dbo].[Guest]', 'paymentProofName') IS NULL
BEGIN
    ALTER TABLE [dbo].[Guest] ADD [paymentProofName] NVARCHAR(255);
END;

COMMIT TRAN;

END TRY
BEGIN CATCH

IF @@TRANCOUNT > 0
BEGIN
    ROLLBACK TRAN;
END;
THROW

END CATCH
