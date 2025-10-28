USE EventManagement;
GO

-- ========== Clients ==========
INSERT INTO Clients (CompanyName, Email, Phone)
VALUES 
('Dream Events Ltd.', 'contact@dreamevents.com', '01711000001'),
('Galaxy Planners', 'info@galaxyplanner.com', '01722000002'),
('Elite Weddings', 'hello@eliteweddings.com', '01733000003');

-- ========== Event Types ==========
INSERT INTO EventTypes (TypeName)
VALUES 
('Wedding'),
('Corporate Conference'),
('Birthday Party'),
('Music Concert');

-- ========== Venue ==========
INSERT INTO Venue ([Address], Capacity, ContactPerson, ContactPhone)
VALUES
('Banani, Dhaka', 500, 'Mr. Rahman', '01711123456'),
('Gulshan Hall, Dhaka', 300, 'Ms. Afsana', '01711222333'),
('Hotel Sarina, Dhaka', 200, 'Mr. Karim', '01711333444');

-- ========== Events ==========
INSERT INTO Events (EventName, ClientId, EventTypeId, VenueId, EventDate, StartTime, EndTime)
VALUES
('Elite Wedding 2025', 3, 1, 1, '2025-11-20', '18:00', '23:00'),
('Galaxy Annual Meet', 2, 2, 2, '2025-12-10', '10:00', '17:00'),
('Dream Music Fest', 1, 4, 3, '2025-12-25', '16:00', '23:59');

-- ========== Employees ==========
INSERT INTO Employees (EmployeeFName, EmployeeLName, PhoneNumber, Email, [Address], Designation)
VALUES
('Rafiq', 'Ahmed', '01744000001', 'rafiq@event.com', 'Mirpur, Dhaka', 'Event Manager'),
('Nadia', 'Khan', '01755000002', 'nadia@event.com', 'Uttara, Dhaka', 'Coordinator'),
('Hasan', 'Ali', '01766000003', 'hasan@event.com', 'Dhanmondi, Dhaka', 'Decorator');

-- ========== Salaries ==========
INSERT INTO Salaries (EmployeeId, Amount, PaymentDate, PaymentMethod)
VALUES
(1, 50000, '2025-10-01', 'Bank Transfer'),
(2, 40000, '2025-10-01', 'Cash'),
(3, 35000, '2025-10-01', 'Bank Transfer');

-- ========== Budget ==========
INSERT INTO Budget (EventId, ItemName, Category, EstimatedCost, ActualCost, PaymentDate, Notes)
VALUES
(1, 'Decoration', 'Setup', 50000, 52000, '2025-11-18', 'Stage + Lighting'),
(1, 'Catering', 'Food', 80000, 78000, '2025-11-19', 'Dinner + Drinks'),
(2, 'Projector', 'Equipment', 15000, 15000, '2025-12-05', 'Multimedia setup'),
(3, 'Sound System', 'Equipment', 25000, 26000, '2025-12-23', 'Concert level setup');

-- ========== Attendees ==========
INSERT INTO Attendees (EventId, FirstName, LastName, Email, Phone)
VALUES
(1, 'Aminul', 'Islam', 'aminul@example.com', '01777770001'),
(1, 'Sara', 'Rahman', 'sara@example.com', '01777770002'),
(2, 'Tanvir', 'Hossain', 'tanvir@example.com', '01777770003'),
(3, 'Farzana', 'Akter', 'farzana@example.com', '01777770004');
GO
