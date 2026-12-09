CREATE DATABASE Online_Food_Delivery_System;
use Online_Food_Delivery_System;
-- Customers Table 
Create Table customers
(
customer_id int auto_increment,
first_name varchar (20) not null,
last_name varchar(20) not null,
email varchar(20) not null unique,
phone varchar(15),
passwords varchar(20) not null,
gender varchar(10),
date_of_birth date,
city varchar(20),
state varchar(20),
pincode varchar(15),
address varchar(150),
created_at timestamp Default current_timestamp,
statuss enum('Active','Blocked','Inactive') default 'Active',
primary key(customer_id)
);  
-- Restaurant Table
Create Table Restaurants
(
restaurant_id int auto_increment primary key,
restaurant_name varchar(30) not null,
owner_name varchar(30) not null,
email varchar(20) not null unique,
phone varchar(15),
city varchar(20),
address varchar(150),
opening_time time,
closing_time time, 
rating float(4,2) default 0.0,
gst_number varchar(20) unique,
status enum('Open','Closed','Temporarily Closed') default 'Open'
);
-- Categories Table
Create Table Categories
(
category_id int auto_increment primary key,
category_name varchar(30),
description varchar(200)
);
-- Menu Table
Create Table Menu
(
menu_id int auto_increment primary key,
restaurant_id int unique not null,
category_id int unique not null,
item_name varchar(30),
description varchar(200),
price int not null,
is_veg boolean,
preparation_time time,
availability enum('Available','Not Available') default 'Available',
foreign key(restaurant_id) references Restaurants(restaurant_id),
foreign key(category_id) references Categories(category_id)
);
-- Orders table

CREATE TABLE Orders
(
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    restaurant_id INT NOT NULL,
    delivery_partner_id INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2) NOT NULL,
    delivery_charge DECIMAL(10,2),
    discount DECIMAL(10,2),
    tax DECIMAL(10,2),
    final_amount DECIMAL(10,2) NOT NULL,
    order_status ENUM('Pending','Preparing','Out for Delivery','Delivered','Cancelled') DEFAULT 'Pending',
    payment_status ENUM('Pending','Paid','Failed') DEFAULT 'Pending',

    FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id),

    FOREIGN KEY (restaurant_id)
        REFERENCES Restaurants(restaurant_id),

    FOREIGN KEY (delivery_partner_id)
        REFERENCES Delivery_Partners(partner_id)
);

-- Ordered Items
Create table Ordered_items
(
order_item_id int primary key auto_increment,
order_id int not null,
menu_id int not null,
quantity tinyint,
item_price decimal(10,2) not null,
total_price decimal(10,2) Generated always as(quantity * item_price) stored not null,
foreign key(menu_id) references menu(menu_id),
foreign key(order_id) references Orders(order_id)
);
-- Delivery Partners
Create table Delivery_Partners
(
partner_id int auto_increment primary key,
partner_name varchar(30) not null,
phone varchar(15) not null,
email varchar(20) unique not null,
vehicle_number int not null,
vehicle_type varchar(20),
license_number varchar(20),
joining_date date,
city varchar(30),
status enum( 'Available','Busy','Offline','On Leave')
);
-- Payments table
Create Table Payments
(
payment_id int auto_increment primary key,
order_id int not null,
payment_method enum('Cash', 'UPI',' Debit Card', 'Credit Card', 'Wallet'),
payment_date timestamp default current_timestamp,
transaction_id varchar(50) unique not null,
amount decimal(10,2) not null,
payment_status enum('Success', 'Failed', 'Pending','Refunded'),
foreign key (order_id) references Orders(order_id)
);
-- Ratings table
Create Table Ratings
(
rating_id int auto_increment primary key,
customer_id int not null,
restaurant_id int not null,
order_id int not null,
rating float(4,2),
review varchar(150),
review_date timestamp default current_timestamp,
foreign key(customer_id) references Customers(customer_id),
foreign key(restaurant_id) references Restaurants(restaurant_id),
foreign key(order_id) references Orders(order_id)
);
ALTER TABLE Ratings
ADD CONSTRAINT chk_rating
CHECK (rating >= 1 AND rating <= 5);
desc Customers;
desc Restaurants;
desc Categories;
desc Menu;
desc Orders;
desc Ordered_items;
desc Delivery_Partners;
desc Payments;
desc Ratings; 
alter table customers rename column statuss to status;
-- inserting data into customers table 
Insert into Customers (first_name,last_name,email,phone,passwords,gender,date_of_birth,
city,state,pincode,address,created_at,status) 
values('Renu','Devi','renu123@gmail.com',9857463370,'renu123','Female','2002-05-24',
'Hyderabad','Telangana',500001,'Gachobowli,Hyderabad','2026-11-25 10:30:00','Active'),
('Priya','Chowdary','priya123@gmail.com',9857463371,'priya123','Female','2003-05-13',
'Hyderabad','Telangana',500002,'Hightec city,Hyderabad','2026-11-25 10:30:00','Active'),
('Amrutha','Varshini','Ammu123@gmail.com',9857463370,'renu123','Female','2002-05-04',
'Hyderabad','Telangana',500005,'Gachobowli,Hyderabad','2026-11-25 10:30:00','Active'),
('Mohana','sruthy','Mohana123@gmail.com',9857463370,'renu123','Female','2003-09-24',
'Hyderabad','Telangana',500004,'Gachobowli,Hyderabad','2026-11-25 10:30:00','Active');
alter table customers rename column passwords to password;
alter table customers modify email varchar(40);

INSERT INTO Customers
(first_name, last_name, email, phone, password, gender,
date_of_birth, city, state, pincode, address, created_at, status)
VALUES

('Akhila', 'Reddy', 'akhila01@gmail.com', '9876500001', 'akhila123', 'Female', '2001-02-15', 'Hyderabad', 'Telangana', '500001', 'Kukatpally, Hyderabad', '2026-11-25 10:30:00', 'Active'),

('Vikram', 'Sharma', 'vikram02@gmail.com', '9876500002', 'vikram123', 'Male', '1999-06-21', 'Vijayawada', 'Andhra Pradesh', '520001', 'Benz Circle, Vijayawada', '2026-11-25 10:30:00', 'Active'),

('Divya', 'Kumari', 'divya03@gmail.com', '9876500003', 'divya123', 'Female', '2002-08-12', 'Vizag', 'Andhra Pradesh', '530001', 'MVP Colony, Vizag', '2026-11-25 10:30:00', 'Active'),

('Suresh', 'Babu', 'suresh04@gmail.com', '9876500004', 'suresh123', 'Male', '1998-04-10', 'Hyderabad', 'Telangana', '500081', 'Gachibowli, Hyderabad', '2026-11-25 10:30:00', 'Inactive'),

('Harika', 'Rao', 'harika05@gmail.com', '9876500005', 'harika123', 'Female', '2001-11-05', 'Warangal', 'Telangana', '506001', 'Hanamkonda, Warangal', '2026-11-25 10:30:00', 'Active'),

('Naveen', 'Kumar', 'naveen06@gmail.com', '9876500006', 'naveen123', 'Male', '2000-03-18', 'Guntur', 'Andhra Pradesh', '522001', 'Lakshmipuram, Guntur', '2026-11-25 10:30:00', 'Active'),

('Swathi', 'Devi', 'swathi07@gmail.com', '9876500007', 'swathi123', 'Female', '2003-01-25', 'Hyderabad', 'Telangana', '500032', 'Madhapur, Hyderabad', '2026-11-25 10:30:00', 'Blocked'),

('Karthik', 'Reddy', 'karthik08@gmail.com', '9876500008', 'karthik123', 'Male', '1997-09-14', 'Tirupati', 'Andhra Pradesh', '517501', 'Renigunta Road, Tirupati', '2026-11-25 10:30:00', 'Active'),

('Anusha', 'Priya', 'anusha09@gmail.com', '9876500009', 'anusha123', 'Female', '2002-07-19', 'Bangalore', 'Karnataka', '560001', 'Whitefield, Bangalore', '2026-11-25 10:30:00', 'Active'),

('Rahul', 'Verma', 'rahul10@gmail.com', '9876500010', 'rahul123', 'Male', '1999-12-08', 'Chennai', 'Tamil Nadu', '600001', 'Anna Nagar, Chennai', '2026-11-25 10:30:00', 'Inactive'),

('Meghana', 'Reddy', 'meghana11@gmail.com', '9876500011', 'meghana123', 'Female', '2001-05-16', 'Hyderabad', 'Telangana', '500084', 'Kondapur, Hyderabad', '2026-11-25 10:30:00', 'Active'),

('Pavan', 'Kalyan', 'pavan12@gmail.com', '9876500012', 'pavan123', 'Male', '1998-10-22', 'Vizag', 'Andhra Pradesh', '530016', 'Seethammadhara, Vizag', '2026-11-25 10:30:00', 'Active'),

('Lakshmi', 'Narayan', 'lakshmi13@gmail.com', '9876500013', 'lakshmi123', 'Female', '2000-02-28', 'Hyderabad', 'Telangana', '500018', 'Miyapur, Hyderabad', '2026-11-25 10:30:00', 'Active'),

('Sai', 'Krishna', 'sai14@gmail.com', '9876500014', 'sai123', 'Male', '2002-06-11', 'Nellore', 'Andhra Pradesh', '524001', 'Nellore Town, Nellore', '2026-11-25 10:30:00', 'Blocked'),

('Pooja', 'Singh', 'pooja15@gmail.com', '9876500015', 'pooja123', 'Female', '2003-03-09', 'Mumbai', 'Maharashtra', '400001', 'Andheri, Mumbai', '2026-11-25 10:30:00', 'Active'),

('Rohit', 'Das', 'rohit16@gmail.com', '9876500016', 'rohit123', 'Male', '1997-08-17', 'Kolkata', 'West Bengal', '700001', 'Salt Lake, Kolkata', '2026-11-25 10:30:00', 'Active'),

('Sravani', 'Chowdary', 'sravani17@gmail.com', '9876500017', 'sravani123', 'Female', '2001-09-23', 'Hyderabad', 'Telangana', '500090', 'Nizampet, Hyderabad', '2026-11-25 10:30:00', 'Inactive'),

('Manoj', 'Reddy', 'manoj18@gmail.com', '9876500018', 'manoj123', 'Male', '2000-01-13', 'Rajahmundry', 'Andhra Pradesh', '533101', 'Danavaipeta, Rajahmundry', '2026-11-25 10:30:00', 'Active'),

('Keerthi', 'Kumar', 'keerthi19@gmail.com', '9876500019', 'keerthi123', 'Female', '2002-04-07', 'Hyderabad', 'Telangana', '500072', 'Kukatpally, Hyderabad', '2026-11-25 10:30:00', 'Active'),

('Aditya', 'Rao', 'aditya20@gmail.com', '9876500020', 'aditya123', 'Male', '1999-07-26', 'Pune', 'Maharashtra', '411001', 'Hinjewadi, Pune', '2026-11-25 10:30:00', 'Active'),

('Bhavya', 'Sri', 'bhavya21@gmail.com', '9876500021', 'bhavya123', 'Female', '2003-10-14', 'Hyderabad', 'Telangana', '500085', 'Manikonda, Hyderabad', '2026-11-25 10:30:00', 'Active'),

('Chaitanya', 'Varma', 'chaitanya22@gmail.com', '9876500022', 'chaitanya123', 'Male', '1998-12-19', 'Vijayawada', 'Andhra Pradesh', '520010', 'Patamata, Vijayawada', '2026-11-25 10:30:00', 'Blocked'),

