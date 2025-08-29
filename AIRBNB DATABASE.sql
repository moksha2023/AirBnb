-- Create Database
DROP DATABASE IF EXISTS airbnb_platform;
CREATE DATABASE airbnb_platform;
USE airbnb_platform;

-- 1. Users Table
CREATE TABLE Users (
    UserID INT PRIMARY KEY AUTO_INCREMENT,
    AccountType VARCHAR(20) NOT NULL,
    Email VARCHAR(255) UNIQUE NOT NULL,
    Password VARCHAR(255) NOT NULL
);

-- 2. UserProfiles Table
CREATE TABLE UserProfiles (
    ProfileID INT PRIMARY KEY AUTO_INCREMENT,
    UserID INT NOT NULL,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE
);

-- 3. Addresses Table
CREATE TABLE Addresses (
    AddressID INT PRIMARY KEY AUTO_INCREMENT,
    UserID INT NOT NULL,
    City VARCHAR(100) NOT NULL,
    Country VARCHAR(100) NOT NULL,
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE
);

-- 4. SocialConnections Table
CREATE TABLE SocialConnections (
    ConnectionID INT PRIMARY KEY AUTO_INCREMENT,
    UserID INT NOT NULL,
    PlatformName VARCHAR(50) NOT NULL,
    PlatformUserID VARCHAR(255) NOT NULL,
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE
);

-- 5. Properties Table
CREATE TABLE Properties (
    PropertyID INT PRIMARY KEY AUTO_INCREMENT,
    HostID INT NOT NULL,
    Title VARCHAR(255) NOT NULL,
    PropertyType VARCHAR(50) NOT NULL,
    RoomType VARCHAR(50) NOT NULL,
    MaxGuests INT NOT NULL,
    Bedrooms INT NOT NULL,
    IsActive BOOLEAN NOT NULL,
    FOREIGN KEY (HostID) REFERENCES Users(UserID) ON DELETE CASCADE
);

-- 6. PropertyAddresses Table
CREATE TABLE PropertyAddresses (
    PropertyAddressID INT PRIMARY KEY AUTO_INCREMENT,
    PropertyID INT NOT NULL,
    City VARCHAR(100) NOT NULL,
    Country VARCHAR(100) NOT NULL,
    Zip VARCHAR(20),
    FOREIGN KEY (PropertyID) REFERENCES Properties(PropertyID) ON DELETE CASCADE
);

-- 7. Amenities Table
CREATE TABLE Amenities (
    AmenityID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Category VARCHAR(50) NOT NULL
);

-- 8. PropertyAmenities Table
CREATE TABLE PropertyAmenities (
    PropertyID INT NOT NULL,
    AmenityID INT NOT NULL,
    IsAvailable BOOLEAN NOT NULL,
    PRIMARY KEY (PropertyID, AmenityID),
    FOREIGN KEY (PropertyID) REFERENCES Properties(PropertyID) ON DELETE CASCADE,
    FOREIGN KEY (AmenityID) REFERENCES Amenities(AmenityID) ON DELETE CASCADE
);

-- 9. HouseRules Table
CREATE TABLE HouseRules (
    RuleID INT PRIMARY KEY AUTO_INCREMENT,
    PropertyID INT NOT NULL,
    Description VARCHAR(255) NOT NULL,
    IsAllowed BOOLEAN NOT NULL,
    FOREIGN KEY (PropertyID) REFERENCES Properties(PropertyID) ON DELETE CASCADE
);

-- 10. Photos Table
CREATE TABLE Photos (
    PhotoID INT PRIMARY KEY AUTO_INCREMENT,
    PropertyID INT NOT NULL,
    ImageData LONGBLOB NOT NULL,
    FOREIGN KEY (PropertyID) REFERENCES Properties(PropertyID) ON DELETE CASCADE
);

-- 11. Availability Table
CREATE TABLE Availability (
    AvailabilityID INT PRIMARY KEY AUTO_INCREMENT,
    PropertyID INT NOT NULL,
    Date DATE NOT NULL,
    IsAvailable BOOLEAN NOT NULL,
    FOREIGN KEY (PropertyID) REFERENCES Properties(PropertyID) ON DELETE CASCADE
);

