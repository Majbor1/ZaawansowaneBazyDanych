CREATE TABLE [SalesLT].[ProductReturn] (
    [ReturnID]       INT            IDENTITY (1, 1) NOT NULL,
    [SalesOrderID]   INT            NOT NULL,
    [ProductID]      INT            NOT NULL,
    [ReturnQuantity] INT            NOT NULL,
    [ReturnReason]   NVARCHAR (255) NULL,
    [ReturnDate]     DATETIME       DEFAULT (getdate()) NOT NULL,
    [IsProcessed]    BIT            DEFAULT ((0)) NOT NULL,
    CONSTRAINT [PK_ProductReturn] PRIMARY KEY CLUSTERED ([ReturnID] ASC),
    CONSTRAINT [FK_Return_Order] FOREIGN KEY ([SalesOrderID]) REFERENCES [SalesLT].[SalesOrderHeader] ([SalesOrderID]),
    CONSTRAINT [FK_Return_Product] FOREIGN KEY ([ProductID]) REFERENCES [SalesLT].[Product] ([ProductID])
);


GO
CREATE NONCLUSTERED INDEX [IX_ProductReturn_OrderID_Covering]
    ON [SalesLT].[ProductReturn]([SalesOrderID] ASC)
    INCLUDE([ProductID], [ReturnQuantity], [IsProcessed]);


GO
CREATE NONCLUSTERED INDEX [IX_ProductReturn_Unprocessed_Filtered]
    ON [SalesLT].[ProductReturn]([ReturnDate] ASC) WHERE ([IsProcessed]=(0));