('Deepika', 'Rani', 'deepika2@gmail.com', '9876500023', 'deepika123', 'Female', '2001-06-30', 'Hyderabad', 'Telangana', '500033', 'Jubilee Hills, Hyderabad', '2026-11-25 10:30:00', 'Active'),

('Praveen', 'Kumar', 'praveen24@gmail.com', '9876500024', 'praveen123', 'Male', '1997-05-12', 'Guntur', 'Andhra Pradesh', '522002', 'Brodipet, Guntur', '2026-11-25 10:30:00', 'Inactive'),

('Nithya', 'Reddy', 'nithya25@gmail.com', '9876500025', 'nithya123', 'Female', '2002-11-21', 'Hyderabad', 'Telangana', '500016', 'Begumpet, Hyderabad', '2026-11-25 10:30:00', 'Active'),

('Tarun', 'Teja', 'tarun26@gmail.com', '9876500026', 'tarun123', 'Male', '2000-08-03', 'Vizag', 'Andhra Pradesh', '530017', 'Madhurawada, Vizag', '2026-11-25 10:30:00', 'Active'),

('Sindhu', 'Rao', 'sindhu27@gmail.com', '9876500027', 'sindhu123', 'Female', '2001-03-27', 'Hyderabad', 'Telangana', '500019', 'Chandanagar, Hyderabad', '2026-11-25 10:30:00', 'Active'),

('Abhishek', 'Sharma', 'abhishek28@gmail.com', '9876500028', 'abhishek123', 'Male', '1999-02-16', 'Delhi', 'Delhi', '110001', 'Dwarka, Delhi', '2026-11-25 10:30:00', 'Active'),

('Mounika', 'Devi', 'mounika29@gmail.com', '9876500029', 'mounika123', 'Female', '2003-07-08', 'Hyderabad', 'Telangana', '500034', 'Banjara Hills, Hyderabad', '2026-11-25 10:30:00', 'Inactive'),

('Varun', 'Kumar', 'varun30@gmail.com', '9876500030', 'varun123', 'Male', '1998-09-29', 'Bangalore', 'Karnataka', '560037', 'Marathahalli, Bangalore', '2026-11-25 10:30:00', 'Active'),

('Aishwarya', 'Reddy', 'aishwarya31@gmail.com', '9876500031', 'aishwarya123', 'Female', '2002-02-05', 'Hyderabad', 'Telangana', '500089', 'Nanakramguda, Hyderabad', '2026-11-25 10:30:00', 'Active'),

('Gowtham', 'Naidu', 'gowtham32@gmail.com', '9876500032', 'gowtham123', 'Male', '2000-04-24', 'Tirupati', 'Andhra Pradesh', '517502', 'Alipiri Road, Tirupati', '2026-11-25 10:30:00', 'Blocked'),

('Sravya', 'Lakshmi', 'sravya33@gmail.com', '9876500033', 'sravya123', 'Female', '2001-12-17', 'Hyderabad', 'Telangana', '500036', 'Kondapur, Hyderabad', '2026-11-25 10:30:00', 'Active'),

('Harish', 'Babu', 'harish34@gmail.com', '9876500034', 'harish123', 'Male', '1997-11-06', 'Chennai', 'Tamil Nadu', '600028', 'Adyar, Chennai', '2026-11-25 10:30:00', 'Active'),

('Tejaswini', 'Rao', 'tejaswini35@gmail.com', '9876500035', 'tejaswini123', 'Female', '2003-05-19', 'Hyderabad', 'Telangana', '500040', 'Secunderabad, Hyderabad', '2026-11-25 10:30:00', 'Active'),

('Rakesh', 'Yadav', 'rakesh36@gmail.com', '9876500036', 'rakesh123', 'Male', '1999-01-31', 'Warangal', 'Telangana', '506002', 'Kazipet, Warangal', '2026-11-25 10:30:00', 'Inactive'),

('Navya', 'Sri', 'navya37@gmail.com', '9876500037', 'navya123', 'Female', '2002-09-13', 'Hyderabad', 'Telangana', '500060', 'Dilsukhnagar, Hyderabad', '2026-11-25 10:30:00', 'Active'),

('Surya', 'Prakash', 'surya38@gmail.com', '9876500038', 'surya123', 'Male', '1998-06-04', 'Nellore', 'Andhra Pradesh', '524002', 'Magunta Layout, Nellore', '2026-11-25 10:30:00', 'Active'),

('Jahnavi', 'Reddy', 'jahnavi39@gmail.com', '9876500039', 'jahnavi123', 'Female', '2001-10-26', 'Hyderabad', 'Telangana', '500048', 'Mehdipatnam, Hyderabad', '2026-11-25 10:30:00', 'Active'),

('Vamsi', 'Krishna', 'vamsi40@gmail.com', '9876500040', 'vamsi123', 'Male', '2000-12-11', 'Vijayawada', 'Andhra Pradesh', '520012', 'Auto Nagar, Vijayawada', '2026-11-25 10:30:00', 'Blocked'),

('Sahithi', 'Devi', 'sahithi41@gmail.com', '9876500041', 'sahithi123', 'Female', '2003-04-18', 'Hyderabad', 'Telangana', '500073', 'Pragathi Nagar, Hyderabad', '2026-11-25 10:30:00', 'Active'),

('Nikhil', 'Rao', 'nikhil42@gmail.com', '9876500042', 'nikhil123', 'Male', '1999-08-23', 'Pune', 'Maharashtra', '411045', 'Baner, Pune', '2026-11-25 10:30:00', 'Active'),

('Kavya', 'Reddy', 'kavya43@gmail.com', '9876500043', 'kavya123', 'Female', '2002-01-09', 'Hyderabad', 'Telangana', '500096', 'Tellapur, Hyderabad', '2026-11-25 10:30:00', 'Inactive'),

('Mahesh', 'Kumar', 'mahesh44@gmail.com', '9876500044', 'mahesh123', 'Male', '1997-03-15', 'Rajahmundry', 'Andhra Pradesh', '533103', 'Morampudi, Rajahmundry', '2026-11-25 10:30:00', 'Active'),

('Lasya', 'Priya', 'lasya45@gmail.com', '9876500045', 'lasya123', 'Female', '2001-07-22', 'Hyderabad', 'Telangana', '500094', 'Narsingi, Hyderabad', '2026-11-25 10:30:00', 'Active'),

('Akash', 'Verma', 'akash46@gmail.com', '9876500046', 'akash123', 'Male', '1998-02-27', 'Mumbai', 'Maharashtra', '400053', 'Bandra, Mumbai', '2026-11-25 10:30:00', 'Active'),

('Pallavi', 'Rani', 'pallavi47@gmail.com', '9876500047', 'pallavi123', 'Female', '2003-09-16', 'Hyderabad', 'Telangana', '500055', 'LB Nagar, Hyderabad', '2026-11-25 10:30:00', 'Blocked'),

('Sandeep', 'Reddy', 'sandeep48@gmail.com', '9876500048', 'sandeep123', 'Male', '2000-05-08', 'Guntur', 'Andhra Pradesh', '522003', 'Arundelpet, Guntur', '2026-11-25 10:30:00', 'Active'),

('Manasa', 'Kumari', 'manasa49@gmail.com', '9876500049', 'manasa123', 'Female', '2002-12-03', 'Hyderabad', 'Telangana', '500095', 'Kokapet, Hyderabad', '2026-11-25 10:30:00', 'Active'),

('Teja', 'Varma', 'teja50@gmail.com', '9876500050', 'teja123', 'Male', '1999-04-20', 'Vizag', 'Andhra Pradesh', '530018', 'Gajuwaka, Vizag', '2026-11-25 10:30:00', 'Inactive');


select * from Customers; 

-- inserting values into Restaurants table
insert into Restaurants (restaurant_name,owner_name,email,
phone,city,address,opening_time,closing_time,rating,gst_number,status)
values
('Pista House','md Saleem','mdsaleem12@gmail.com',8746393340,'Hyderabad','JNTU,Hyderabad','10:00:00', '23:00:00', 4.3, '36ABCDE1234F1Z1','open'),
('Paradise Biryani','Md Irfan','irfanmd12@gmail.com',8675890351,'Hyderabad','Charminar,Hyderabad','10:00:00', '23:00:00', 4.5, '36ABCDE1234F1Z2','open');

insert into Restaurants (restaurant_name,owner_name,email,
phone,city,address,opening_time,closing_time,rating,gst_number,status)
values
('Bawarchi', 'Abdul Rahman', 'bawarchi@gmail.com', '9876501002', 'Hyderabad', 'RTC Cross Roads, Hyderabad', '11:00:00', '23:30:00', 4.4, '36ABCDE1234F1Z3', 'Open'),
('Chutneys', 'Ravi Kumar', 'chutneys@gmail.com', '9876501004', 'Hyderabad', 'Banjara Hills, Hyderabad', '07:00:00', '22:30:00', 4.6, '36ABCDE1234F1Z4', 'Open'),

('Shah Ghouse', 'Ahmed Khan', 'shahghouse@gmail.com', '9876501005', 'Hyderabad', 'Tolichowki, Hyderabad', '11:00:00', '23:59:00', 4.2, '36ABCDE1234F1Z5', 'Open'),

('Pizza Corner', 'Suresh Reddy', 'pizzacorner@gmail.com', '9876501006', 'Hyderabad', 'Madhapur, Hyderabad', '11:00:00', '22:00:00', 4.1, '36ABCDE1234F1Z6', 'Open'),

('Burger Hub', 'Kiran Kumar', 'burgerhub@gmail.com', '9876501007', 'Hyderabad', 'Kukatpally, Hyderabad', '10:00:00', '22:00:00', 4.0, '36ABCDE1234F1Z7', 'Open'),

('Cream Stone', 'Vijay Rao', 'creamstone@gmail.com', '9876501008', 'Hyderabad', 'Jubilee Hills, Hyderabad', '11:00:00', '23:00:00', 4.7, '36ABCDE1234F1Z8', 'Open'),

('Subbayya Gari Hotel', 'Ramesh Naidu', 'subbayya@gmail.com', '9876501009', 'Vijayawada', 'Benz Circle, Vijayawada', '11:00:00', '22:00:00', 4.3, '37ABCDE1234F1Z1', 'Open'),

('Minerva Coffee Shop', 'Prakash Rao', 'minerva@gmail.com', '9876501010', 'Hyderabad', 'Himayatnagar, Hyderabad', '07:00:00', '22:00:00', 4.2, '36ABCDE1234F1Z9', 'Open'),

('Absolute Barbecues', 'Arjun Mehta', 'ab@gmail.com', '9876501011', 'Hyderabad', 'Gachibowli, Hyderabad', '12:00:00', '23:00:00', 4.5, '36ABCDE1234F2Z1', 'Open'),

('Kritunga Restaurant', 'Srinivas Reddy', 'kritunga@gmail.com', '9876501012', 'Hyderabad', 'Kondapur, Hyderabad', '11:00:00', '22:30:00', 4.1, '36ABCDE1234F2Z2', 'Open'),

('The Belgian Waffle', 'Nikhil Sharma', 'belgianwaffle@gmail.com', '9876501013', 'Bangalore', 'Whitefield, Bangalore', '10:00:00', '22:00:00', 4.4, '29ABCDE1234F1Z1', 'Open'),

('Annapurna Restaurant', 'Mohan Kumar', 'annapurna@gmail.com', '9876501014', 'Vizag', 'MVP Colony, Vizag', '08:00:00', '22:00:00', 4.0, '37ABCDE1234F2Z1', 'Open'),

('Hotel Swagath', 'Ramesh Babu', 'swagath@gmail.com', '9876501015', 'Hyderabad', 'Ameerpet, Hyderabad', '09:00:00', '22:00:00', 3.9, '36ABCDE1234F2Z3', 'Temporarily Closed'),