-- 12. Pricing Table
CREATE TABLE Pricing (
    PricingID INT PRIMARY KEY AUTO_INCREMENT,
    PropertyID INT NOT NULL,
    BasePrice DECIMAL(10,2) NOT NULL,
    CleaningFee DECIMAL(10,2) NOT NULL,
    Currency VARCHAR(3) NOT NULL,
    FOREIGN KEY (PropertyID) REFERENCES Properties(PropertyID) ON DELETE CASCADE
);

-- 13. SeasonalPricing Table
CREATE TABLE SeasonalPricing (
    SeasonalPricingID INT PRIMARY KEY AUTO_INCREMENT,
    PropertyID INT NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    PriceMultiplier DECIMAL(3,2) NOT NULL,
    FOREIGN KEY (PropertyID) REFERENCES Properties(PropertyID) ON DELETE CASCADE
);

-- 14. Bookings Table
CREATE TABLE Bookings (
    BookingID INT PRIMARY KEY AUTO_INCREMENT,
    PropertyID INT NOT NULL,
    GuestID INT NOT NULL,
    CheckInDate DATE NOT NULL,
    CheckOutDate DATE NOT NULL,
    Adults INT NOT NULL,
    Status VARCHAR(20) NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (PropertyID) REFERENCES Properties(PropertyID) ON DELETE CASCADE,
    FOREIGN KEY (GuestID) REFERENCES Users(UserID) ON DELETE CASCADE
);

-- 15. Payments Table
CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY AUTO_INCREMENT,
    BookingID INT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    Status VARCHAR(20) NOT NULL,
    PaymentMethod VARCHAR(50) NOT NULL,
    FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID) ON DELETE CASCADE
);

-- 16. HostPayouts Table
CREATE TABLE HostPayouts (
    PayoutID INT PRIMARY KEY AUTO_INCREMENT,
    BookingID INT NOT NULL,
    HostID INT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    CommissionAmount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID) ON DELETE CASCADE,
    FOREIGN KEY (HostID) REFERENCES Users(UserID) ON DELETE CASCADE
);

-- 17. Reviews Table
CREATE TABLE Reviews (
    ReviewID INT PRIMARY KEY AUTO_INCREMENT,
    BookingID INT NOT NULL,
    ReviewerID INT NOT NULL,
    RevieweeID INT NOT NULL,
    Rating DECIMAL(2,1) NOT NULL,
    Comment TEXT NOT NULL,
    FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID) ON DELETE CASCADE,
    FOREIGN KEY (ReviewerID) REFERENCES Users(UserID) ON DELETE CASCADE,
    FOREIGN KEY (RevieweeID) REFERENCES Users(UserID) ON DELETE CASCADE
);

-- 18. RatingCategories Table
CREATE TABLE RatingCategories (
    CategoryID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(50) NOT NULL
);

-- 19. DetailedRatings Table
CREATE TABLE DetailedRatings (
    DetailedRatingID INT PRIMARY KEY AUTO_INCREMENT,
    ReviewID INT NOT NULL,
    CategoryID INT NOT NULL,
    Score DECIMAL(2,1) NOT NULL,
    FOREIGN KEY (ReviewID) REFERENCES Reviews(ReviewID) ON DELETE CASCADE,
    FOREIGN KEY (CategoryID) REFERENCES RatingCategories(CategoryID) ON DELETE CASCADE
);

-- 20. Messages Table
CREATE TABLE Messages (
    MessageID INT PRIMARY KEY AUTO_INCREMENT,
    SenderID INT NOT NULL,
    ReceiverID INT NOT NULL,
    BookingID INT,
    Content TEXT NOT NULL,
    IsRead BOOLEAN NOT NULL,
    FOREIGN KEY (SenderID) REFERENCES Users(UserID) ON DELETE CASCADE,
    FOREIGN KEY (ReceiverID) REFERENCES Users(UserID) ON DELETE CASCADE,
    FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID) ON DELETE SET NULL
);

-- Insert sample data

