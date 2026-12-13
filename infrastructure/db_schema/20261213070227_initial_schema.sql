-- +goose Up
CREATE TYPE acc_type AS ENUM ('Checking', 'Savings', 'IRA', '401K', 'Brokerage');
CREATE TYPE asset_type AS ENUM ('Stock', 'Real Estate', 'Crypto');
CREATE TYPE liability_type AS ENUM ('Mortgage', 'Vehicle', 'Credit Card', 'Personal', 'Student Loans');
CREATE TYPE transaction_category AS ENUM ('Merchandise', 
    'Dining', 'Phone/Cable', 'Grocery', 'Internet', 'Gas/Automobile', 
    'Professional Services', 'Entertainment', 'Healtcare', 'Other Travel', 'Airfare');

CREATE TABLE BankAccounts (
    AccountID SERIAL PRIMARY KEY,
    PlaidID INTEGER NOT NULL,
    InstitutionName varchar(255) NOT NULL,
    AccountType acc_type NOT NULL,
    Balance INTEGER NOT NULL
);

CREATE TABLE Assets (
    AssetID SERIAL PRIMARY KEY,
    PlaidID INTEGER NOT NULL,
    AssetType asset_type NOT NULL,
    TotalValue INTEGER NOT NULL,
    PurchasePrice INTEGER NOT NULL,
    CurrentPrice INTEGER NOT NULL,
    StockTicker varchar(50)
);

CREATE TABLE Liabilities (
    LiabilityID SERIAL PRIMARY KEY,
    PlaidID INTEGER NOT NULL,
    LiabilityType liability_type NOT NULL,
    Value INTEGER NOT NULL,
    Lender varchar(50)
);

CREATE TABLE Transactions (
    TransactionID SERIAL PRIMARY KEY,
    PlaidID INTEGER NOT NULL,
    Category transaction_category NOT NULL,
    Value INTEGER NOT NULL,
    Vendor varchar(255),
    Date DATE
);

-- +goose Down
-- pgls-ignore-start lint/safety/banDropTable: down migration reverses the up
DROP TABLE IF EXISTS Transactions;
DROP TABLE IF EXISTS Liabilities;
DROP TABLE IF EXISTS Assets;
DROP TABLE IF EXISTS BankAccounts;
-- pgls-ignore-end lint/safety/banDropTable

DROP TYPE IF EXISTS transaction_category;
DROP TYPE IF EXISTS liability_type;
DROP TYPE IF EXISTS asset_type;
DROP TYPE IF EXISTS acc_type;