('Taj Mahal Hotel', 'Venkat Rao', 'tajmahal@gmail.com', '9876501016', 'Hyderabad', 'Abids, Hyderabad', '07:00:00', '22:00:00', 4.5, '36ABCDE1234F2Z4', 'Open'),

('Cream Bell Cafe', 'Sanjay Verma', 'creambell@gmail.com', '9876501017', 'Chennai', 'Anna Nagar, Chennai', '10:00:00', '22:00:00', 3.8, '33ABCDE1234F1Z1', 'Closed'),

('Urban Spice', 'Rahul Das', 'urbanspice@gmail.com', '9876501018', 'Hyderabad', 'Manikonda, Hyderabad', '11:00:00', '23:00:00', 4.2, '36ABCDE1234F2Z5', 'Open'),

('Food Junction', 'Anil Kumar', 'foodjunction@gmail.com', '9876501019', 'Hyderabad', 'Miyapur, Hyderabad', '10:00:00', '22:30:00', 3.7, '36ABCDE1234F2Z6', 'Closed'),

('Spice Garden', 'Rohit Kumar', 'spicegarden@gmail.com', '9876501020', 'Pune', 'Hinjewadi, Pune', '11:00:00', '23:00:00', 4.3, '27ABCDE1234F1Z1', 'Open');

INSERT INTO Restaurants
(restaurant_name, owner_name, email, phone, city, address,
 opening_time, closing_time, rating, gst_number, status)
VALUES
('Paradise Restaurant', 'Imran Ali', 'paradise2@gmail.com', '9876501021', 'Hyderabad', 'Secunderabad, Hyderabad', '11:00:00', '23:30:00', 4.5, '36ABCDE1234F3Z1', 'Open'),

('Pista House', 'Mohammed Saleem', 'pistahouse2@gmail.com', '9876501022', 'Hyderabad', 'Shah Ali Banda, Hyderabad', '11:00:00', '23:00:00', 4.4, '36ABCDE1234F3Z2', 'Open'),

('Dominos Pizza', 'Rajesh Sharma', 'dominos2@gmail.com', '9876501023', 'Hyderabad', 'Madhapur, Hyderabad', '10:00:00', '23:00:00', 4.2, '36ABCDE1234F3Z3', 'Open'),

('KFC', 'Vikram Singh', 'kfc2@gmail.com', '9876501024', 'Hyderabad', 'Kukatpally, Hyderabad', '11:00:00', '23:00:00', 4.1, '36ABCDE1234F3Z4', 'Open'),

('Subway', 'Amit Kumar', 'subway2@gmail.com', '9876501025', 'Hyderabad', 'Gachibowli, Hyderabad', '09:00:00', '22:00:00', 4.0, '36ABCDE1234F3Z5', 'Open'),

('Cafe Coffee Day', 'Sandeep Rao', 'ccd2@gmail.com', '9876501026', 'Hyderabad', 'Banjara Hills, Hyderabad', '08:00:00', '22:00:00', 3.9, '36ABCDE1234F3Z6', 'Open'),

('The Grand Trunk Road', 'Anand Mehta', 'grandtrunk2@gmail.com', '9876501027', 'Hyderabad', 'Jubilee Hills, Hyderabad', '12:00:00', '23:00:00', 4.3, '36ABCDE1234F3Z7', 'Open'),

('Mehfil Restaurant', 'Faisal Ahmed', 'mehfil2@gmail.com', '9876501028', 'Hyderabad', 'Narayanguda, Hyderabad', '11:00:00', '23:30:00', 4.2, '36ABCDE1234F3Z8', 'Open'),

('Varalakshmi Tiffins', 'Ravi Teja', 'varalakshmi2@gmail.com', '9876501029', 'Hyderabad', 'Dilsukhnagar, Hyderabad', '07:00:00', '22:00:00', 4.4, '36ABCDE1234F3Z9', 'Open'),

('Hotel Sitara', 'Suresh Babu', 'sitara2@gmail.com', '9876501030', 'Vijayawada', 'Benz Circle, Vijayawada', '08:00:00', '22:00:00', 4.0, '37ABCDE1234F3Z1', 'Open'),

('Sweet Magic', 'Prasad Kumar', 'sweetmagic2@gmail.com', '9876501031', 'Vijayawada', 'Governorpet, Vijayawada', '10:00:00', '22:30:00', 4.1, '37ABCDE1234F3Z2', 'Open'),

('The Spicy Venue', 'Karthik Reddy', 'spicyvenue2@gmail.com', '9876501032', 'Hyderabad', 'Jubilee Hills, Hyderabad', '12:00:00', '23:00:00', 4.5, '36ABCDE1234F4Z1', 'Open'),

('Cafe Niloufer', 'Naveen Kumar', 'niloufer2@gmail.com', '9876501033', 'Hyderabad', 'Lakdikapul, Hyderabad', '06:00:00', '23:00:00', 4.6, '36ABCDE1234F4Z2', 'Open'),

('Dosa Place', 'Mohan Das', 'dosaplace2@gmail.com', '9876501034', 'Vizag', 'MVP Colony, Vizag', '07:00:00', '22:00:00', 4.0, '37ABCDE1234F4Z1', 'Open'),

('Sea Inn Restaurant', 'Ramesh Varma', 'seainn2@gmail.com', '9876501035', 'Vizag', 'Beach Road, Vizag', '11:00:00', '23:00:00', 4.3, '37ABCDE1234F4Z2', 'Open'),

('Andhra Spice Kitchen', 'Venkat Krishna', 'andhraspice2@gmail.com', '9876501036', 'Vizag', 'Madhurawada, Vizag', '11:00:00', '22:30:00', 4.2, '37ABCDE1234F4Z3', 'Open'),

('Bangalore Bistro', 'Arun Shetty', 'bistro2@gmail.com', '9876501037', 'Bangalore', 'Indiranagar, Bangalore', '10:00:00', '23:00:00', 4.1, '29ABCDE1234F2Z1', 'Open'),

('Udupi Garden', 'Manoj Rao', 'udupigarden2@gmail.com', '9876501038', 'Bangalore', 'Jayanagar, Bangalore', '07:00:00', '22:00:00', 4.3, '29ABCDE1234F2Z2', 'Open'),

('Wok Express', 'Rahul Jain', 'wokexpress2@gmail.com', '9876501039', 'Chennai', 'T Nagar, Chennai', '11:00:00', '22:30:00', 4.0, '33ABCDE1234F2Z1', 'Open'),

('Madras Cafe', 'Sathish Kumar', 'madrascafe2@gmail.com', '9876501040', 'Chennai', 'Mylapore, Chennai', '07:00:00', '22:00:00', 4.4, '33ABCDE1234F2Z2', 'Open'),

('Royal Treat', 'Aakash Verma', 'royaltreat2@gmail.com', '9876501041', 'Pune', 'Baner, Pune', '11:00:00', '23:00:00', 4.2, '27ABCDE1234F2Z1', 'Open'),

('Urban Tadka', 'Neeraj Patel', 'urbantadka2@gmail.com', '9876501042', 'Pune', 'Koregaon Park, Pune', '12:00:00', '23:00:00', 4.3, '27ABCDE1234F2Z2', 'Open'),

('Food Court', 'Deepak Shah', 'foodcourt2@gmail.com', '9876501043', 'Mumbai', 'Andheri, Mumbai', '10:00:00', '22:30:00', 3.9, '27ABCDE1234F2Z3', 'Open'),

('Spice Route', 'Vivek Nair', 'spiceroute2@gmail.com', '9876501044', 'Mumbai', 'Bandra, Mumbai', '11:00:00', '23:00:00', 4.5, '27ABCDE1234F2Z4', 'Open'),

('Green Bowl', 'Sanjay Gupta', 'greenbowl2@gmail.com', '9876501045', 'Hyderabad', 'Kondapur, Hyderabad', '10:00:00', '22:00:00', 4.0, '36ABCDE1234F4Z3', 'Open'),

('Royal Biryani House', 'Irfan Khan', 'royalbiryani2@gmail.com', '9876501046', 'Hyderabad', 'Tolichowki, Hyderabad', '11:00:00', '23:30:00', 4.4, '36ABCDE1234F4Z4', 'Open'),

('Fresh Feast', 'Harish Reddy', 'freshfeast2@gmail.com', '9876501047', 'Vijayawada', 'Patamata, Vijayawada', '09:00:00', '22:00:00', 3.8, '37ABCDE1234F4Z4', 'Closed'),

('Royal Dine', 'Sanjay Malhotra', 'royaldine2@gmail.com', '9876501048', 'Bangalore', 'Whitefield, Bangalore', '11:00:00', '23:00:00', 4.2, '29ABCDE1234F2Z3', 'Temporarily Closed');
desc Restaurants;
alter table Restaurants modify column email varchar(40);
select * from Restaurants;

-- inserting into Categories Table
desc Categories;
insert into Categories(category_name,description) 
values
('Pizza', 'Different varieties of vegetarian and non-vegetarian pizzas'),
('Biryani', 'Different types of biryani dishes'),
('Burgers', 'Veg and non-veg burgers'),
('Desserts', 'Cakes, pastries and sweet dishes'),
('Drinks', 'Juices, soft drinks and beverages');
insert into Categories(category_name,description) 
values
('Starters', 'Veg and non-veg starters'),
('Chinese', 'Chinese food items and noodles'),
('South Indian', 'Dosa, idli, vada and other South Indian dishes'),
('North Indian', 'North Indian meals and curries'),
('Fast Food', 'Quick snacks and fast food items'),
('Sandwiches', 'Different varieties of sandwiches'),
('Pasta', 'Italian pasta dishes'),
('Ice Cream', 'Different flavours of ice cream'),
('Shakes', 'Milkshakes and thick shakes'),
('Rolls', 'Veg and non-veg rolls'),
('Seafood', 'Fish, prawns and other seafood dishes'),
('Thalis', 'Traditional Indian meal combinations'),
('Salads', 'Fresh vegetable and fruit salads'),
('Momos', 'Steamed and fried momos'),
('Bakery', 'Bread, cookies and bakery products'),
('Wraps', 'Tortilla and flatbread wraps with different fillings'),
('Kebabs', 'Grilled and roasted meat and vegetable kebabs'),
('Parotta', 'Different varieties of layered parotta'),
('Fried Rice', 'Vegetable, chicken and egg fried rice'),
('Soups', 'Hot and fresh vegetarian and non-vegetarian soups'),
('Grilled Food', 'Grilled vegetables, chicken and meat dishes'),
('Combo Meals', 'Combination meals with multiple food items'),
('Mughlai', 'Traditional Mughlai dishes and curries'),
('Mexican', 'Mexican dishes such as tacos and burritos'),
('Continental', 'Continental cuisine and international dishes'),
('Waffles', 'Different varieties of sweet and savoury waffles'),
('Pancakes', 'Sweet and savoury pancake varieties'),
('Donuts', 'Different flavours of donuts'),
('Cookies', 'Freshly baked cookies and biscuits'),
('Cupcakes', 'Small decorated cakes in different flavours'),
('Juices', 'Fresh fruit and vegetable juices'),
('Smoothies', 'Blended fruit and milk-based smoothies'),
('Breakfast', 'Breakfast dishes and morning meals'),
('Snacks', 'Light snacks and evening refreshments'),
('Main Course', 'Main dishes served as part of a meal');
select *from categories;
desc menu;
-- inserting data into Menu table
insert into Menu( restaurant_id,category_id,item_name,description,price,is_veg,preparation_time,availability)
values
(1, 1, 'Margherita Pizza', 'Classic pizza with cheese and tomato', 249.00, TRUE, 20, 'Available'),
(1, 1, 'Farmhouse Pizza', 'Pizza topped with fresh vegetables', 349.00, TRUE, 25, 'Available'),
(1, 2, 'Chicken Dum Biryani', 'Traditional chicken dum biryani', 299.00, FALSE, 30, 'Available'),
(1, 2, 'Veg Biryani', 'Aromatic vegetable biryani', 199.00, TRUE, 25, 'Available');
alter table menu drop index restaurant_id;
show create table menu;
 ALTER TABLE menu