-- Users (20 core entries)
INSERT INTO Users (AccountType, Email, Password) VALUES
('Host', 'john.smith@email.com', 'hashed_password_1'),
('Host', 'maria.garcia@email.com', 'hashed_password_2'),
('Host', 'david.chen@email.com', 'hashed_password_3'),
('Host', 'sophie.martin@email.com', 'hashed_password_4'),
('Host', 'james.wilson@email.com', 'hashed_password_5'),
('Guest', 'emma.johnson@email.com', 'hashed_password_6'),
('Guest', 'michael.brown@email.com', 'hashed_password_7'),
('Guest', 'sarah.davis@email.com', 'hashed_password_8'),
('Guest', 'robert.miller@email.com', 'hashed_password_9'),
('Guest', 'lisa.anderson@email.com', 'hashed_password_10'),
('Guest', 'william.taylor@email.com', 'hashed_password_11'),
('Guest', 'jennifer.moore@email.com', 'hashed_password_12'),
('Guest', 'charles.thomas@email.com', 'hashed_password_13'),
('Guest', 'mary.jackson@email.com', 'hashed_password_14'),
('Guest', 'daniel.white@email.com', 'hashed_password_15'),
('Guest', 'patricia.harris@email.com', 'hashed_password_16'),
('Guest', 'christopher.lee@email.com', 'hashed_password_17'),
('Admin', 'admin.user@airbnb.com', 'hashed_password_18'),
('Support', 'support1@airbnb.com', 'hashed_password_19'),
('Support', 'support2@airbnb.com', 'hashed_password_20');

-- UserProfiles (20 entries)
INSERT INTO UserProfiles (UserID, FirstName, LastName) VALUES
(1, 'John', 'Smith'),
(2, 'Maria', 'Garcia'),
(3, 'David', 'Chen'),
(4, 'Sophie', 'Martin'),
(5, 'James', 'Wilson'),
(6, 'Emma', 'Johnson'),
(7, 'Michael', 'Brown'),
(8, 'Sarah', 'Davis'),
(9, 'Robert', 'Miller'),
(10, 'Lisa', 'Anderson'),
(11, 'William', 'Taylor'),
(12, 'Jennifer', 'Moore'),
(13, 'Charles', 'Thomas'),
(14, 'Mary', 'Jackson'),
(15, 'Daniel', 'White'),
(16, 'Patricia', 'Harris'),
(17, 'Christopher', 'Lee'),
(18, 'Admin', 'User'),
(19, 'Support', 'Agent One'),
(20, 'Support', 'Agent Two');

-- Addresses (20 entries)
INSERT INTO Addresses (UserID, City, Country) VALUES
(1, 'New York', 'USA'),
(2, 'Barcelona', 'Spain'),
(3, 'Tokyo', 'Japan'),
(4, 'Paris', 'France'),
(5, 'London', 'UK'),
(6, 'Los Angeles', 'USA'),
(7, 'Chicago', 'USA'),
(8, 'Toronto', 'Canada'),
(9, 'Sydney', 'Australia'),
(10, 'Berlin', 'Germany'),
(11, 'Miami', 'USA'),
(12, 'Seattle', 'USA'),
(13, 'Boston', 'USA'),
(14, 'Vancouver', 'Canada'),
(15, 'Amsterdam', 'Netherlands'),
(16, 'Rome', 'Italy'),
(17, 'Singapore', 'Singapore'),
(18, 'San Francisco', 'USA'),
(19, 'San Francisco', 'USA'),
(20, 'San Francisco', 'USA');

-- SocialConnections (10 entries)
INSERT INTO SocialConnections (UserID, PlatformName, PlatformUserID) VALUES
(1, 'Facebook', 'fb_john_123'),
(2, 'Google', 'google_maria_456'),
(3, 'Facebook', 'fb_david_789'),
(6, 'Google', 'google_emma_111'),
(7, 'Facebook', 'fb_michael_222'),
(8, 'Google', 'google_sarah_333'),
(10, 'Facebook', 'fb_lisa_444'),
(12, 'Google', 'google_jennifer_555'),
(15, 'Facebook', 'fb_daniel_666'),
(16, 'Google', 'google_patricia_777');

