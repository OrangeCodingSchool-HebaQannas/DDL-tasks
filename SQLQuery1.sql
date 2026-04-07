CREATE DATABASE OnlineStore;

use OnlineStore;

create table Users(
userID int primary key,
userName varchar (50),
);


alter table Users add email varchar(255) unique;

create table Products(
productID int primary key,
productName varchar(100),
productPrice decimal(10,2) not null
);

create table Orders(
orderID int primary key,
userID int not null,
constraint fkOrdersUsers foreign key (userId) references Users(userID),
orderDate datetime
);

alter table Orders add constraint dfOrderDate default getdate() for orderDate;

create table orderProducts(
orderID int not null,
productID int not null,
quantity int,
constraint pkOrderProducts primary key (orderID, productID),
constraint fkOP_prders foreign key (orderID) references Orders(orderID),
constraint fkOP_orders foreign key (productID) references Products(productID)
);

create table catigories(
id int primary key,
name varchar(100)
);

alter table Products add categoryID int;
alter table Products add foreign key (categoryID) references catigories(id);

create table employee(
id int primary key,
name varchar(100),
managerID int,
constraint fk_emp_manager foreign key (managerID) references employee(id)
);

alter table Users add phone varchar(20);
alter table Users drop column phone;

alter table Users alter column userName varchar(300);

create table customers(
id int primary key,
customerName varchar(100) not null,
customerPhone varchar(10)
);

create table payments(
id int primary key,
orderID int not null,
amount decimal(10,2),
constraint fk_payments_orders foreign key(orderID) references orders(orderID)
);

create table students(
id int primary key,
name varchar(100) not null
);

create table courses(
id int primary key,
title varchar(30)
);

create table enroll(
studentID int not null,
courseID int not null,
constraint pk_enroll primary key(studentID, courseID),
constraint fr_enroll_student foreign key (studentID) references students(id),
constraint fk_enroll_course foreign key (courseID) references courses(id)
);

create table logs(
id int primary key,
logMessage text,
createdAt datetime default getdate()
);

truncate table logs;

alter table logs drop column createdAt;

drop table logs;

create table example(
id int primary key identity(1,1),
info varchar(100)
);

create table example2(
reqCol varchar(100) not null,
optCol varchar(100)
);

create table books(
id int primary key,
title varchar(200),
price decimal(10,2)
);

create table authors(
id int primary key,
name varchar(130),
);

alter table books add authorID int constraint fk_books_author foreign key references authors(id);

create table IDs(
id int primary key
);

create table example3(
numberCol int,
textCol varchar(50),
dateCol date
);

create table example4(
id int primary key,
email varchar(120)
);

alter table example4 add constraint uq_email unique (email);