DROP FOREIGN KEY menu_ibfk_1,
DROP FOREIGN KEY menu_ibfk_2; 
ALTER TABLE menu
DROP INDEX restaurant_id,
DROP INDEX category_id;
ALTER TABLE menu
ADD CONSTRAINT fk_menu_restaurant
FOREIGN KEY (restaurant_id)
REFERENCES restaurants(restaurant_id),

ADD CONSTRAINT fk_menu_category
FOREIGN KEY (category_id)
REFERENCES categories(category_id);

insert into Menu( restaurant_id,category_id,item_name,description,price,is_veg,preparation_time,availability)
values
(2, 2, 'Special Chicken Biryani', 'Restaurant special chicken biryani', 320.00, FALSE, 30, 'Available'),
(2, 2, 'Mutton Biryani', 'Spicy mutton dum biryani', 380.00, FALSE, 35, 'Available'),
(2, 6, 'Chicken 65', 'Spicy fried chicken starter', 220.00, FALSE, 20, 'Available'),
(2, 9, 'Paneer Butter Masala', 'Paneer cooked in creamy tomato gravy', 240.00, TRUE, 25, 'Available'),

(3, 8, 'Masala Dosa', 'Crispy dosa with potato filling', 100.00, TRUE, 15, 'Available'),
(3, 8, 'Idli Sambar', 'Soft idlis served with sambar', 70.00, TRUE, 10, 'Available'),
(3, 8, 'Medu Vada', 'Crispy South Indian lentil fritters', 80.00, TRUE, 15, 'Available'),
(3, 5, 'Fresh Lime Juice', 'Fresh lime juice with mint', 60.00, TRUE, 5, 'Available'),

(4, 3, 'Classic Veg Burger', 'Burger with vegetable patty', 149.00, TRUE, 15, 'Available'),
(4, 3, 'Chicken Cheese Burger', 'Chicken burger with cheese', 199.00, FALSE, 20, 'Available'),
(4, 10, 'French Fries', 'Crispy salted potato fries', 99.00, TRUE, 10, 'Available'),
(4, 14, 'Chocolate Milkshake', 'Thick chocolate milkshake', 130.00, TRUE, 10, 'Available'),

(5, 7, 'Veg Hakka Noodles', 'Stir-fried noodles with vegetables', 180.00, TRUE, 20, 'Available'),
(5, 7, 'Chicken Fried Rice', 'Fried rice with chicken pieces', 220.00, FALSE, 20, 'Available'),
(5, 7, 'Veg Fried Rice', 'Fried rice with mixed vegetables', 160.00, TRUE, 15, 'Available'),
(5, 19, 'Veg Momos', 'Steamed vegetable dumplings', 120.00, TRUE, 15, 'Available'),

(6, 4, 'Chocolate Brownie', 'Rich chocolate brownie', 120.00, TRUE, 10, 'Available'),
(6, 13, 'Vanilla Ice Cream', 'Classic vanilla ice cream', 90.00, TRUE, 5, 'Available'),
(6, 13, 'Chocolate Ice Cream', 'Creamy chocolate ice cream', 110.00, TRUE, 5, 'Available'),
(6, 11, 'Veg Sandwich', 'Grilled sandwich with vegetables', 130.00, TRUE, 15, 'Available'),

(7, 9, 'Paneer Butter Masala', 'Paneer in rich butter gravy', 260.00, TRUE, 25, 'Available'),
(7, 9, 'Butter Naan', 'Soft Indian bread with butter', 50.00, TRUE, 10, 'Available'),
(7, 17, 'Veg Thali', 'Traditional vegetarian meal', 220.00, TRUE, 20, 'Available'),
(7, 17, 'Special Non Veg Thali', 'Traditional non-vegetarian meal', 320.00, FALSE, 30, 'Available'),

(8, 6, 'Paneer Tikka', 'Grilled marinated paneer cubes', 240.00, TRUE, 20, 'Available'),
(8, 6, 'Chicken Tikka', 'Grilled marinated chicken pieces', 280.00, FALSE, 25, 'Available'),
(8, 16, 'Fish Fry', 'Spiced and shallow-fried fish', 300.00, FALSE, 25, 'Available'),
(8, 16, 'Prawn Masala', 'Prawns cooked in spicy masala', 350.00, FALSE, 30, 'Available'),

(9, 12, 'White Sauce Pasta', 'Creamy white sauce pasta', 220.00, TRUE, 20, 'Available'),
(9, 12, 'Chicken Pasta', 'Pasta with chicken and herbs', 270.00, FALSE, 25, 'Available'),
(9, 15, 'Paneer Roll', 'Flatbread roll stuffed with paneer', 140.00, TRUE, 15, 'Available'),
(9, 15, 'Chicken Roll', 'Flatbread roll stuffed with chicken', 170.00, FALSE, 15, 'Available'),

(10, 18, 'Fresh Garden Salad', 'Fresh vegetable salad', 130.00, TRUE, 10, 'Available'),
(10, 20, 'Chocolate Donut', 'Soft donut with chocolate topping', 90.00, TRUE, 10, 'Available'),
(10, 4, 'Black Forest Cake', 'Chocolate cake with cream and cherries', 150.00, TRUE, 10, 'Available'),
(10, 5, 'Orange Juice', 'Fresh orange juice', 80.00, TRUE, 5, 'Available');

SELECT COUNT(*) AS total_restaurants
FROM restaurants;

SELECT restaurant_id, restaurant_name
FROM restaurants
ORDER BY restaurant_id;

SELECT category_id, category_name
FROM categories
ORDER BY category_id;
select * from menu;
insert into menu
(restaurant_id, category_id, item_name, description, price, is_veg, preparation_time, availability)
values
(2, 2, 'Chicken Biryani', 'Authentic chicken biryani with spices', 299, 0, '00:30:00', 'Available'),
(2, 2, 'Mutton Biryani', 'Traditional mutton dum biryani', 399, 0, '00:40:00', 'Available'),
(2, 2, 'Veg Biryani', 'Fragrant vegetable biryani', 199, 1, '00:25:00', 'Available'),
(2, 6, 'Chicken 65', 'Spicy fried chicken starter', 249, 0, '00:20:00', 'Available'),
(57, 2, 'Special Chicken Biryani', 'Bawarchi special chicken biryani', 320, 0, '00:35:00', 'Available'),
(57, 2, 'Mutton Biryani', 'Flavorful mutton dum biryani', 420, 0, '00:40:00', 'Available'),
(57, 6, 'Chicken Kebab', 'Grilled chicken kebab with spices', 280, 0, '00:25:00', 'Available'),
(57, 6, 'Paneer Tikka', 'Grilled paneer with Indian spices', 220, 1, '00:20:00', 'Available');

INSERT INTO menu
(restaurant_id, category_id, item_name, description, price, is_veg, preparation_time, availability)
VALUES
-- Chutneys (Restaurant ID 58)
(58, 8, 'Idli Sambar', 'Soft idlis served with hot sambar', 80, 1, '00:15:00', 'Available'),
(58, 8, 'Masala Dosa', 'Crispy dosa filled with potato masala', 120, 1, '00:20:00', 'Available'),
(58, 8, 'Pesarattu', 'Green gram dosa served with chutney', 100, 1, '00:20:00', 'Available'),
(58, 8, 'Ghee Podi Idli', 'Mini idlis tossed with ghee and podi', 110, 1, '00:15:00', 'Available'),

-- Shah Ghouse (Restaurant ID 59)
(59, 2, 'Chicken Dum Biryani', 'Traditional Hyderabadi chicken dum biryani', 300, 0, '00:35:00', 'Available'),
(59, 2, 'Mutton Biryani', 'Aromatic mutton biryani with spices', 420, 0, '00:40:00', 'Available'),
(59, 6, 'Chicken 65', 'Crispy spicy chicken starter', 250, 0, '00:20:00', 'Available'),
(59, 22, 'Chicken Kebab', 'Juicy grilled chicken kebabs', 280, 0, '00:25:00', 'Available');

INSERT INTO menu
(restaurant_id, category_id, item_name, description, price, is_veg, preparation_time, availability)
VALUES
-- Pizza Corner (Restaurant ID 60)
(60, 1, 'Cheese Pizza', 'Classic pizza loaded with mozzarella cheese', 229, 1, '00:20:00', 'Available'),
(60, 1, 'Farmhouse Pizza', 'Pizza topped with onion capsicum and vegetables', 329, 1, '00:25:00', 'Available'),
(60, 1, 'Chicken Pizza', 'Pizza topped with spicy chicken pieces', 379, 0, '00:30:00', 'Available'),
(60, 1, 'Paneer Pizza', 'Pizza topped with paneer and fresh vegetables', 299, 1, '00:25:00', 'Available'),

-- Burger Hub (Restaurant ID 61)
(61, 3, 'Veg Burger', 'Burger with vegetable patty and fresh lettuce', 99, 1, '00:15:00', 'Available'),
(61, 3, 'Chicken Burger', 'Burger with crispy chicken patty', 149, 0, '00:20:00', 'Available'),
(61, 3, 'Cheese Burger', 'Burger with cheese and vegetable patty', 129, 1, '00:15:00', 'Available'),
(61, 3, 'Double Patty Burger', 'Burger with two crispy patties', 199, 0, '00:20:00', 'Available');
select * from menu;

INSERT INTO menu
(restaurant_id, category_id, item_name, description, price, is_veg, preparation_time, availability)
VALUES
-- Cream Stone (Restaurant ID 62)
(62, 13, 'Chocolate Ice Cream', 'Rich and creamy chocolate ice cream', 150, 1, '00:10:00', 'Available'),
(62, 13, 'Vanilla Ice Cream', 'Classic vanilla flavored ice cream', 120, 1, '00:10:00', 'Available'),
(62, 13, 'Oreo Ice Cream', 'Ice cream blended with Oreo cookies', 180, 1, '00:15:00', 'Available'),
(62, 14, 'Chocolate Shake', 'Thick chocolate milkshake', 160, 1, '00:10:00', 'Available'),

-- Subbayya Gari Hotel (Restaurant ID 63)
(63, 17, 'Andhra Veg Thali', 'Traditional Andhra vegetarian meal', 250, 1, '00:25:00', 'Available'),
(63, 17, 'Special Meals', 'Traditional South Indian full meals', 280, 1, '00:25:00', 'Available'),
(63, 8, 'Pesarattu', 'Green gram dosa served with chutney', 100, 1, '00:20:00', 'Available'),
(63, 8, 'Ghee Dosa', 'Crispy dosa prepared with pure ghee', 110, 1, '00:20:00', 'Available');

INSERT INTO menu
(restaurant_id, category_id, item_name, description, price, is_veg, preparation_time, availability)
VALUES
-- Minerva Coffee Shop (Restaurant ID 64)
(64, 8, 'Plain Dosa', 'Crispy South Indian plain dosa', 90, 1, '00:15:00', 'Available'),
(64, 8, 'Idli Vada', 'Soft idlis served with crispy vada', 80, 1, '00:15:00', 'Available'),
(64, 8, 'Upma', 'Traditional South Indian semolina upma', 70, 1, '00:15:00', 'Available'),
(64, 5, 'Filter Coffee', 'Traditional South Indian filter coffee', 40, 1, '00:10:00', 'Available'),