-- Properties (20 entries)
INSERT INTO Properties (HostID, Title, PropertyType, RoomType, MaxGuests, Bedrooms, IsActive) VALUES
(1, 'Cozy Manhattan Studio', 'Apartment', 'Entire place', 2, 0, TRUE),
(1, 'Luxury 2BR in Times Square', 'Apartment', 'Entire place', 4, 2, TRUE),
(2, 'Beach House in Barcelona', 'House', 'Entire place', 6, 3, TRUE),
(2, 'Gothic Quarter Apartment', 'Apartment', 'Entire place', 3, 1, TRUE),
(3, 'Modern Tokyo Loft', 'Apartment', 'Entire place', 2, 1, TRUE),
(3, 'Traditional Japanese House', 'House', 'Entire place', 4, 2, TRUE),
(4, 'Eiffel Tower View Studio', 'Apartment', 'Entire place', 2, 0, TRUE),
(4, 'Champs-Élysées Apartment', 'Apartment', 'Entire place', 4, 2, TRUE),
(5, 'London Bridge Flat', 'Apartment', 'Entire place', 3, 1, TRUE),
(5, 'Covent Garden Studio', 'Apartment', 'Entire place', 2, 0, TRUE),
(1, 'Brooklyn Brownstone', 'House', 'Private room', 2, 1, TRUE),
(2, 'Beachfront Villa', 'Villa', 'Entire place', 8, 4, TRUE),
(3, 'Shibuya Guest Room', 'Apartment', 'Private room', 2, 1, TRUE),
(4, 'Montmartre Artist Loft', 'Loft', 'Entire place', 3, 1, TRUE),
(5, 'Westminster Penthouse', 'Apartment', 'Entire place', 6, 3, TRUE),
(1, 'Central Park Adjacent', 'Apartment', 'Entire place', 4, 2, FALSE),
(2, 'Sagrada Familia View', 'Apartment', 'Private room', 2, 1, TRUE),
(3, 'Mount Fuji Retreat', 'House', 'Entire place', 6, 3, TRUE),
(4, 'Latin Quarter Studio', 'Studio', 'Entire place', 2, 0, TRUE),
(5, 'Thames Riverside Apt', 'Apartment', 'Entire place', 4, 2, TRUE);

-- PropertyAddresses (20 entries)
INSERT INTO PropertyAddresses (PropertyID, City, Country, Zip) VALUES
(1, 'New York', 'USA', '10001'),
(2, 'New York', 'USA', '10036'),
(3, 'Barcelona', 'Spain', '08001'),
(4, 'Barcelona', 'Spain', '08002'),
(5, 'Tokyo', 'Japan', '150-0001'),
(6, 'Tokyo', 'Japan', '111-0032'),
(7, 'Paris', 'France', '75007'),
(8, 'Paris', 'France', '75008'),
(9, 'London', 'UK', 'SE1 2AA'),
(10, 'London', 'UK', 'WC2E 9DD'),
(11, 'New York', 'USA', '11201'),
(12, 'Barcelona', 'Spain', '08005'),
(13, 'Tokyo', 'Japan', '150-0002'),
(14, 'Paris', 'France', '75018'),
(15, 'London', 'UK', 'SW1A 1AA'),
(16, 'New York', 'USA', '10023'),
(17, 'Barcelona', 'Spain', '08012'),
(18, 'Tokyo', 'Japan', '418-0011'),
(19, 'Paris', 'France', '75005'),
(20, 'London', 'UK', 'SE1 7PB');

-- Amenities (15 entries)
INSERT INTO Amenities (Name, Category) VALUES
('WiFi', 'Basic'),
('Kitchen', 'Basic'),
('Air Conditioning', 'Basic'),
('Heating', 'Basic'),
('TV', 'Entertainment'),
('Washer', 'Basic'),
('Dryer', 'Basic'),
('Free Parking', 'Facilities'),
('Pool', 'Facilities'),
('Gym', 'Facilities'),
('Smoke Detector', 'Safety'),
('First Aid Kit', 'Safety'),
('Fire Extinguisher', 'Safety'),
('Workspace', 'Features'),
('Pet Friendly', 'House Rules');

