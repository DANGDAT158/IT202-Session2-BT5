CREATE TABLE WALLETS (
    WalletID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT NOT NULL UNIQUE,
    Balance DECIMAL(12,2) NOT NULL DEFAULT 0 CHECK (Balance >= 0),

    CONSTRAINT fk_wallet_customer
    FOREIGN KEY (CustomerID)
    REFERENCES CUSTOMERS(CustomerID)
);

CREATE TABLE TRANSACTIONS (
    TransactionID INT PRIMARY KEY AUTO_INCREMENT,
    WalletID INT NOT NULL,
    Type VARCHAR(20) NOT NULL,
    Amount DECIMAL(12,2) NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_transaction_wallet
    FOREIGN KEY (WalletID)
    REFERENCES WALLETS(WalletID),

    CONSTRAINT check_amount
    CHECK (Amount > 0),

    CONSTRAINT check_type
    CHECK (Type IN ('DEPOSIT', 'WITHDRAW', 'PAYMENT')),

    CONSTRAINT check_status
    CHECK (Status IN ('PENDING', 'SUCCESS', 'FAILED'))
);

-- 3 kịch bản
-- Nạp/rút số tiền âm hoặc = 0
--  Ví dụ: amount = -100 → làm sai lệch số dư
-- Một khách hàng có nhiều ví
--  Vi phạm quy tắc “mỗi khách 1 ví”
-- Giao dịch không có ví hợp lệ
--  wallet_id không tồn tại → dữ liệu rác