-- Absolute Barbecues (Restaurant ID 65)
(65, 26, 'Grilled Chicken', 'Chicken grilled with special barbecue spices', 350, 0, '00:30:00', 'Available'),
(65, 26, 'Paneer Tikka', 'Grilled paneer marinated with spices', 250, 1, '00:25:00', 'Available'),
(65, 6, 'Chicken Wings', 'Spicy barbecue chicken wings', 280, 0, '00:25:00', 'Available'),
(65, 6, 'Veg Seekh Kebab', 'Grilled vegetable and paneer kebabs', 220, 1, '00:20:00', 'Available');

INSERT INTO menu
(restaurant_id, category_id, item_name, description, price, is_veg, preparation_time, availability)
VALUES
-- Kritunga Restaurant (Restaurant ID 66)
(66, 2, 'Rayalaseema Chicken Biryani', 'Spicy chicken biryani with regional spices', 320, 0, '00:35:00', 'Available'),
(66, 2, 'Mutton Biryani', 'Traditional spicy mutton biryani', 420, 0, '00:40:00', 'Available'),
(66, 8, 'Ragi Sangati', 'Traditional Andhra ragi ball preparation', 120, 1, '00:25:00', 'Available'),
(66, 22, 'Chicken Kebab', 'Spicy grilled chicken kebabs', 260, 0, '00:25:00', 'Available'),

-- The Belgian Waffle (Restaurant ID 67)
(67, 31, 'Classic Belgian Waffle', 'Crispy waffle with chocolate sauce', 149, 1, '00:15:00', 'Available'),
(67, 31, 'Chocolate Waffle', 'Waffle topped with rich chocolate', 179, 1, '00:15:00', 'Available'),
(67, 31, 'Red Velvet Waffle', 'Soft red velvet waffle with cream', 199, 1, '00:20:00', 'Available'),
(67, 14, 'Chocolate Shake', 'Thick chocolate milkshake', 159, 1, '00:10:00', 'Available');

INSERT INTO menu
(restaurant_id, category_id, item_name, description, price, is_veg, preparation_time, availability)
VALUES
-- Annapurna Restaurant (Restaurant ID 68)
(68, 8, 'Masala Dosa', 'Crispy dosa filled with potato masala', 110, 1, '00:20:00', 'Available'),
(68, 8, 'Idli Sambar', 'Soft idlis served with fresh sambar', 75, 1, '00:15:00', 'Available'),
(68, 8, 'Medu Vada', 'Crispy South Indian lentil fritters', 70, 1, '00:15:00', 'Available'),
(68, 38, 'Poori Bhaji', 'Fluffy pooris served with potato curry', 100, 1, '00:20:00', 'Available'),

-- Hotel Swagath (Restaurant ID 69)
(69, 9, 'Paneer Butter Masala', 'Paneer cooked in creamy tomato gravy', 240, 1, '00:25:00', 'Available'),
(69, 9, 'Butter Naan', 'Soft naan brushed with butter', 55, 1, '00:15:00', 'Available'),
(69, 9, 'Chicken Curry', 'Traditional chicken curry with spices', 280, 0, '00:30:00', 'Available'),
(69, 17, 'North Indian Thali', 'Complete North Indian meal platter', 260, 1, '00:25:00', 'Available');

INSERT INTO menu
(restaurant_id, category_id, item_name, description, price, is_veg, preparation_time, availability)
VALUES
-- Taj Mahal Hotel (Restaurant ID 70)
(70, 8, 'Masala Dosa', 'Crispy dosa filled with potato masala', 120, 1, '00:20:00', 'Available'),
(70, 8, 'Ghee Idli', 'Soft idlis topped with pure ghee', 90, 1, '00:15:00', 'Available'),
(70, 9, 'Paneer Butter Masala', 'Paneer cooked in creamy tomato gravy', 230, 1, '00:25:00', 'Available'),
(70, 9, 'Butter Naan', 'Soft naan brushed with butter', 50, 1, '00:15:00', 'Available'),

-- Cream Bell Cafe (Restaurant ID 71)
(71, 13, 'Vanilla Ice Cream', 'Classic creamy vanilla ice cream', 100, 1, '00:10:00', 'Available'),
(71, 13, 'Chocolate Ice Cream', 'Rich chocolate flavored ice cream', 130, 1, '00:10:00', 'Available'),
(71, 13, 'Strawberry Ice Cream', 'Fresh strawberry flavored ice cream', 120, 1, '00:10:00', 'Available'),
(71, 14, 'Cold Coffee', 'Chilled creamy coffee drink', 140, 1, '00:10:00', 'Available');


INSERT INTO menu
(restaurant_id, category_id, item_name, description, price, is_veg, preparation_time, availability)
VALUES

-- Urban Spice (72)
(72, 9, 'Paneer Butter Masala', 'Paneer in creamy tomato gravy', 240, 1, '00:25:00', 'Available'),
(72, 9, 'Chicken Curry', 'Spicy Indian chicken curry', 280, 0, '00:30:00', 'Available'),
(72, 6, 'Veg Manchurian', 'Crispy vegetable balls in sauce', 160, 1, '00:20:00', 'Available'),
(72, 9, 'Butter Naan', 'Soft naan with butter', 50, 1, '00:15:00', 'Available'),

-- Food Junction (73)
(73, 10, 'Veg Fried Rice', 'Fried rice with fresh vegetables', 150, 1, '00:20:00', 'Available'),
(73, 7, 'Chicken Noodles', 'Stir fried noodles with chicken', 190, 0, '00:25:00', 'Available'),
(73, 3, 'Veg Burger', 'Burger with vegetable patty', 100, 1, '00:15:00', 'Available'),
(73, 1, 'Cheese Pizza', 'Pizza topped with mozzarella cheese', 250, 1, '00:25:00', 'Available'),

-- Spice Garden (74)
(74, 9, 'Dal Tadka', 'Yellow lentils with Indian spices', 150, 1, '00:20:00', 'Available'),
(74, 9, 'Chicken Masala', 'Chicken cooked in spicy gravy', 270, 0, '00:30:00', 'Available'),
(74, 9, 'Paneer Tikka', 'Grilled marinated paneer', 220, 1, '00:20:00', 'Available'),
(74, 17, 'Veg Thali', 'Complete Indian vegetarian meal', 220, 1, '00:25:00', 'Available'),

-- Paradise Restaurant (75)
(75, 2, 'Chicken Dum Biryani', 'Traditional chicken dum biryani', 300, 0, '00:35:00', 'Available'),
(75, 2, 'Mutton Biryani', 'Aromatic mutton biryani', 420, 0, '00:40:00', 'Available'),
(75, 2, 'Veg Biryani', 'Spiced vegetable biryani', 200, 1, '00:25:00', 'Available'),
(75, 6, 'Chicken 65', 'Spicy fried chicken starter', 240, 0, '00:20:00', 'Available'),

-- Pista House (76)
(76, 2, 'Chicken Biryani', 'Hyderabadi chicken biryani', 310, 0, '00:35:00', 'Available'),
(76, 28, 'Haleem', 'Traditional slow cooked haleem', 250, 0, '00:40:00', 'Available'),
(76, 4, 'Double Ka Meetha', 'Traditional bread dessert', 120, 1, '00:15:00', 'Available'),
(76, 6, 'Chicken Kebab', 'Grilled chicken kebabs', 260, 0, '00:25:00', 'Available'),

-- Dominos Pizza (77)
(77, 1, 'Margherita Pizza', 'Classic cheese and tomato pizza', 199, 1, '00:20:00', 'Available'),
(77, 1, 'Farmhouse Pizza', 'Pizza with fresh vegetables', 349, 1, '00:25:00', 'Available'),
(77, 1, 'Chicken Dominator', 'Pizza topped with chicken', 449, 0, '00:30:00', 'Available'),
(77, 1, 'Paneer Pizza', 'Pizza topped with spicy paneer', 299, 1, '00:25:00', 'Available'),

-- KFC (78)
(78, 6, 'Hot Wings', 'Spicy crispy chicken wings', 199, 0, '00:20:00', 'Available'),
(78, 6, 'Chicken Strips', 'Crispy boneless chicken strips', 220, 0, '00:20:00', 'Available'),
(78, 3, 'Chicken Burger', 'Burger with crispy chicken patty', 180, 0, '00:20:00', 'Available'),
(78, 6, 'Popcorn Chicken', 'Bite sized crispy chicken', 150, 0, '00:15:00', 'Available'),

-- Subway (79)
(79, 11, 'Veggie Delite', 'Fresh vegetable sandwich', 180, 1, '00:15:00', 'Available'),
(79, 11, 'Chicken Sandwich', 'Sandwich with grilled chicken', 230, 0, '00:20:00', 'Available'),
(79, 11, 'Paneer Tikka Sub', 'Sub filled with paneer tikka', 220, 1, '00:20:00', 'Available'),
(79, 18, 'Fresh Garden Salad', 'Salad with fresh vegetables', 140, 1, '00:10:00', 'Available'),

-- Cafe Coffee Day (80)
(80, 5, 'Cold Coffee', 'Chilled creamy coffee', 140, 1, '00:10:00', 'Available'),
(80, 5, 'Cappuccino', 'Coffee with steamed milk foam', 120, 1, '00:10:00', 'Available'),
(80, 4, 'Chocolate Brownie', 'Soft chocolate brownie', 110, 1, '00:15:00', 'Available'),
(80, 11, 'Veg Sandwich', 'Grilled vegetable sandwich', 130, 1, '00:15:00', 'Available'),

-- The Grand Trunk Road (81)
(81, 9, 'Dal Makhani', 'Creamy black lentil preparation', 220, 1, '00:30:00', 'Available'),
(81, 9, 'Paneer Lababdar', 'Paneer in rich tomato gravy', 260, 1, '00:25:00', 'Available'),
(81, 9, 'Chicken Tikka', 'Grilled marinated chicken', 300, 0, '00:25:00', 'Available'),
(81, 17, 'North Indian Thali', 'Traditional North Indian meal', 280, 1, '00:30:00', 'Available'),

-- Mehfil Restaurant (82)
(82, 2, 'Chicken Biryani', 'Traditional Hyderabadi biryani', 290, 0, '00:35:00', 'Available'),
(82, 2, 'Mutton Biryani', 'Spicy mutton dum biryani', 400, 0, '00:40:00', 'Available'),
(82, 6, 'Chicken 65', 'Crispy spicy chicken pieces', 240, 0, '00:20:00', 'Available'),
(82, 22, 'Chicken Kebab', 'Grilled chicken with spices', 270, 0, '00:25:00', 'Available'),

-- Varalakshmi Tiffins (83)
(83, 8, 'Ghee Karam Idli', 'Idli topped with ghee and spice powder', 100, 1, '00:15:00', 'Available'),
(83, 8, 'Pesarattu', 'Green gram dosa', 90, 1, '00:20:00', 'Available'),
(83, 8, 'Mysore Bajji', 'Soft fried South Indian snack', 80, 1, '00:15:00', 'Available'),
(83, 38, 'Poori', 'Deep fried wheat bread', 80, 1, '00:15:00', 'Available'),

-- Hotel Sitara (84)
(84, 9, 'Butter Chicken', 'Chicken in creamy tomato gravy', 290, 0, '00:30:00', 'Available'),
(84, 9, 'Paneer Tikka Masala', 'Paneer in spicy gravy', 240, 1, '00:25:00', 'Available'),
(84, 9, 'Butter Naan', 'Soft butter naan', 50, 1, '00:15:00', 'Available'),
(84, 17, 'Special Veg Thali', 'Complete vegetarian meal', 230, 1, '00:25:00', 'Available'),