-- PropertyAmenities 
INSERT INTO PropertyAmenities (PropertyID, AmenityID, IsAvailable) VALUES
(1, 1, TRUE), (1, 2, TRUE), (1, 3, TRUE), (1, 11, TRUE),
(2, 1, TRUE), (2, 2, TRUE), (2, 3, TRUE), (2, 4, TRUE), (2, 5, TRUE),
(3, 1, TRUE), (3, 2, TRUE), (3, 9, TRUE), (3, 15, TRUE),
(4, 1, TRUE), (4, 2, TRUE), (4, 3, TRUE), (4, 14, TRUE),
(5, 1, TRUE), (5, 3, TRUE), (5, 5, TRUE), (5, 14, TRUE);

-- HouseRules 
INSERT INTO HouseRules (PropertyID, Description, IsAllowed) VALUES
(1, 'Smoking', FALSE),
(1, 'Pets', FALSE),
(1, 'Parties', FALSE),
(2, 'Smoking', FALSE),
(2, 'Pets', TRUE),
(3, 'Children', TRUE),
(3, 'Smoking', FALSE),
(4, 'Late check-in', TRUE),
(5, 'Visitors', TRUE);

-- RatingCategories
INSERT INTO RatingCategories (Name) VALUES
('Cleanliness'),
('Communication'),
('Check-in'),
('Accuracy'),
('Location'),
('Value');

-- Availability (sample entries for next 30 days)
INSERT INTO Availability (PropertyID, Date, IsAvailable) VALUES
(1, '2025-08-01', TRUE),
(1, '2025-08-02', TRUE),
(1, '2025-08-03', FALSE),
(1, '2025-08-04', TRUE),
(1, '2025-08-05', TRUE),
(2, '2025-08-01', TRUE),
(2, '2025-08-02', FALSE),
(2, '2025-08-03', FALSE),
(3, '2025-08-01', TRUE),
(3, '2025-08-02', TRUE);

-- Pricing (20 entries) 
INSERT INTO Pricing (PropertyID, BasePrice, CleaningFee, Currency) VALUES
(1, 150.00, 50.00, 'USD'),
(2, 250.00, 75.00, 'USD'),
(3, 200.00, 60.00, 'EUR'),
(4, 180.00, 50.00, 'EUR'),
(5, 30000.00, 8000.00, 'JPY'),
(6, 35000.00, 10000.00, 'JPY'),
(7, 220.00, 60.00, 'EUR'),
(8, 280.00, 80.00, 'EUR'),
(9, 190.00, 55.00, 'GBP'),
(10, 160.00, 45.00, 'GBP'),
(11, 120.00, 40.00, 'USD'),
(12, 400.00, 120.00, 'EUR'),
(13, 10000.00, 3000.00, 'JPY'),
(14, 240.00, 70.00, 'EUR'),
(15, 450.00, 150.00, 'GBP'),
(16, 300.00, 90.00, 'USD'),
(17, 90.00, 25.00, 'EUR'),
(18, 50000.00, 15000.00, 'JPY'),
(19, 130.00, 40.00, 'EUR'),
(20, 270.00, 80.00, 'GBP');

-- SeasonalPricing (sample entries) 
INSERT INTO SeasonalPricing (PropertyID, StartDate, EndDate, PriceMultiplier) VALUES
(1, '2025-12-20', '2026-01-05', 1.5),
(2, '2025-12-20', '2026-01-05', 1.5),
(3, '2025-07-01', '2025-08-31', 1.3),
(4, '2025-07-01', '2025-08-31', 1.3),
(5, '2026-03-20', '2026-04-10', 1.4);

