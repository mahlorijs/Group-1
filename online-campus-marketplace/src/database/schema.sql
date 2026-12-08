-- Online Campus Marketplace schema (refine into your final ERD)
CREATE DATABASE IF NOT EXISTS campus_marketplace;
USE campus_marketplace;

CREATE TABLE Category (
  CategoryID   INT AUTO_INCREMENT PRIMARY KEY,
  CategoryName VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE User (
  UserID       INT AUTO_INCREMENT PRIMARY KEY,
  Name         VARCHAR(100) NOT NULL,
  Email        VARCHAR(150) NOT NULL UNIQUE,
  PasswordHash VARCHAR(255) NOT NULL,
  Role         ENUM('student','admin') NOT NULL DEFAULT 'student',
  IsVerified   BOOLEAN NOT NULL DEFAULT FALSE,
  IsBlocked    BOOLEAN NOT NULL DEFAULT FALSE,
  Phone        VARCHAR(20),
  PhotoPath    VARCHAR(255),
  Residence    VARCHAR(100),
  ContactPref  VARCHAR(30),
  DateJoined   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Listing (
  ListingID   INT AUTO_INCREMENT PRIMARY KEY,
  SellerID    INT NOT NULL,
  Title       VARCHAR(120) NOT NULL,
  Description TEXT,
  CategoryID  INT NOT NULL,
  `Condition` ENUM('new','good','fair') NOT NULL,
  Price       DECIMAL(10,2) NOT NULL,
  Status      ENUM('Active','Sold','Expired') NOT NULL DEFAULT 'Active',
  ImagePath   VARCHAR(255),
  DatePosted  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (SellerID)   REFERENCES User(UserID) ON DELETE CASCADE,
  FOREIGN KEY (CategoryID) REFERENCES Category(CategoryID)
);

CREATE TABLE Review (
  ReviewID   INT AUTO_INCREMENT PRIMARY KEY,
  ReviewerID INT NOT NULL,
  SellerID   INT NOT NULL,
  Rating     TINYINT NOT NULL CHECK (Rating BETWEEN 1 AND 5),
  Comment    VARCHAR(500),
  Date       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (ReviewerID) REFERENCES User(UserID) ON DELETE CASCADE,
  FOREIGN KEY (SellerID)   REFERENCES User(UserID) ON DELETE CASCADE
);

CREATE TABLE Report (
  ReportID   INT AUTO_INCREMENT PRIMARY KEY,
  ReporterID INT NOT NULL,
  ListingID  INT NOT NULL,
  Reason     VARCHAR(500) NOT NULL,
  Status     ENUM('Open','Reviewed','Dismissed') NOT NULL DEFAULT 'Open',
  FOREIGN KEY (ReporterID) REFERENCES User(UserID) ON DELETE CASCADE,
  FOREIGN KEY (ListingID)  REFERENCES Listing(ListingID) ON DELETE CASCADE
);

-- Optional extension: Message(MessageID, SenderID, ReceiverID, ListingID, Body, DateSent)