-- Sweet Magic (85)
(85, 4, 'Gulab Jamun', 'Soft sweet milk dumplings', 80, 1, '00:10:00', 'Available'),
(85, 4, 'Rasmalai', 'Soft paneer sweets in milk', 120, 1, '00:15:00', 'Available'),
(85, 4, 'Chocolate Pastry', 'Chocolate layered pastry', 100, 1, '00:15:00', 'Available'),
(85, 33, 'Chocolate Donut', 'Soft donut with chocolate topping', 90, 1, '00:15:00', 'Available'),

-- The Spicy Venue (86)
(86, 9, 'Chicken Tikka Masala', 'Chicken in spicy creamy gravy', 300, 0, '00:30:00', 'Available'),
(86, 9, 'Paneer Butter Masala', 'Paneer in butter tomato gravy', 240, 1, '00:25:00', 'Available'),
(86, 6, 'Crispy Corn', 'Crispy fried corn with spices', 160, 1, '00:15:00', 'Available'),
(86, 22, 'Mutton Kebab', 'Spiced grilled mutton kebab', 320, 0, '00:30:00', 'Available'),

-- Cafe Niloufer (87)
(87, 5, 'Irani Chai', 'Traditional Hyderabad Irani tea', 40, 1, '00:10:00', 'Available'),
(87, 5, 'Osmania Biscuit', 'Traditional tea time biscuit', 50, 1, '00:10:00', 'Available'),
(87, 5, 'Cold Coffee', 'Chilled coffee with milk', 120, 1, '00:10:00', 'Available'),
(87, 4, 'Plum Cake', 'Soft fruit plum cake', 100, 1, '00:15:00', 'Available'),

-- Dosa Place (88)
(88, 8, 'Plain Dosa', 'Crispy plain South Indian dosa', 80, 1, '00:15:00', 'Available'),
(88, 8, 'Masala Dosa', 'Dosa filled with potato masala', 110, 1, '00:20:00', 'Available'),
(88, 8, 'Onion Dosa', 'Dosa topped with fresh onions', 100, 1, '00:20:00', 'Available'),
(88, 8, 'Ghee Roast Dosa', 'Crispy dosa roasted with ghee', 130, 1, '00:20:00', 'Available'),

-- Sea Inn Restaurant (89)
(89, 16, 'Fish Fry', 'Fish marinated with spices and fried', 280, 0, '00:25:00', 'Available'),
(89, 16, 'Prawn Curry', 'Prawns cooked in spicy gravy', 320, 0, '00:30:00', 'Available'),
(89, 16, 'Fish Biryani', 'Aromatic biryani with fish', 300, 0, '00:35:00', 'Available'),
(89, 16, 'Prawn Fry', 'Crispy spicy fried prawns', 340, 0, '00:25:00', 'Available'),

-- Andhra Spice Kitchen (90)
(90, 8, 'Andhra Chicken Curry', 'Traditional spicy Andhra chicken curry', 280, 0, '00:30:00', 'Available'),
(90, 2, 'Andhra Chicken Biryani', 'Spicy Andhra style chicken biryani', 300, 0, '00:35:00', 'Available'),
(90, 8, 'Gongura Pappu', 'Andhra lentils with gongura leaves', 150, 1, '00:20:00', 'Available'),
(90, 17, 'Andhra Veg Meals', 'Traditional Andhra vegetarian meals', 220, 1, '00:25:00', 'Available'),

-- Bangalore Bistro (91)
(91, 8, 'Masala Dosa', 'Crispy dosa with potato filling', 110, 1, '00:20:00', 'Available'),
(91, 3, 'Veg Burger', 'Burger with fresh vegetable patty', 130, 1, '00:15:00', 'Available'),
(91, 11, 'Grilled Sandwich', 'Grilled sandwich with vegetables', 140, 1, '00:15:00', 'Available'),
(91, 5, 'Cold Coffee', 'Chilled creamy coffee', 120, 1, '00:10:00', 'Available'),

-- Udupi Garden (92)
(92, 8, 'Idli Sambar', 'Soft idlis with hot sambar', 70, 1, '00:15:00', 'Available'),
(92, 8, 'Medu Vada', 'Crispy lentil fritters', 70, 1, '00:15:00', 'Available'),
(92, 8, 'Rava Dosa', 'Crispy semolina dosa', 100, 1, '00:20:00', 'Available'),
(92, 38, 'Pongal', 'Traditional rice and lentil breakfast', 90, 1, '00:20:00', 'Available'),

-- Wok Express (93)
(93, 7, 'Veg Hakka Noodles', 'Stir fried vegetable noodles', 160, 1, '00:20:00', 'Available'),
(93, 7, 'Chicken Fried Rice', 'Fried rice with chicken', 190, 0, '00:25:00', 'Available'),
(93, 7, 'Veg Manchurian', 'Vegetable balls in Chinese sauce', 150, 1, '00:20:00', 'Available'),
(93, 24, 'Schezwan Fried Rice', 'Spicy Schezwan fried rice', 180, 1, '00:20:00', 'Available'),

-- Madras Cafe (94)
(94, 8, 'Idli Sambar', 'Soft idlis with fresh sambar', 70, 1, '00:15:00', 'Available'),
(94, 8, 'Pongal', 'Rice and lentils cooked with spices', 90, 1, '00:20:00', 'Available'),
(94, 8, 'Rava Dosa', 'Crispy semolina dosa', 100, 1, '00:20:00', 'Available'),
(94, 5, 'Filter Coffee', 'Traditional South Indian filter coffee', 40, 1, '00:10:00', 'Available'),

-- Royal Treat (95)
(95, 9, 'Paneer Kadai', 'Paneer cooked with capsicum and spices', 240, 1, '00:25:00', 'Available'),
(95, 9, 'Chicken Curry', 'Indian chicken curry', 280, 0, '00:30:00', 'Available'),
(95, 17, 'Royal Veg Thali', 'Complete vegetarian meal platter', 250, 1, '00:25:00', 'Available'),
(95, 6, 'Hara Bhara Kebab', 'Grilled vegetable patties', 180, 1, '00:20:00', 'Available'),

-- Urban Tadka (96)
(96, 9, 'Dal Fry', 'Yellow lentils with spices', 140, 1, '00:20:00', 'Available'),
(96, 9, 'Chicken Masala', 'Chicken cooked in spicy gravy', 270, 0, '00:30:00', 'Available'),
(96, 9, 'Shahi Paneer', 'Paneer in rich creamy gravy', 250, 1, '00:25:00', 'Available'),
(96, 9, 'Garlic Naan', 'Soft naan topped with garlic', 60, 1, '00:15:00', 'Available'),

-- Food Court (97)
(97, 1, 'Veg Pizza', 'Pizza topped with fresh vegetables', 230, 1, '00:25:00', 'Available'),
(97, 3, 'Chicken Burger', 'Burger with chicken patty', 160, 0, '00:20:00', 'Available'),
(97, 24, 'Veg Fried Rice', 'Fried rice with vegetables', 150, 1, '00:20:00', 'Available'),
(97, 12, 'White Sauce Pasta', 'Pasta in creamy white sauce', 190, 1, '00:25:00', 'Available'),

-- Spice Route (98)
(98, 28, 'Chicken Mughlai', 'Chicken in rich Mughlai gravy', 300, 0, '00:30:00', 'Available'),
(98, 9, 'Paneer Korma', 'Paneer in creamy nut gravy', 250, 1, '00:25:00', 'Available'),
(98, 22, 'Seekh Kebab', 'Spiced grilled meat kebabs', 280, 0, '00:25:00', 'Available'),
(98, 17, 'Special Thali', 'Complete Indian meal platter', 270, 1, '00:30:00', 'Available'),

-- Green Bowl (99)
(99, 18, 'Garden Salad', 'Fresh seasonal vegetable salad', 130, 1, '00:10:00', 'Available'),
(99, 18, 'Corn Salad', 'Fresh salad with sweet corn', 140, 1, '00:10:00', 'Available'),
(99, 18, 'Paneer Salad', 'Healthy salad with paneer cubes', 170, 1, '00:15:00', 'Available'),
(99, 25, 'Vegetable Soup', 'Warm soup with fresh vegetables', 110, 1, '00:15:00', 'Available'),

-- Royal Biryani House (100)
(100, 2, 'Royal Chicken Biryani', 'Special chicken dum biryani', 320, 0, '00:35:00', 'Available'),
(100, 2, 'Mutton Dum Biryani', 'Traditional mutton dum biryani', 420, 0, '00:40:00', 'Available'),
(100, 2, 'Veg Biryani', 'Aromatic vegetable biryani', 200, 1, '00:25:00', 'Available'),
(100, 6, 'Chicken 65', 'Spicy fried chicken starter', 240, 0, '00:20:00', 'Available'),

-- Fresh Feast (101)
(101, 18, 'Fresh Fruit Salad', 'Seasonal fresh fruit salad', 140, 1, '00:10:00', 'Available'),
(101, 37, 'Mixed Fruit Smoothie', 'Smoothie with mixed fruits', 160, 1, '00:10:00', 'Available'),
(101, 11, 'Veg Sandwich', 'Fresh vegetable sandwich', 120, 1, '00:15:00', 'Available'),
(101, 25, 'Tomato Soup', 'Fresh tomato soup', 100, 1, '00:15:00', 'Available'),

-- Royal Dine (102)
(102, 9, 'Paneer Butter Masala', 'Paneer in creamy tomato gravy', 250, 1, '00:25:00', 'Available'),
(102, 9, 'Chicken Handi', 'Chicken cooked in traditional handi gravy', 300, 0, '00:30:00', 'Available'),
(102, 17, 'Royal Veg Thali', 'Complete vegetarian meal', 260, 1, '00:25:00', 'Available'),
(102, 28, 'Mutton Rogan Josh', 'Mutton cooked in aromatic gravy', 380, 0, '00:40:00', 'Available');

-- inserting data into delivery partner table
desc delivery_partners;
alter table delivery_partners modify column email varchar(50);
select *from delivery_partners;

INSERT INTO delivery_partners
(partner_name, phone, email, vehicle_number, vehicle_type,
 license_number, joining_date, city, status)
