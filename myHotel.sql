create database MyHotel;


create table rooms(
roomid int Identity(1,1) primary key,
roomNo varchar(4) not null unique,
roomType varchar(6) not null,
bed varchar(20) not null,
price bigint not null,
booked varchar(4) default 'NO');

create table customer(
cid int Identity(1,1) primary key not null,
cname varchar(50) not null,
mobile Varchar(11) not null,
nationality varchar(20) not null,
gender varchar(6) not null,
dob varchar(50) not null,
idproof varchar(16) not null,
addres varchar(50) not null,
checkin date not null,
checkout date,
chekout varchar(50) not null default 'NO',
roomid int not null,
payment_total decimal(8,2), 
foreign key (roomid) references rooms(roomid)
);

create table employee(
eid int identity(1,1)primary key,
ename varchar(50) not null,
mobile varchar(11) not null,
gender varchar(6)not null,
emailid varchar(60) not null,
salary decimal(8,2) not null,
username varchar(20) not null,
pass varchar(15) not null,
);

create view ViewRoom as select
rooms.roomid as 'Room_ID',
rooms.roomNo as'Room_number',
rooms.roomType as 'Room_Type',
rooms.bed as'Bed_Type',
rooms.price as'Price',
rooms.booked as 'Booking_Status' from rooms;

create view CustomerDetails as select
cid as 'ID',
cname as'Name',
mobile as 'Phone_Number',
nationality as 'Nationality',
gender as 'Gender',
dob as 'Birth_Date',
idproof as 'National_ID',
addres as 'Address',
checkin as 'Checkin_Date',
checkout as 'CheckOut_Date',
rooms.roomNo 'Room_NO',
rooms.roomType as 'Room_Type',
rooms.bed as 'Bed_Type',
rooms.price as 'Price', 
payment_total 
from customer inner join rooms on customer.roomid=rooms.roomid;

Create view CustomerInHotel as select
customer.cid as 'ID',
customer.cname as 'Name',
customer.mobile as 'Phone_Number',
customer.nationality as 'Nationality',
customer.gender as 'Gender' ,
customer.dob as 'BirthDate',
customer.idproof as 'National_ID',
customer.addres as 'Address',
customer.checkin as 'Checkin_Date',
rooms.roomNo as 'Room_NO',
rooms.roomType as 'Room_Type',
rooms.bed as 'Bed_Type',
rooms.price as 'Price' ,
payment_total
from customer inner join rooms on customer.roomid=rooms.roomid where checkout is null;

Create view CustomerCheckOut as select
customer.cid as 'ID',
customer.cname as 'Name',
customer.mobile as 'Phone_Number',
customer.nationality as 'Nationality',
customer.gender as 'Gender' ,
customer.dob as 'BirthDate',
customer.idproof as 'National_ID',
customer.addres as 'Address',
customer.checkin as 'Checkin_Date',
customer.checkout as 'CheckOut_Date',
rooms.roomNo as 'Room_NO',
rooms.roomType as 'Room_Type',
rooms.bed as 'Bed_Type',
rooms.price as 'Price',
payment_total
from customer inner join rooms on customer.roomid=rooms.roomid where checkout is not null;

Create view EmployeeView as select
eid as 'ID',
ename as 'Name',
gender as 'Gender',
mobile as 'Phone_Number',
emailid as 'Email',
salary ,
username as 'User_Name',
pass as 'Password' from employee;

