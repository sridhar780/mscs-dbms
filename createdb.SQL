CONNECT / AS SYSTEM;
drop table payment;
drop table reservation;
drop table passenger;
drop table train;

CREATE TABLE Train (
    TrainID INT PRIMARY KEY,
    TrainName VARCHAR(50) NOT NULL,
    Source VARCHAR(50) NOT NULL,
    Destination VARCHAR(50) NOT NULL,
    DepartureTime DATE NOT NULL,
    ArrivalTime DATE NOT NULL);

CREATE TABLE Passenger (
    PassengerID INT PRIMARY KEY,
    PassengerName VARCHAR(50) NOT NULL,
    Age INT CHECK (Age > 0),
    Gender CHAR(1) CHECK (Gender IN ('M', 'F')),
    Phone VARCHAR(15) UNIQUE);

CREATE TABLE Reservation (
    ReservationID INT PRIMARY KEY,
    PassengerID INT NOT NULL,
    TrainID INT NOT NULL,
    DateOfJourney DATE NOT NULL,
    Class VARCHAR(20) CHECK (Class IN ('Sleeper', 'AC')),
    SeatNumber VARCHAR(10) NOT NULL,
    FOREIGN KEY (PassengerID) REFERENCES Passenger(PassengerID),
    FOREIGN KEY (TrainID) REFERENCES Train(TrainID));

CREATE TABLE Payment (
    PaymentID INT PRIMARY KEY,
    ReservationID INT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    PaymentDate DATE NOT NULL,
    PaymentMode VARCHAR(20) CHECK (PaymentMode IN ('Credit Card', 'Debit Card', 'UPI', 'Net Banking', 'Wallet')),
    FOREIGN KEY (ReservationID) REFERENCES Reservation(ReservationID));

INSERT INTO Train (TrainID, TrainName, Source, Destination, DepartureTime, ArrivalTime) VALUES(201, 'Express 101', 'Hyderabad', 'Delhi', TO_DATE('2025-08-20 20:35', 'YYYY-MM-DD HH24:MI'), TO_DATE('2025-08-20 20:55', 'YYYY-MM-DD HH24:MI'));

INSERT INTO Train (TrainID, TrainName, Source, Destination, DepartureTime, ArrivalTime) VALUES(202, 'Superfast 222', 'Mumbai', 'Chennai', TO_DATE('2025-08-20 20:35', 'YYYY-MM-DD HH24:MI'), TO_DATE('2025-08-20 20:55', 'YYYY-MM-DD HH24:MI'));

INSERT INTO Train (TrainID, TrainName, Source, Destination, DepartureTime, ArrivalTime) VALUES(203, 'Rajdhani 303', 'Bangalore', 'Kolkata', TO_DATE('2025-08-20 20:35', 'YYYY-MM-DD HH24:MI'), TO_DATE('2025-08-20 20:55', 'YYYY-MM-DD HH24:MI'));
INSERT INTO Train (TrainID, TrainName, Source, Destination, DepartureTime, ArrivalTime) VALUES(204, 'Shatabdi 404', 'Pune', 'Jaipur', TO_DATE('2025-08-20 20:35', 'YYYY-MM-DD HH24:MI'), TO_DATE('2025-08-20 20:55', 'YYYY-MM-DD HH24:MI'));

INSERT INTO Train (TrainID, TrainName, Source, Destination, DepartureTime, ArrivalTime) VALUES(205, 'Duronto 505', 'Ahmedabad', 'Patna', TO_DATE('2025-08-20 20:35', 'YYYY-MM-DD HH24:MI'), TO_DATE('2025-08-20 20:55', 'YYYY-MM-DD HH24:MI'));

INSERT INTO Passenger (PassengerID, PassengerName, Age, Gender, Phone) VALUES(101, 'Anita Sharma', 28, 'F', '9876543210');
INSERT INTO Passenger (PassengerID, PassengerName, Age, Gender, Phone) VALUES(102, 'Ravi Kumar', 35, 'M', '9865321470');
INSERT INTO Passenger (PassengerID, PassengerName, Age, Gender, Phone) VALUES(103, 'Priya Mehra', 24, 'F', '9988776655');
INSERT INTO Passenger (PassengerID, PassengerName, Age, Gender, Phone) VALUES(104, 'Amit Singh', 42, 'M', '9871234567');
INSERT INTO Passenger (PassengerID, PassengerName, Age, Gender, Phone) VALUES(105, 'Sneha Reddy', 30, 'F', '9845612398');
INSERT INTO Passenger (PassengerID, PassengerName, Age, Gender, Phone) VALUES(106, 'Vikram Das', 27, 'M', '9954327890');
INSERT INTO Passenger (PassengerID, PassengerName, Age, Gender, Phone) VALUES(107, 'Kavita Iyer', 33, 'F', '9798654321');
INSERT INTO Passenger (PassengerID, PassengerName, Age, Gender, Phone) VALUES(108, 'Rahul Joshi', 29, 'M', '9890098877');
INSERT INTO Passenger (PassengerID, PassengerName, Age, Gender, Phone) VALUES(109, 'Pooja Desai', 31, 'F', '9723456789');
INSERT INTO Passenger (PassengerID, PassengerName, Age, Gender, Phone) VALUES(110, 'Nikhil Rao', 26, 'M', '9988991122');