VALUES
('Arjun Kumar', '9876501101', 'arjun@gmail.com', 1234, 'Bike', 'TS01DL1001', '2025-01-10', 'Hyderabad', 'Available'),
('Ravi Teja', '9876501102', 'raviteja@gmail.com', 2345, 'Bike', 'TS01DL1002', '2025-02-15', 'Hyderabad', 'Busy'),
('Kiran Reddy', '9876501103', 'kiran@gmail.com', 3456, 'Scooter', 'TS01DL1003', '2025-03-20', 'Hyderabad', 'Available'),
('Sandeep Rao', '9876501104', 'sandeep@gmail.com', 4567, 'Bike', 'TS01DL1004', '2025-04-05', 'Hyderabad', 'Offline'),
('Manoj Kumar', '9876501105', 'manoj@gmail.com', 5678, 'Bike', 'TS01DL1005', '2025-04-18', 'Hyderabad', 'Available'),
('Vamsi Krishna', '9876501106', 'vamsi@gmail.com', 6789, 'Scooter', 'TS01DL1006', '2025-05-12', 'Hyderabad', 'Busy'),
('Rahul Sharma', '9876501107', 'rahul@gmail.com', 7890, 'Bike', 'TS01DL1007', '2025-06-08', 'Hyderabad', 'Available'),
('Naveen Babu', '9876501108', 'naveen@gmail.com', 8901, 'Bike', 'TS01DL1008', '2025-07-14', 'Hyderabad', 'On Leave'),
('Praveen Reddy', '9876501109', 'praveen@gmail.com', 9012, 'Scooter', 'TS01DL1009', '2025-08-21', 'Hyderabad', 'Available'),
('Akash Verma', '9876501110', 'akash@gmail.com', 1122, 'Bike', 'TS01DL1010', '2025-09-10', 'Hyderabad', 'Busy'),
('Harish Babu', '9876501111', 'harish@gmail.com', 2233, 'Bike', 'TS01DL1011', '2025-09-25', 'Hyderabad', 'Available'),
('Rakesh Yadav', '9876501112', 'rakesh@gmail.com', 3344, 'Scooter', 'TS01DL1012', '2025-10-05', 'Hyderabad', 'Offline'),
('Pavan Kalyan', '9876501113', 'pavan@gmail.com', 4455, 'Bike', 'TS01DL1013', '2025-10-18', 'Hyderabad', 'Available'),
('Surya Prakash', '9876501114', 'surya@gmail.com', 5566, 'Bike', 'TS01DL1014', '2025-11-02', 'Hyderabad', 'Busy'),
('Mahesh Kumar', '9876501115', 'mahesh@gmail.com', 6677, 'Scooter', 'TS01DL1015', '2025-11-15', 'Hyderabad', 'Available'),
('Tarun Teja', '9876501116', 'tarun@gmail.com', 7788, 'Bike', 'TS01DL1016', '2025-12-01', 'Hyderabad', 'Available'),
('Abhishek Sharma', '9876501117', 'abhishek@gmail.com', 8899, 'Bike', 'TS01DL1017', '2026-01-10', 'Hyderabad', 'Busy'),
('Gowtham Naidu', '9876501118', 'gowtham@gmail.com', 9900, 'Scooter', 'TS01DL1018', '2026-02-05', 'Hyderabad', 'Available'),
('Varun Kumar', '9876501119', 'varun@gmail.com', 1357, 'Bike', 'TS01DL1019', '2026-03-12', 'Hyderabad', 'Offline'),
('Nikhil Rao', '9876501120', 'nikhil@gmail.com', 2468, 'Bike', 'TS01DL1020', '2026-04-20', 'Hyderabad', 'Available');

INSERT INTO delivery_partners
(partner_name, phone, email, vehicle_number, vehicle_type,
 license_number, joining_date, city, status)
VALUES
('Deepak Kumar', '9876501121', 'deepak@gmail.com', 3579, 'Bike', 'TS01DL1021', '2026-05-01', 'Hyderabad', 'Available'),
('Sai Kiran', '9876501122', 'saikiran@gmail.com', 4680, 'Scooter', 'TS01DL1022', '2026-05-05', 'Hyderabad', 'Busy'),
('Chandra Rao', '9876501123', 'chandra@gmail.com', 5791, 'Bike', 'TS01DL1023', '2026-05-10', 'Hyderabad', 'Available'),
('Anil Kumar', '9876501124', 'anil@gmail.com', 6802, 'Bike', 'TS01DL1024', '2026-05-15', 'Hyderabad', 'Offline'),
('Suresh Babu', '9876501125', 'suresh@gmail.com', 7913, 'Scooter', 'TS01DL1025', '2026-05-20', 'Hyderabad', 'Available'),
('Vijay Kumar', '9876501126', 'vijay@gmail.com', 8024, 'Bike', 'TS01DL1026', '2026-05-25', 'Hyderabad', 'Busy'),
('Rohit Das', '9876501127', 'rohit@gmail.com', 9135, 'Bike', 'TS01DL1027', '2026-06-01', 'Hyderabad', 'Available'),
('Karthik Reddy', '9876501128', 'karthik@gmail.com', 1246, 'Scooter', 'TS01DL1028', '2026-06-05', 'Hyderabad', 'On Leave'),
('Madhav Rao', '9876501129', 'madhav@gmail.com', 2357, 'Bike', 'TS01DL1029', '2026-06-10', 'Hyderabad', 'Available'),
('Ajay Sharma', '9876501130', 'ajay@gmail.com', 3468, 'Bike', 'TS01DL1030', '2026-06-15', 'Hyderabad', 'Busy'),
('Lokesh Naidu', '9876501131', 'lokesh@gmail.com', 4579, 'Scooter', 'TS01DL1031', '2026-06-20', 'Hyderabad', 'Available'),
('Ganesh Rao', '9876501132', 'ganesh@gmail.com', 5680, 'Bike', 'TS01DL1032', '2026-06-25', 'Hyderabad', 'Offline'),
('Srinivas Reddy', '9876501133', 'srini@gmail.com', 6791, 'Bike', 'TS01DL1033', '2026-07-01', 'Hyderabad', 'Available'),
('Dinesh Kumar', '9876501134', 'dinesh@gmail.com', 7802, 'Scooter', 'TS01DL1034', '2026-07-05', 'Hyderabad', 'Busy'),
('Ramesh Babu', '9876501135', 'ramesh@gmail.com', 8913, 'Bike', 'TS01DL1035', '2026-07-10', 'Hyderabad', 'Available'),
('Prakash Rao', '9876501136', 'prakash@gmail.com', 9024, 'Bike', 'TS01DL1036', '2026-07-15', 'Hyderabad', 'Available'),
('Naveen Teja', '9876501137', 'naveen.teja@gmail.com', 1135, 'Scooter', 'TS01DL1037', '2026-07-20', 'Hyderabad', 'Offline'),
('Bharath Kumar', '9876501138', 'bharath@gmail.com', 2246, 'Bike', 'TS01DL1038', '2026-07-25', 'Hyderabad', 'Available'),
('Raghu Varma', '9876501139', 'raghu@gmail.com', 3357, 'Bike', 'TS01DL1039', '2026-08-01', 'Hyderabad', 'Busy'),
('Mohan Krishna', '9876501140', 'mohan@gmail.com', 4468, 'Scooter', 'TS01DL1040', '2026-08-05', 'Hyderabad', 'Available'),
('Sanjay Reddy', '9876501141', 'sanjay@gmail.com', 5579, 'Bike', 'TS01DL1041', '2026-08-10', 'Hyderabad', 'Available'),
('Ravi Shankar', '9876501142', 'ravi@gmail.com', 6680, 'Bike', 'TS01DL1042', '2026-08-15', 'Hyderabad', 'On Leave'),
('Varun Teja', '9876501143', 'varun.teja@gmail.com', 7791, 'Scooter', 'TS01DL1043', '2026-08-20', 'Hyderabad', 'Available'),
('Sathish Kumar', '9876501144', 'sathish@gmail.com', 8802, 'Bike', 'TS01DL1044', '2026-08-25', 'Hyderabad', 'Busy'),
('Hari Krishna', '9876501145', 'hari@gmail.com', 9913, 'Bike', 'TS01DL1045', '2026-09-01', 'Hyderabad', 'Available'),
('Murali Naidu', '9876501146', 'murali@gmail.com', 1024, 'Scooter', 'TS01DL1046', '2026-09-05', 'Hyderabad', 'Offline'),
('Vishal Sharma', '9876501147', 'vishal@gmail.com', 2135, 'Bike', 'TS01DL1047', '2026-09-10', 'Hyderabad', 'Available'),
('Sumanth Rao', '9876501148', 'sumanth@gmail.com', 3246, 'Bike', 'TS01DL1048', '2026-09-15', 'Hyderabad', 'Busy');

-- into orders table 

INSERT INTO Orders
(customer_id, restaurant_id, delivery_partner_id,
 total_amount, delivery_charge, discount, tax,
 final_amount, order_status, payment_status)
VALUES
(1, 1, 1, 249.00, 40.00, 0.00, 12.00, 301.00, 'Delivered', 'Paid'),
(2, 2, 2, 299.00, 30.00, 20.00, 15.00, 324.00, 'Delivered', 'Paid'),
(3, 57, 3, 450.00, 40.00, 50.00, 20.00, 460.00, 'Delivered', 'Paid'),
(4, 58, 4, 350.00, 30.00, 0.00, 18.00, 398.00, 'Preparing', 'Paid'),
(55, 59, 5, 520.00, 40.00, 30.00, 25.00, 555.00, 'Out for Delivery', 'Paid'),
(56, 60, 6, 699.00, 50.00, 100.00, 30.00, 679.00, 'Delivered', 'Paid'),
(57, 61, 7, 299.00, 30.00, 20.00, 15.00, 324.00, 'Pending', 'Pending'),
(58, 62, 8, 450.00, 40.00, 0.00, 22.00, 512.00, 'Preparing', 'Paid'),
(59, 63, 9, 280.00, 30.00, 10.00, 14.00, 314.00, 'Delivered', 'Paid'),
(60, 64, 10, 199.00, 25.00, 0.00, 10.00, 234.00, 'Cancelled', 'Failed'),
(61, 65, 11, 850.00, 50.00, 100.00, 40.00, 840.00, 'Delivered', 'Paid'),
(62, 66, 12, 399.00, 35.00, 50.00, 18.00, 402.00, 'Out for Delivery', 'Paid'),
(63, 67, 13, 250.00, 30.00, 0.00, 12.00, 292.00, 'Pending', 'Pending'),
(64, 68, 14, 550.00, 40.00, 50.00, 25.00, 565.00, 'Preparing', 'Paid'),
(65, 69, 15, 320.00, 30.00, 20.00, 16.00, 346.00, 'Delivered', 'Paid'),
(66, 70, 16, 750.00, 50.00, 100.00, 35.00, 735.00, 'Delivered', 'Paid'),
(67, 71, 17, 180.00, 25.00, 0.00, 9.00, 214.00, 'Cancelled', 'Failed'),
(68, 72, 18, 420.00, 35.00, 30.00, 20.00, 445.00, 'Out for Delivery', 'Paid'),
(69, 73, 19, 600.00, 40.00, 50.00, 28.00, 618.00, 'Delivered', 'Paid'),
(70, 74, 20, 350.00, 30.00, 25.00, 17.00, 372.00, 'Pending', 'Pending');

INSERT INTO Orders
(customer_id, restaurant_id, delivery_partner_id,
 total_amount, delivery_charge, discount, tax,
 final_amount, order_status, payment_status)