INSERT INTO rooms (roomNo, roomType, bed, price, booked)
VALUES 
('101', 'Standa', 'Single', 100, 'NO'),
('102', 'Deluxe', 'Double', 150, 'NO'),
('103', 'Suite', 'King Size', 200, 'NO'),
('104', 'Standa', 'Single', 100, 'NO'),
('105', 'Deluxe', 'Double', 150, 'NO'),
('106', 'Suite', 'King Size', 200, 'NO'),
('107', 'standa', 'Single', 100, 'NO'),
('108', 'Deluxe', 'Double', 150, 'NO'),
('109', 'Suite', 'King Size', 200, 'NO'),
('110', 'standa', 'Single', 100, 'NO'),
('111', 'Deluxe', 'Double', 150, 'NO'),
('112', 'Suite', 'King Size', 200, 'NO'),
('113', 'standa', 'Single', 100, 'NO'),
('114', 'Deluxe', 'Double', 150, 'NO'),
('115', 'Suite', 'King Size', 200, 'NO'),
('116', 'standa', 'Single', 100, 'NO'),
('117', 'Deluxe', 'Double', 150, 'NO'),
('118', 'Suite', 'King Size', 200, 'NO'),
('119', 'standa', 'Single', 100, 'NO'),
('120', 'Deluxe', 'Double', 150, 'NO');

INSERT INTO customer (cname, mobile, nationality, gender, dob, idproof, addres, checkin, checkout, roomid, payment_total)
VALUES
('John Doe', '1234567890', 'USA', 'Male', '1990-01-01', 'ABC123456', '123 Main St', '2023-01-01', NULL, 81, 120.50),
('Jane Smith', '9876543210', 'Canada', 'Female', '1985-05-15', 'XYZ789012', '456 Oak St', '2023-02-15', NULL, 82, 180.75),
('Bob Johnson', '5556667777', 'UK', 'Male', '1982-08-20', 'DEF345678', '789 Pine St', '2023-03-10', NULL, 83, 150.25),
('Alice Williams', '3332221111', 'Australia', 'Female', '1995-11-30', 'GHI987654', '567 Maple St', '2023-04-05', NULL, 84, 200.00),
('Charlie Brown', '6667778888', 'Germany', 'Male', '1978-03-25', 'JKL654321', '890 Cedar St', '2023-05-20', NULL, 85, 140.75),
('Emily Davis', '4445556666', 'France', 'Female', '1989-09-12', 'MNO123456', '678 Elm St', '2023-06-15', NULL, 86, 180.00),
('Michael Smith', '7778889999', 'Spain', 'Male', '1980-07-18', 'PQR789012', '901 Birch St', '2023-07-20', NULL, 87, 160.25),
('Sophia White', '2223334444', 'Italy', 'Female', '1992-04-08', 'STU345678', '234 Pine St', '2023-08-25', NULL, 88, 190.50),
('Daniel Brown', '8889990000', 'Japan', 'Male', '1987-12-05', 'VWX987654', '345 Oak St', '2023-09-30', NULL, 89, 210.75),
('Olivia Johnson', '5554443333', 'Brazil', 'Female', '1993-02-28', 'YZA123456', '456 Maple St', '2023-10-05', NULL, 90, 170.00),
('Liam Davis', '9990001111', 'India', 'Male', '1975-06-22', 'BCD789012', '567 Cedar St', '2023-11-10', NULL, 91, 200.25),
('Mia Wilson', '1112223333', 'China', 'Female', '1997-10-17', 'EFG345678', '678 Elm St', '2023-12-15', NULL, 92, 180.50),
('Noah Miller', '3334445555', 'Russia', 'Male', '1984-08-03', 'HIJ987654', '789 Pine St', '2024-01-20', NULL, 93, 220.00),
('Ava Moore', '4445556666', 'South Africa', 'Female', '1998-03-09', 'KLM123456', '890 Birch St', '2024-02-25', NULL, 94, 190.25),
('Ethan Turner', '6667778888', 'Mexico', 'Male', '1986-01-14', 'NOP345678', '123 Pine St', '2024-03-01', NULL, 95, 180.75),
('Isabella Harris', '8889990000', 'Argentina', 'Female', '1990-05-28', 'QRS789012', '234 Oak St', '2024-04-05', NULL, 96, 170.25),
('Lucas Davis', '1112223333', 'Germany', 'Male', '1981-11-12', 'TUV123456', '345 Cedar St', '2024-05-10', NULL, 97, 200.50),
('Sophie Miller', '3334445555', 'France', 'Female', '1994-07-19', 'WXY345678', '456 Elm St', '2024-06-15', NULL, 98, 220.75),
('Jackson White', '5556667777', 'Italy', 'Male', '1979-04-26', 'ZAB123456', '567 Pine St', '2024-07-20', NULL, 99, 210.00),
('Amelia Wilson', '7778889999', 'Spain', 'Female', '1996-02-02', 'BCD789012', '678 Oak St', '2024-08-25', NULL, 100, 230.25);