INSERT INTO Reservation (ReservationID, PassengerID, TrainID, DateOfJourney, Class, SeatNumber) VALUES(301, 101, 201, TO_DATE('2025-08-20 20:55', 'YYYY-MM-DD HH24:MI'), 'Sleeper', 'S1-15');
INSERT INTO Reservation (ReservationID, PassengerID, TrainID, DateOfJourney, Class, SeatNumber) VALUES(302, 102, 202, TO_DATE('2025-08-20 20:55', 'YYYY-MM-DD HH24:MI'), 'AC', 'A1-05');
INSERT INTO Reservation (ReservationID, PassengerID, TrainID, DateOfJourney, Class, SeatNumber) VALUES(303, 103, 203, TO_DATE('2025-08-20 20:55', 'YYYY-MM-DD HH24:MI'), 'AC', 'A2-12');
INSERT INTO Reservation (ReservationID, PassengerID, TrainID, DateOfJourney, Class, SeatNumber) VALUES(304, 104, 204, TO_DATE('2025-08-20 20:55', 'YYYY-MM-DD HH24:MI'), 'Sleeper', 'S2-09');
INSERT INTO Reservation (ReservationID, PassengerID, TrainID, DateOfJourney, Class, SeatNumber) VALUES(305, 105, 205, TO_DATE('2025-08-20 20:55', 'YYYY-MM-DD HH24:MI'), 'Sleeper', 'S1-20');
INSERT INTO Reservation (ReservationID, PassengerID, TrainID, DateOfJourney, Class, SeatNumber) VALUES(306, 106, 201, TO_DATE('2025-08-20 20:55', 'YYYY-MM-DD HH24:MI'), 'AC', 'A1-01');
INSERT INTO Reservation (ReservationID, PassengerID, TrainID, DateOfJourney, Class, SeatNumber) VALUES(307, 107, 202, TO_DATE('2025-08-20 20:55', 'YYYY-MM-DD HH24:MI'), 'Sleeper', 'S3-11');
INSERT INTO Reservation (ReservationID, PassengerID, TrainID, DateOfJourney, Class, SeatNumber) VALUES(308, 108, 203, TO_DATE('2025-08-20 20:55', 'YYYY-MM-DD HH24:MI'), 'AC', 'A2-07');
INSERT INTO Reservation (ReservationID, PassengerID, TrainID, DateOfJourney, Class, SeatNumber) VALUES(309, 109, 204, TO_DATE('2025-08-20 20:55', 'YYYY-MM-DD HH24:MI'), 'Sleeper', 'S4-13');
INSERT INTO Reservation (ReservationID, PassengerID, TrainID, DateOfJourney, Class, SeatNumber) VALUES(310, 110, 205, TO_DATE('2025-08-20 20:55', 'YYYY-MM-DD HH24:MI'), 'AC', 'A3-03');

INSERT INTO Payment (PaymentID, ReservationID, Amount, PaymentDate, PaymentMode) VALUES(401, 301, 1250.00, TO_DATE('2025-08-10', 'YYYY-MM-DD'), 'Credit Card');
INSERT INTO Payment (PaymentID, ReservationID, Amount, PaymentDate, PaymentMode) VALUES(402, 302, 950.00, TO_DATE('2025-08-11', 'YYYY-MM-DD'), 'UPI');
INSERT INTO Payment (PaymentID, ReservationID, Amount, PaymentDate, PaymentMode) VALUES(403, 303, 1450.00, TO_DATE('2025-08-10', 'YYYY-MM-DD'), 'Net Banking');
INSERT INTO Payment (PaymentID, ReservationID, Amount, PaymentDate, PaymentMode) VALUES(404, 304, 1250.00, TO_DATE('2025-08-12', 'YYYY-MM-DD'), 'Debit Card');
INSERT INTO Payment (PaymentID, ReservationID, Amount, PaymentDate, PaymentMode) VALUES(405, 305, 950.00, TO_DATE('2025-08-13', 'YYYY-MM-DD'), 'UPI');
INSERT INTO Payment (PaymentID, ReservationID, Amount, PaymentDate, PaymentMode) VALUES(406, 306, 1450.00, TO_DATE('2025-08-14', 'YYYY-MM-DD'), 'Credit Card');
INSERT INTO Payment (PaymentID, ReservationID, Amount, PaymentDate, PaymentMode) VALUES(407, 307, 1250.00, TO_DATE('2025-08-15', 'YYYY-MM-DD'), 'Wallet');
INSERT INTO Payment (PaymentID, ReservationID, Amount, PaymentDate, PaymentMode) VALUES(408, 308, 950.00, TO_DATE('2025-08-20', 'YYYY-MM-DD'), 'Net Banking');
INSERT INTO Payment (PaymentID, ReservationID, Amount, PaymentDate, PaymentMode) VALUES(409, 309, 1450.00, TO_DATE('2025-08-16', 'YYYY-MM-DD'), 'UPI');
INSERT INTO Payment (PaymentID, ReservationID, Amount, PaymentDate, PaymentMode) VALUES(410, 310, 1250.00, TO_DATE('2025-08-17', 'YYYY-MM-DD'), 'Credit Card');