-- Bookings (20 entries) 
INSERT INTO Bookings (PropertyID, GuestID, CheckInDate, CheckOutDate, Adults, Status, TotalAmount) VALUES
(1, 6, '2025-07-01', '2025-07-03', 2, 'Completed', 350.00),
(2, 7, '2025-07-05', '2025-07-08', 3, 'Completed', 825.00),
(3, 8, '2025-07-10', '2025-07-15', 2, 'Completed', 1060.00),
(4, 9, '2025-07-12', '2025-07-14', 2, 'Completed', 410.00),
(5, 10, '2025-07-15', '2025-07-18', 1, 'Completed', 98000.00),
(1, 11, '2025-08-03', '2025-08-05', 2, 'Confirmed', 350.00),
(2, 12, '2025-08-10', '2025-08-15', 4, 'Confirmed', 1325.00),
(3, 13, '2025-08-20', '2025-08-25', 3, 'Confirmed', 1060.00),
(6, 14, '2025-07-20', '2025-07-22', 2, 'Completed', 70000.00),
(7, 15, '2025-07-22', '2025-07-25', 2, 'Completed', 720.00),
(8, 16, '2025-07-25', '2025-07-28', 3, 'Completed', 920.00),
(9, 17, '2025-07-28', '2025-07-30', 2, 'Completed', 435.00),
(10, 6, '2025-08-01', '2025-08-03', 1, 'Pending', 365.00),
(11, 7, '2025-08-05', '2025-08-07', 2, 'Confirmed', 280.00),
(12, 8, '2025-08-15', '2025-08-20', 6, 'Confirmed', 2120.00),
(4, 9, '2025-08-08', '2025-08-10', 2, 'Cancelled', 410.00),
(5, 10, '2025-08-12', '2025-08-14', 2, 'Pending', 68000.00),
(1, 11, '2025-07-18', '2025-07-20', 2, 'Completed', 350.00),
(2, 12, '2025-07-22', '2025-07-24', 3, 'Completed', 575.00),
(3, 13, '2025-07-25', '2025-07-27', 2, 'Completed', 460.00);

-- Payments (20 entries) 
INSERT INTO Payments (BookingID, Amount, Status, PaymentMethod) VALUES
(1, 350.00, 'Completed', 'Credit Card'),
(2, 825.00, 'Completed', 'Credit Card'),
(3, 1060.00, 'Completed', 'PayPal'),
(4, 410.00, 'Completed', 'Credit Card'),
(5, 98000.00, 'Completed', 'Credit Card'),
(6, 350.00, 'Completed', 'Credit Card'),
(7, 1325.00, 'Pending', 'PayPal'),
(8, 1060.00, 'Pending', 'Credit Card'),
(9, 70000.00, 'Completed', 'Credit Card'),
(10, 720.00, 'Completed', 'PayPal'),
(11, 920.00, 'Completed', 'Credit Card'),
(12, 435.00, 'Completed', 'Credit Card'),
(13, 365.00, 'Pending', 'PayPal'),
(14, 280.00, 'Pending', 'Credit Card'),
(15, 2120.00, 'Pending', 'Credit Card'),
(16, 410.00, 'Refunded', 'Credit Card'),
(17, 68000.00, 'Pending', 'PayPal'),
(18, 350.00, 'Completed', 'Credit Card'),
(19, 575.00, 'Completed', 'Credit Card'),
(20, 460.00, 'Completed', 'PayPal');

-- HostPayouts (15 entries for completed bookings) 
INSERT INTO HostPayouts (BookingID, HostID, Amount, CommissionAmount) VALUES
(1, 1, 315.00, 35.00),
(2, 1, 742.50, 82.50),
(3, 2, 954.00, 106.00),
(4, 2, 369.00, 41.00),
(5, 3, 88200.00, 9800.00),
(9, 3, 63000.00, 7000.00),
(10, 4, 648.00, 72.00),
(11, 4, 828.00, 92.00),
(12, 5, 391.50, 43.50),
(18, 1, 315.00, 35.00),
(19, 1, 517.50, 57.50),
(20, 2, 414.00, 46.00);

-- Reviews (20 entries)
INSERT INTO Reviews (BookingID, ReviewerID, RevieweeID, Rating, Comment) VALUES
(1, 6, 1, 4.5, 'Great location and clean apartment. Would stay again!'),
(1, 1, 6, 4.8, 'Wonderful guest, very respectful and clean.'),
(2, 7, 1, 4.7, 'Amazing views and spacious apartment. Highly recommend!'),
(2, 1, 7, 4.6, 'Great communication and left the place spotless.'),
(3, 8, 2, 4.9, 'Beautiful beach house, exactly as described!'),
(3, 2, 8, 5.0, 'Perfect guests, treated our home with care.'),
(4, 9, 2, 4.4, 'Nice apartment in the heart of Gothic Quarter.'),
(4, 2, 9, 4.5, 'Easy check-in and check-out, good guest.'),
(5, 10, 3, 4.8, 'Modern and clean, great host communication.'),
(5, 3, 10, 4.7, 'Respectful guest, would welcome back anytime.'),
(9, 14, 3, 4.6, 'Traditional house was a unique experience!'),
(9, 3, 14, 4.8, 'Friendly guest who followed all house rules.'),
(10, 15, 4, 5.0, 'Incredible view of Eiffel Tower as advertised!'),
(10, 4, 15, 4.9, 'Excellent guest, very considerate.'),
(11, 16, 4, 4.7, 'Stylish apartment, great location.'),
(11, 4, 16, 4.6, 'Clean and tidy guest.'),
(12, 17, 5, 4.5, 'Convenient location near London Bridge.'),
(12, 5, 17, 4.7, 'Good communication throughout stay.'),
(18, 11, 1, 4.3, 'Nice studio but a bit small for two people.'),
(18, 1, 11, 4.5, 'Pleasant guest, no issues.');

