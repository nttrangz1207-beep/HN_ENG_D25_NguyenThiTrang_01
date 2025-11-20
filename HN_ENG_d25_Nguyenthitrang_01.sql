
create database hehe;
use hehe;
create table flight(
	flight_id varchar (10) primary key,
	airline_name varchar(100),
	departure_airport varchar(100),
	arrival_airport varchar(100),
	departure_time date,
	arrival_time datetime,
	ticket_price int 
);
create table Passenger(
	passenger_id varchar(10) primary key,
	passenger_full_name varchar(150) not null,
	passenger_email varchar(255) unique,
	passenger_phone varchar(15) unique,
	passenger_bod datetime
);
create table Booking(
	booking_id int auto_increment primary key,
    passenger_id varchar(10),
	foreign key (passenger_id) references Passenger(passenger_id),
	flight_id int not null,
	booking_date date not null,
	booking_status ENUM('Confirmed', 'Cancelled', 'Pending') NOT NULL
);
create table payment(
	payment_id int auto_increment primary key,
    booking_id int,
	foreign key (booking_id) references Booking(booking_id),
	payment_method enum('Credit Card', 'Bank Transfer', 'Cash'),
	payment_amount int ,
	payment_date date,
	payment_status enum('Success', 'Failed', 'Pending')
);
alter table Passenger 
add column  passenger_gender enum('Nam', 'Nữ','Khác');
alter table  Booking
add column ticket_quantity int not null default 1;
alter table Payment
modify column  payment_amount DECIMAL(10.2) not null 
check (payment_amount>0); 
insert into Passenger 
values ('P0001' ,'Nguyen Anh Tuan' ,'tuan.nguyen@example.com', 0901234567, '1995-05-15', 'Nam');
insert into Passenger 
values
('P0002', 'Tran Thi Mai', 'mai.tran@example.com', 0912345678, '1996-06-16' ,'Nu') ,
('P0003', 'Le Minh Tuan', 'tuan.le@example.com', 0923456789, '1997-07-17', 'Nam') ,
('P0004', 'Pham Hong Son', 'son.pham@example.com', 0934567890, '1998-08-18', 'Nam') ,
('P0005', 'Nguyen Thi Lan', 'lan.nguyen@example.com', 0945678901, '1999-09-19', 'Nu') ,
('P0006', 'Vu Thi Bao','bao.vu@example.com', 0956789012, '2000-10-20', 'Nu' ),
('P0007', 'Doan Minh Hoang','hoang.doan@example.com', 0967890123, '2001-11-21', 'Nam') ,
('P0008', 'Nguyen Thi Thanh' ,'thanh.nguyen@example.com', 0978901234, '2002-12-22' ,'Nu' ),
('P0009', 'Trinh Bao Vy', 'vy.trinh@example.com', 0989012345, '2003-01-23', 'Nu'), 
('P0010', 'Bui Hoang Nam', 'nam.bui@example.com', 0990123456, '2004-02-24', 'Nam');
insert into Flight 
values ('F001', 'VietJet Air', 'Tan Son Nhat', 'Nha Trang', '2025-03-01 08:00:00', '2025-03-01 10:00:00', 150.5),
('F002', 'Vietnam Airlines', 'Noi Bai', 'Hanoi', '2025-03-01 09:00:00', '2025-03-01 11:30:00', 200.0),
('F003', 'Bamboo Airways', 'Da Nang', 'Phu Quoc', '2025-03-01 10:00:00', '2025-03-01 12:00:00', 120.8),
('F004', 'Vietravel Airlines', 'Can Tho', 'Ho Chi Minh', '2025-03-01 11:00:00', '2025-03-01 12:30:00', 180.0);
INSERT INTO Booking VALUES
(1, 'P0001', '001', '2025-02-20', 'Confirmed', 1),
(2, 'P0002', '002', '2025-02-21', 'Cancelled', 2),
(3, 'P0003', '003', '2025-02-22', 'Pending', 1),
(4, 'P0004', '004', '2025-02-23', 'Confirmed', 3),
(5, 'P0005', '001', '2025-02-24', 'Pending', 1),
(6, 'P0006', '002', '2025-02-25', 'Confirmed', 2),
(7, 'P0007', '003', '2025-02-26', 'Cancelled', 1),
(8, 'P0008', '004', '2025-02-27', 'Pending', 4),
(9, 'P0009', '001', '2025-02-28', 'Confirmed', 1),
(10, 'P0010', '002', '2025-02-28', 'Pending', 1),
(11, 'P0001', '003', '2025-03-01', 'Confirmed', 3),
(12, 'P0002', '004', '2025-03-02', 'Cancelled', 1),
(13, 'P0003', '001', '2025-03-03', 'Pending', 2),
(14, 'P0004', '002', '2025-03-04', 'Confirmed', 1),
(15, 'P0005', '003', '2025-03-05', 'Cancelled', 2),
(16, 'P0006', '004', '2025-03-06', 'Pending', 1),
(17, 'P0007', '001', '2025-03-07', 'Confirmed', 3),
(18, 'P0008', '002', '2025-03-08', 'Cancelled', 2),
(19, 'P0009', '003', '2025-03-09', 'Pending', 1),
(20, 'P0010', '004', '2025-03-10', 'Confirmed', 1);
set sql_safe_updates=0;
INSERT INTO Payment (payment_id, booking_id, payment_method, payment_amount, payment_date, payment_status) VALUES
(1, 1, 'Credit Card', 150.5, '2025-02-20', 'Success'),
(2, 2, 'Bank Transfer', 200.0, '2025-02-21', 'Failed'),
(3, 3, 'Cash', 120.8, '2025-02-22', 'Pending'),
(4, 4, 'Credit Card', 180.0, '2025-02-23', 'Success'),
(5, 5, 'Bank Transfer', 150.5, '2025-02-24', 'Pending'),
(6, 6, 'Cash', 200.0, '2025-02-25', 'Success'),
(7, 7, 'Credit Card', 120.8, '2025-02-26', 'Failed'),
(8, 8, 'Bank Transfer', 180.0, '2025-02-27', 'Pending'),
(9, 9, 'Cash', 150.5, '2025-02-28', 'Success'),
(10, 10, 'Credit Card', 200.0, '2025-03-01', 'Pending');
update payment
set payment_status=('Success')
where (payment_amount) > 0 and payment_method=('Credit Card ');
update payment
set payment_status=('Pending')
where (payment_amount) <100 and payment_method=('Bank Transfer');
update payment
set payment_status=('Success')
where payment_date<CURRENT_DATE;
DELETE FROM Payment
WHERE payment_status = 'Pending'
  AND payment_method = 'Cash';
  
SELECT passenger_id,passenger_full_name,passenger_email, passenger_bod, passenger_gender
FROM Passenger
ORDER BY passenger_full_name ASC
LIMIT 5;
SELECT flight_id, airline_name, departure_airport, arrival_airport, ticket_price
FROM Flight
ORDER BY ticket_price DESC;
SELECT p.passenger_id, p.passenger_full_name, b.flight_id AS booked_flight, b.booking_status
FROM Passenger p
JOIN Booking b ON p.passenger_id = b.passenger_id
WHERE b.booking_status = 'Cancelled';
SELECT b.booking_id, b.passenger_id, b.flight_id AS booked_flight, b.ticket_quantity
FROM Booking b
WHERE b.booking_status = 'Confirmed'
ORDER BY b.ticket_quantity DESC;