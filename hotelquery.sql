create database hotelbookingdatabase;
use hotelbookingdatabase;

create table customers (customer_id int primary key , customer_name varchar(50) , phone varchar(50) ,place varchar(20));
insert into customers values 
(1,"Chinmay","8521479632","Shamirpet"),
(2,"Shreya","9632587412","Karimnagar"),
(3,"Reema","9573251425","Gatkesar"),
(4,"Yashraj","7412589632","Kokapet"),
(5,"Lokesh","7412589632","Gachibowli");
select * from customers;

create table hotelrooms(room_id int primary key, room_no varchar(20), room_type varchar(10) ,amount int, room_status varchar(20));
INSERT INTO `hotelbookingdatabase`.`hotelrooms` (`room_id`, `room_no`, `room_type`, `amount`, `room_status`) VALUES ('101', '101', 'single bed', '1000', 'Booked');
INSERT INTO `hotelbookingdatabase`.`hotelrooms` (`room_id`, `room_no`, `room_type`, `amount`, `room_status`) VALUES ('102', '102', 'double bed', '2000', 'Available');
INSERT INTO `hotelbookingdatabase`.`hotelrooms` (`room_id`, `room_no`, `room_type`, `amount`, `room_status`) VALUES ('103', '103', 'triple bed', '3000', 'Available');
select *from hotelrooms;

create table hotelbookings(booking_id int primary key, customer_id int ,room_id int, checkin date ,checkout date ,
foreign key (customer_id) references customers(customer_id),
foreign key (room_id) references hotelrooms(room_id) );
INSERT INTO `hotelbookingdatabase`.`hotelbookings` (`booking_id`, `customer_id`, `room_id`, `checkin`, `checkout`) VALUES ('1', '1', '101', '2026-07-12', '2026-07-13');
INSERT INTO `hotelbookingdatabase`.`hotelbookings` (`booking_id`, `customer_id`, `room_id`, `checkin`, `checkout`) VALUES ('2', '2', '102', '2026-07-13', '2026-07-14');
INSERT INTO `hotelbookingdatabase`.`hotelbookings` (`booking_id`, `customer_id`, `room_id`, `checkin`, `checkout`) VALUES ('3', '3', '103', '2026-07-23', '2026-07-24');
select * from hotelbookings;

create table payments(payment_id int primary key, booking_id int ,payment_date date , amount decimal(8,2), payment_status varchar(20),
foreign key (booking_id) references hotelbookings(booking_id));
select * from payments;

select customers.customer_name, hotelrooms.room_no, hotelrooms.room_type, hotelbookings.checkin, hotelbookings.checkout from customers
join hotelbookings on customers.customer_id=hotelbookings.customer_id
join hotelrooms on hotelrooms.room_id=hotelbookings.room_id;

select * from hotelrooms where room_status = "Available";