VALUES
(71, 75, 49, 450.00, 40.00, 20.00, 22.00, 492.00, 'Delivered', 'Paid'),
(72, 76, 50, 320.00, 30.00, 0.00, 16.00, 366.00, 'Delivered', 'Paid'),
(73, 77, 51, 599.00, 50.00, 50.00, 28.00, 627.00, 'Preparing', 'Paid'),
(74, 78, 52, 280.00, 30.00, 10.00, 14.00, 314.00, 'Out for Delivery', 'Paid'),
(75, 79, 53, 390.00, 35.00, 20.00, 18.00, 423.00, 'Delivered', 'Paid'),
(76, 80, 54, 220.00, 25.00, 0.00, 11.00, 256.00, 'Pending', 'Pending'),
(77, 81, 55, 750.00, 50.00, 100.00, 35.00, 735.00, 'Delivered', 'Paid'),
(78, 82, 56, 480.00, 40.00, 30.00, 24.00, 514.00, 'Preparing', 'Paid'),
(79, 83, 57, 250.00, 30.00, 0.00, 12.00, 292.00, 'Delivered', 'Paid'),
(80, 84, 58, 560.00, 40.00, 50.00, 26.00, 576.00, 'Out for Delivery', 'Paid'),
(81, 85, 59, 180.00, 25.00, 10.00, 9.00, 204.00, 'Cancelled', 'Failed'),
(82, 86, 60, 650.00, 45.00, 50.00, 30.00, 675.00, 'Delivered', 'Paid'),
(83, 87, 61, 300.00, 30.00, 0.00, 15.00, 345.00, 'Pending', 'Pending'),
(84, 88, 62, 420.00, 35.00, 25.00, 20.00, 450.00, 'Delivered', 'Paid'),
(85, 89, 63, 800.00, 50.00, 100.00, 38.00, 788.00, 'Preparing', 'Paid'),
(86, 90, 64, 350.00, 30.00, 20.00, 17.00, 377.00, 'Out for Delivery', 'Paid'),
(87, 91, 65, 270.00, 30.00, 0.00, 13.00, 313.00, 'Delivered', 'Paid'),
(88, 92, 66, 490.00, 40.00, 40.00, 23.00, 513.00, 'Delivered', 'Paid'),
(89, 93, 67, 620.00, 45.00, 50.00, 29.00, 644.00, 'Pending', 'Pending'),
(90, 94, 68, 230.00, 25.00, 0.00, 11.00, 266.00, 'Delivered', 'Paid'),
(91, 95, 69, 540.00, 40.00, 30.00, 26.00, 576.00, 'Preparing', 'Paid'),
(92, 96, 70, 390.00, 35.00, 20.00, 18.00, 423.00, 'Cancelled', 'Failed'),
(93, 97, 71, 700.00, 50.00, 100.00, 33.00, 683.00, 'Delivered', 'Paid'),
(94, 98, 72, 310.00, 30.00, 10.00, 15.00, 345.00, 'Out for Delivery', 'Paid'),
(95, 99, 73, 460.00, 40.00, 30.00, 22.00, 492.00, 'Delivered', 'Paid'),
(96, 100, 74, 580.00, 45.00, 50.00, 27.00, 602.00, 'Pending', 'Pending'),
(97, 101, 75, 260.00, 30.00, 0.00, 13.00, 303.00, 'Delivered', 'Paid'),
(98, 102, 76, 900.00, 50.00, 100.00, 42.00, 892.00, 'Delivered', 'Paid');

DESC Ordered_items;
ALTER TABLE Ordered_items
MODIFY quantity TINYINT NOT NULL;
ALTER TABLE Ordered_items
ADD CONSTRAINT chk_quantity CHECK (quantity >= 1);
SELECT menu_id, restaurant_id, item_name, price
FROM menu
ORDER BY menu_id;
-- inserting into ordered items

INSERT INTO Ordered_items
(order_id, menu_id, quantity, item_price)
VALUES
(1, 5, 1, 249.00),
(2, 45, 1, 299.00),
(3, 49, 2, 320.00),
(4, 53, 2, 80.00),
(5, 57, 1, 300.00),
(6, 61, 2, 229.00),
(7, 66, 2, 149.00),
(8, 69, 2, 150.00),
(9, 73, 1, 250.00),
(10, 77, 2, 90.00),
(11, 81, 2, 350.00),
(12, 85, 1, 320.00),
(13, 89, 2, 149.00),
(14, 93, 2, 110.00),
(15, 97, 1, 240.00),
(16, 101, 2, 120.00),
(17, 105, 1, 100.00),
(18, 109, 2, 240.00),
(19, 113, 2, 150.00),
(20, 117, 1, 150.00),
(21, 121, 2, 300.00),
(22, 125, 1, 310.00),
(23, 129, 2, 199.00),
(24, 133, 2, 199.00),
(25, 137, 1, 180.00),
(26, 141, 2, 140.00),
(27, 145, 2, 220.00),
(28, 149, 1, 290.00),
(29, 153, 2, 100.00),
(30, 157, 1, 290.00),
(31, 161, 2, 80.00),
(32, 165, 1, 300.00),
(33, 169, 2, 40.00),
(34, 173, 2, 80.00),
(35, 177, 1, 280.00),
(36, 181, 2, 280.00),
(37, 185, 2, 110.00),
(38, 189, 2, 70.00),
(39, 193, 1, 160.00),
(40, 197, 2, 70.00),
(41, 201, 1, 240.00),
(42, 205, 2, 140.00),
(43, 209, 2, 230.00),
(44, 213, 1, 300.00),
(45, 217, 2, 130.00),
(46, 221, 1, 320.00),
(47, 225, 2, 140.00),
(48, 229, 1, 250.00);

-- insert into payments

INSERT INTO Payments
(order_id, payment_method, transaction_id, amount, payment_status)
VALUES
(1, 'UPI', 'TXN10001', 301.00, 'Success'),
(2, 'Credit Card', 'TXN10002', 324.00, 'Success'),
(3, 'Debit Card', 'TXN10003', 460.00, 'Success'),
(4, 'UPI', 'TXN10004', 398.00, 'Success'),
(5, 'Cash', 'TXN10005', 555.00, 'Success'),
(6, 'Wallet', 'TXN10006', 679.00, 'Success'),
(7, 'UPI', 'TXN10007', 324.00, 'Pending'),
(8, 'Credit Card', 'TXN10008', 512.00, 'Success'),
(9, 'Debit Card', 'TXN10009', 314.00, 'Success'),
(10, 'UPI', 'TXN10010', 234.00, 'Failed'),
(11, 'Credit Card', 'TXN10011', 840.00, 'Success'),
(12, 'Wallet', 'TXN10012', 402.00, 'Success'),
(13, 'UPI', 'TXN10013', 292.00, 'Pending'),
(14, 'Debit Card', 'TXN10014', 565.00, 'Success'),
(15, 'Cash', 'TXN10015', 346.00, 'Success'),
(16, 'Credit Card', 'TXN10016', 735.00, 'Success'),
(17, 'UPI', 'TXN10017', 214.00, 'Failed'),
(18, 'Wallet', 'TXN10018', 445.00, 'Success'),
(19, 'Debit Card', 'TXN10019', 618.00, 'Success'),
(20, 'UPI', 'TXN10020', 372.00, 'Pending'),
(21, 'UPI', 'TXN10021', 492.00, 'Success'),
(22, 'Credit Card', 'TXN10022', 366.00, 'Success'),
(23, 'Debit Card', 'TXN10023', 627.00, 'Success'),
(24, 'UPI', 'TXN10024', 314.00, 'Success'),
(25, 'Wallet', 'TXN10025', 423.00, 'Success'),
(26, 'Cash', 'TXN10026', 256.00, 'Success'),
(27, 'Credit Card', 'TXN10027', 735.00, 'Success'),
(28, 'UPI', 'TXN10028', 514.00, 'Success'),
(29, 'Debit Card', 'TXN10029', 292.00, 'Success'),
(30, 'Wallet', 'TXN10030', 576.00, 'Success'),
(31, 'UPI', 'TXN10031', 204.00, 'Failed'),
(32, 'Credit Card', 'TXN10032', 675.00, 'Success'),
(33, 'Cash', 'TXN10033', 345.00, 'Pending'),
(34, 'UPI', 'TXN10034', 450.00, 'Success'),
(35, 'Debit Card', 'TXN10035', 788.00, 'Success'),
(36, 'Wallet', 'TXN10036', 377.00, 'Success'),
(37, 'UPI', 'TXN10037', 313.00, 'Success'),
(38, 'Cash', 'TXN10038', 513.00, 'Success'),
(39, 'Credit Card', 'TXN10039', 644.00, 'Pending'),
(40, 'UPI', 'TXN10040', 266.00, 'Success'),
(41, 'Debit Card', 'TXN10041', 576.00, 'Success'),
(42, 'Wallet', 'TXN10042', 423.00, 'Failed'),
(43, 'Credit Card', 'TXN10043', 683.00, 'Success'),
(44, 'UPI', 'TXN10044', 345.00, 'Success'),
(45, 'Cash', 'TXN10045', 492.00, 'Success'),
(46, 'Debit Card', 'TXN10046', 602.00, 'Pending'),
(47, 'Wallet', 'TXN10047', 303.00, 'Success'),
(48, 'UPI', 'TXN10048', 892.00, 'Success');

ALTER TABLE Payments
MODIFY payment_method
ENUM('Cash', 'UPI', 'Debit Card', 'Credit Card', 'Wallet');

-- inserting data into ratings table 
INSERT INTO Ratings
(customer_id, restaurant_id, order_id, rating, review)
VALUES
(1, 1, 1, 4.5, 'Excellent food and quick delivery'),
(2, 2, 2, 5.0, 'Delicious biryani and good service'),
(3, 57, 3, 4.0, 'Good taste and quality'),
(4, 58, 4, 4.5, 'Fresh food and nice experience'),
(55, 59, 5, 5.0, 'Amazing food and great packaging'),
(56, 60, 6, 4.0, 'Pizza was tasty and delicious'),
(57, 61, 7, 3.5, 'Food was good but delivery was slow'),
(58, 62, 8, 4.5, 'Loved the desserts'),
(59, 63, 9, 5.0, 'Authentic taste and great quality'),
(60, 64, 10, 3.5, 'Average experience'),
(61, 65, 11, 4.5, 'Good food and friendly service'),
(62, 66, 12, 4.0, 'Spicy and delicious food'),
(63, 67, 13, 4.5, 'Waffles were fresh and tasty'),
(64, 68, 14, 5.0, 'Excellent quality and taste'),
(65, 69, 15, 4.0, 'Good food at a reasonable price'),
(66, 70, 16, 4.5, 'Enjoyed the meal'),
(67, 71, 17, 3.5, 'Could improve the food quality'),
(68, 72, 18, 4.0, 'Nice taste and good quantity'),
(69, 73, 19, 5.0, 'Wonderful dining experience'),
(70, 74, 20, 4.0, 'Fresh and tasty food'),

(71, 75, 21, 4.5, 'Great food and timely delivery'),
(72, 76, 22, 4.0, 'Good taste and portion size'),
(73, 77, 23, 5.0, 'Excellent pizza and service'),
(74, 78, 24, 4.5, 'Very tasty and well packed'),
(75, 79, 25, 4.0, 'Fresh ingredients and good taste'),
(76, 80, 26, 3.5, 'Average food and service'),
(77, 81, 27, 5.0, 'Fantastic food and ambience'),
(78, 82, 28, 4.5, 'Delicious food and quick service'),
(79, 83, 29, 4.0, 'Good traditional food'),
(80, 84, 30, 4.5, 'Loved the food quality'),
(81, 85, 31, 3.5, 'Food was okay'),
(82, 86, 32, 5.0, 'Excellent taste and quantity'),
(83, 87, 33, 4.0, 'Nice tea and snacks'),
(84, 88, 34, 4.5, 'Crispy dosa and tasty chutney'),
(85, 89, 35, 4.0, 'Good seafood and fresh taste'),
(86, 90, 36, 4.5, 'Enjoyed the Andhra meals'),
(87, 91, 37, 5.0, 'Excellent food and service'),
(88, 92, 38, 4.0, 'Good quality and reasonable price'),
(89, 93, 39, 3.5, 'Food was good but service was slow'),
(90, 94, 40, 4.5, 'Nice food and pleasant experience'),
(91, 95, 41, 4.0, 'Tasty food and good portions'),
(92, 96, 42, 3.5, 'Average experience'),
(93, 97, 43, 5.0, 'Excellent food and quick service'),
(94, 98, 44, 4.5, 'Fresh food and good packaging'),
(95, 99, 45, 4.0, 'Healthy and tasty food'),
(96, 100, 46, 4.5, 'Good food and timely delivery'),
(97, 101, 47, 5.0, 'Amazing food and great quality'),
(98, 102, 48, 4.5, 'Wonderful experience');