INSERT INTO employee (ename, mobile, gender, emailid, salary, username, pass)
VALUES
('Manager A', '5551112222', 'Male', 'managerA@example.com', 50000.00, 'managerA', 'password123'),
('Receptionist B', '5553334444', 'Female', 'receptionistB@example.com', 30000.00, 'receptionistB', 'password456'),
('Cleaning Staff C', '5554445555', 'Female', 'cleaningC@example.com', 25000.00, 'cleaningC', 'password789'),
('Security D', '5556667777', 'Male', 'securityD@example.com', 35000.00, 'securityD', 'passwordABC'),
('Chef E', '5558889999', 'Male', 'chefE@example.com', 40000.00, 'chefE', 'passwordDEF'),
('Housekeeping F', '5552223333', 'Female', 'housekeepingF@example.com', 28000.00, 'housekeepingF', 'passwordGHI'),
('Front Desk G', '5554446666', 'Male', 'frontdeskG@example.com', 32000.00, 'frontdeskG', 'passwordJKL'),
('Concierge H', '5556668888', 'Female', 'conciergeH@example.com', 30000.00, 'conciergeH', 'passwordMNO'),
('Bellhop I', '5558880000', 'Male', 'bellhopI@example.com', 28000.00, 'bellhopI', 'passwordPQR'),
('Room Service J', '5550001111', 'Female', 'roomserviceJ@example.com', 30000.00, 'roomserviceJ', 'passwordSTU'),
('Maintenance K', '5552223333', 'Male', 'maintenanceK@example.com', 35000.00, 'maintenanceK', 'passwordVWX'),
('Event Planner L', '5554445555', 'Female', 'eventplannerL@example.com', 40000.00, 'eventplannerL', 'passwordYZA'),
('Accountant M', '5556667777', 'Male', 'accountantM@example.com', 45000.00, 'accountantM', 'passwordBCD'),
('IT Specialist N', '5558889999', 'Female', 'itspecialistN@example.com', 42000.00, 'itspecialistN', 'passwordEFG'),
('Human Resources O', '5552223333', 'Male', 'hrO@example.com', 38000.00, 'hrO', 'passwordHIJ'),
('Marketing P', '5554445555', 'Female', 'marketingP@example.com', 40000.00, 'marketingP', 'passwordKLM'),
('Sales Q', '5556667777', 'Male', 'salesQ@example.com', 35000.00, 'salesQ', 'passwordNOP'),
('Catering R', '5558889999', 'Female', 'cateringR@example.com', 32000.00, 'cateringR', 'passwordQRS'),
('Security S', '5552223333', 'Male', 'securityS@example.com', 38000.00, 'securityS', 'passwordTUV'),
('Waitstaff T', '5554445555', 'Female', 'waitstaffT@example.com', 30000.00, 'waitstaffT', 'passwordWXY');

drop view ViewRoom;
drop view CustomerDetails;
drop view CustomerCheckOut;
drop view EmployeeView;

update customer
set checkout = '2023-03-10'
where cid >= 10 ;

update customer
set chekout= 'NO'
where checkout is null ;

update customer
set chekout= 'YES'
where checkout is not null ;


select * from ViewRoom;
select * from CustomerDetails;
select * from CustomerInHotel;
select * from CustomerCheckOut;
select * from EmployeeView;