-- DetailedRatings (sample entries for first 5 reviews)
INSERT INTO DetailedRatings (ReviewID, CategoryID, Score) VALUES
-- Review 1
(1, 1, 4.5), (1, 2, 4.8), (1, 3, 4.5), (1, 4, 4.3), (1, 5, 4.7), (1, 6, 4.2),
-- Review 2
(2, 1, 4.9), (2, 2, 4.7), (2, 3, 4.6), (2, 4, 4.8), (2, 5, 4.9), (2, 6, 4.7),
-- Review 3
(3, 1, 4.8), (3, 2, 4.9), (3, 3, 4.7), (3, 4, 4.6), (3, 5, 4.8), (3, 6, 4.5),
-- Review 4
(4, 1, 4.7), (4, 2, 4.5), (4, 3, 4.6), (4, 4, 4.7), (4, 5, 4.8), (4, 6, 4.6),
-- Review 5
(5, 1, 5.0), (5, 2, 5.0), (5, 3, 4.9), (5, 4, 5.0), (5, 5, 4.8), (5, 6, 4.9);

-- Messages (15 entries)
INSERT INTO Messages (SenderID, ReceiverID, BookingID, Content, IsRead) VALUES
(6, 1, 1, 'Hi, what time can I check in?', TRUE),
(1, 6, 1, 'Check-in is at 3 PM. See you then!', TRUE),
(7, 1, 2, 'Is early check-in possible?', TRUE),
(1, 7, 2, 'Yes, you can check in at 1 PM.', TRUE),
(8, 2, 3, 'Can we use the pool?', TRUE),
(2, 8, 3, 'Of course! Pool is available 8 AM to 10 PM.', TRUE),
(11, 1, 6, 'Is parking available?', TRUE),
(1, 11, 6, 'Street parking is available nearby.', FALSE),
(12, 1, 7, 'Do you provide towels?', TRUE),
(1, 12, 7, 'Yes, fresh towels are provided.', FALSE),
(13, 2, 8, 'What is the WiFi password?', FALSE),
(14, 3, NULL, 'Hi, I loved my stay last time. Do you have availability in January?', FALSE),
(3, 14, NULL, 'Thank you! Yes, I have availability in January. Which dates?', FALSE),
(15, 4, 10, 'Where can I find the key?', TRUE);

-- Photos (20 entries)
INSERT INTO Photos (PropertyID, ImageData) VALUES
(1, 0x89504E470D0A1A0A), -- Placeholder binary data
(2, 0x89504E470D0A1A0A),
(3, 0x89504E470D0A1A0A),
(4, 0x89504E470D0A1A0A),
(5, 0x89504E470D0A1A0A),
(6, 0x89504E470D0A1A0A),
(7, 0x89504E470D0A1A0A),
(8, 0x89504E470D0A1A0A),
(9, 0x89504E470D0A1A0A),
(10, 0x89504E470D0A1A0A),
(11, 0x89504E470D0A1A0A),
(12, 0x89504E470D0A1A0A),
(13, 0x89504E470D0A1A0A),
(14, 0x89504E470D0A1A0A),
(15, 0x89504E470D0A1A0A),
(16, 0x89504E470D0A1A0A),
(17, 0x89504E470D0A1A0A),
(18, 0x89504E470D0A1A0A),
(19, 0x89504E470D0A1A0A),
(20, 0x89504E470D0A1A0A);