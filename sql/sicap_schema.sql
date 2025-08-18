-- SICAP Database Schema (simplificado)
CREATE TABLE Prestadores (
    Id INT PRIMARY KEY,
    Nombre NVARCHAR(255),
    Nit NVARCHAR(20)
);
CREATE TABLE Cuentas (
    Id INT PRIMARY KEY,
    PrestadorId INT FOREIGN KEY REFERENCES Prestadores(Id),
    Fecha DATE,
    Valor DECIMAL(18,2),
    Estado NVARCHAR(50)
);