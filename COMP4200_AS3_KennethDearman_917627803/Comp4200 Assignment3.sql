CREATE DATABASE vehicalRental;

CREATE TABLE vehicle_Maintenance_Fee (
	vehicle_maintenance_fee_id INT AUTO_INCREMENT PRIMARY KEY,
	maintenance_type ENUM('Car Maintenance', 'Truck Maintenance', 'Van Maintenance', 'Special Maintenance', 'Full Clean Maintenance') NOT NULL,
    maintenance_cost DECIMAL(5, 2) NOT NULL);
    
INSERT INTO vehicle_Maintenance_Fee  (maintenance_type, maintenance_cost)
	VALUES ('Car Maintenance', 25.00);
    
INSERT INTO vehicle_Maintenance_Fee  (maintenance_type, maintenance_cost)
	VALUES ('Truck Maintenance', 35.00);
    
INSERT INTO vehicle_Maintenance_Fee  (maintenance_type, maintenance_cost)
	VALUES ('Van Maintenance', 45.00);
    
INSERT INTO vehicle_Maintenance_Fee  (maintenance_type, maintenance_cost)
	VALUES ('Special Maintenance', 50.00);
    
INSERT INTO vehicle_Maintenance_Fee  (maintenance_type, maintenance_cost)
	VALUES ('Full Clean Maintenance', 100.00);
    
select * from vehicle_maintenance_fee;

CREATE TABLE Manufacturer (
	manufacturer_id INT AUTO_INCREMENT PRIMARY KEY,
    brand VARCHAR(50) NOT NULL,
    vehicle_type ENUM('Car', 'Truck', 'Van', 'Luxury', 'Off Road') NOT NULL,
    model VARCHAR(50) NOT NULL);
    
INSERT INTO Manufacturer (brand, vehicle_type, model)
	VALUES ('Ford', 'Car', 'cs3501');
    
INSERT INTO Manufacturer (brand, vehicle_type, model)
	VALUES ('Honda', 'Van', 'vsw250');
    
INSERT INTO Manufacturer (brand, vehicle_type, model)
	VALUES ('Toyota', 'Truck', 'tokoma 05');

INSERT INTO Manufacturer (brand, vehicle_type, model)
	VALUES ('Mercedes', 'Luxury', 'p950');
    
INSERT INTO Manufacturer (brand, vehicle_type, model)
	VALUES ('John Deer', 'Off Road', 'k1250');
    
CREATE TABLE Vehicle (
	vehicle_id INT AUTO_INCREMENT PRIMARY KEY,
    price_per_day DECIMAL(5, 2) NOT NULL,
    availability BIT(1) NOT NULL,
    vehicle_maintenance_fee INT NOT NULL,
    manufacturer INT NOT NULL,
    FOREIGN KEY (vehicle_maintenance_fee) REFERENCES vehicle_maintenance_fee(vehicle_maintenance_fee_id),
    FOREIGN KEY (manufacturer) REFERENCES manufacturer(manufacturer_id));
    
INSERT INTO Vehicle (price_per_day, availability, vehicle_maintenance_fee, manufacturer)
	VALUES(100.00, 1, 1, 1),
    (200.00, 0, 3, 2),
    (250.00, 0, 2, 3),
    (150.00, 1, 5, 5),
    (350.00, 1, 4, 4);
    
CREATE TABLE Position (
	position_id INT AUTO_INCREMENT PRIMARY KEY,
    position_title ENUM('Mechanic', 'Staff', 'Manager', 'Salesman', 'Maintenance'),
    salary DECIMAL(10, 2));
    
INSERT INTO position (position_title, salary)
	VALUES('Mechanic', 90000.00),
    ('Staff', 55000.00),
    ('Salesman', 60000.00),
    ('Maintenance', 45000.00),
    ('Manager', 100000.00);
    
CREATE TABLE Employee (
	employee_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    dob DATE NOT NULL,
    phone_number VARCHAR(12) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    address VARCHAR(100) NOT NULL,
    position INT NOT NULL,
    foreign key (position) REFERENCES Position (position_id));
    
INSERT INTO Employee (first_name, last_name, dob, phone_number, email, address, position)
	VALUES('Sally', 'Jackson', '2002-03-15', '404-677-0901', 'sallyJ@gmail.com', '334 Street', 2),
    ('Percy', 'Jackson', '2007-03-15', '404-898-0221', 'PercyJ@gmail.com', '334 Street', 1),
    ('Kenny', 'Smith', '1995-12-26', '404-123-0133', 'kennyD@gmail.com', '654 Seasonal ST', 3),
    ('Joe', 'Bart', '2000-05-11', '770-949-0901', 'joeB@gmail.com', '12 Rosemead Way', 4),
    ('Peter', 'Johnson', '1985-08-15', '770-124-9986', 'peterJ@gmail.com', '338 Luxury ST', 5);
    
CREATE TABLE Customer (
	customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    dob DATE NOT NULL,
    phone_number VARCHAR(12) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(3) NOT NULL,
    zip_code VARCHAR(5) NOT NULL,
    address VARCHAR(100) NOT NULL,
    driver_license_number VARCHAR(18) NOT NULL UNIQUE);
    
    INSERT INTO Customer (first_name, last_name, dob, phone_number, email, city, state, zip_code, address, driver_license_number)
		VALUES('Job', 'Brad', '1990-01-21', '404-999-0909', 'jobB@gmail.com', 'Boston', 'MA', '32123', 'Boston Drive', 'NBA12780PMBTAQW'),
        ('Jinx', 'Toon', '2004-01-09', '404-345-0988', 'jinxT@gmail.com', 'Washington', 'WA', '99955', 'Crimston Rock', 'WNBA23GOAT6789P'),
        ('Rob', 'Baratheon', '1995-01-11', '770-969-1909', 'robB@nbc.com', 'Lightning Cove', 'TX', '11123', 'Cove rd', 'PG122780PGHBTAQW'),
        ('John', 'Snow', '1980-11-20', '404-349-1234', 'johnS@gmail.com', 'Atlanta', 'GA', '12890', '1212 Rose Street', '88TYPS00PMBTAPO'),
        ('Sansa', 'Stark', '1990-01-21', '770-347-0929', 'sansaS@gmail.com', 'Jacksonville', 'FL', '00981', 'Winter Wall Street', 'PLKJ23MNX98P1LA');
        
	CREATE TABLE Rental (
		rental_id INT AUTO_INCREMENT PRIMARY KEY,
        rental_startDate DATE NOT NULL,
        rental_endDate DATE NOT NULL,
        estimated_total DECIMAL(10, 2) NOT NULL,
        vehicle INT NOT NULL,
        customer INT NOT NULL,
        employee INT NOT NULL,
        FOREIGN KEY (vehicle) REFERENCES vehicle(vehicle_id),
        FOREIGN KEY (customer) REFERENCES customer(customer_id),
        FOREIGN KEY (employee) REFERENCES employee(employee_id));
        
        INSERT INTO Rental (rental_startDate, rental_endDate, estimated_total, vehicle, customer, employee)
			VALUES('2024-01-01', '2024-01-03', 325.00, 1, 2, 1),
            ('2025-01-01', '2025-01-02', 225.00, 1, 2, 1),
            ('2025-01-06', '2024-01-08', 550.00, 4, 5, 3),
            ('2025-01-19', '2024-01-21', 125.00, 2, 2, 1),
            ('2025-02-05', '2024-02-06', 1800.00, 5, 2, 3);
            
       CREATE TABLE returnFees( 
			return_fee_id INT AUTO_INCREMENT PRIMARY KEY,
            fee_type ENUM('Damaged', 'Slightly Late', 'Late', 'Very Late', 'Late and Damaged'),
            fee_cost DECIMAL(10, 2) NOT NULL);
            
		INSERT INTO returnFees (fee_type, fee_cost)
			VALUES('Damaged', 250.00),
            ('Slightly Late', 25.00),
            ('Late', 50.00),
            ('Very Late', 100.00),
            ('Late and Damaged', 500.00);
            
		CREATE TABLE rentalReturns( 
			return_id INT AUTO_INCREMENT PRIMARY KEY,
            total_after_return DECIMAL(10, 2),
            return_fee INT,
            rental INT NOT NULL,
            FOREIGN KEY (return_fee) REFERENCES returnfees(return_fee_id),
            FOREIGN KEY (rental) REFERENCES rental(rental_id));
            
		INSERT INTO rentalreturns (total_after_return, return_fee, rental)
			VALUES('325.00', NULL, 1),
            ('225.00', NULL, 2),
            ('650.00', 4, 3),
            ('375.00', 1, 4),
            ('1825.00', 2, 5);
		
        UPDATE rental SET rental_endDate='2025-01-08' where rental_id=3;
        UPDATE vehicle SET availability=1 where vehicle_id=3;
        
        SELECT * FROM vehicle where price_per_day > 200.00;
        SELECT * FROM rental where rental_startDate <= '2025-01-05' AND rental_endDate >= '2024-01-01';
        SELECT * FROM position where salary >= 60000.00;
        SELECT * FROM rentalreturns where return_fee is NULL;
        
        select * from vehicle where vehicle_id=3;
        select * from rental where rental_id=3;
		SELECT * FROM rentalreturns;
        select * from rental;
        SELECT * FROM returnFees;
        SELECT * FROM rentalreturns;
        SELECT * FROM Vehicle;
        select * from vehicle_maintenance_fee;
        select * from customer;
        Select * from position;
        select * from employee;
        
        -- Assignment 2  
        select * from vehicle;
        select * from manufacturer;
        Create table corporateCustomer (
			corporate_customer_id INT AUTO_INCREMENT PRIMARY KEY,
            corporation_name VARCHAR(100) NOT NULL,
            corporate_discount DECIMAL(4,2));
            
		select * from corporateCustomer;
            
		Alter table Customer
        Add column corporate_customer_id int, 
        Add foreign key (corporate_customer_id)
        references corporateCustomer (corporate_customer_id);
        
        Alter table Customer
        Add column sex varchar(10) not null
        after last_name;
        
        update Customer set sex='male' where customer_id in (1, 3, 4); 
        update Customer set sex='female' where customer_id in (2, 5);
        
        select * from customer;
        
        insert into corporatecustomer(corporation_name, corporate_discount)
			values('Osborn Inc.', 0.15),
            ('Monsters Inc.', 0.10),
            ('HBO Max', null),
            ('Baratheon Tmp', 0.25),
            ('Disney', null);
            
		select * from corporatecustomer;
        
        insert into customer(first_name, last_name, sex, dob, phone_number, email, city, state, zip_code, address, driver_license_number, corporate_customer_id)
			values('Kenny', 'Dearman', 'male', '2004-01-09', '404-979-0091', 'kennyd@gmail.com', 'Douglasville', 'GA', '30134', '3467 Stone Wall', 'JKK12780PMBGOAT', 1),
            ('Kelly', 'Dearman', 'female', '2004-01-09', '404-999-9971', 'kellyd@gmail.com', 'Marriatta', 'GA', '33445', 'Sturdy Street', 'LSKOPKJGH532NVF', 2),
            ('Tristan', 'Duncan', 'male', '2004-01-09', '818-993-3391', 'tristand@gmail.com', 'Washington', 'WA', '00987', 'Sea Shore', 'JKK12BUBBLE4356', 3),
            ('Catylin', 'Mash', 'female', '2000-02-11', '404-867-8882', 'Catylinm@gmail.com', 'Houston', 'TX', '88774', 'Big Blue House', 'PPL179LJHMBGOAT', 4),
            ('William', 'Tarlly', 'male', '1998-01-21', '770-001-0091', 'williamT@gmail.com', 'New York', 'NY', '12248', 'New Lampshire', 'PLSWE566PMBGOAT', 5);
		
        select * from customer;
        select * from vehicle;
        select * from manufacturer;
        select * from rental;
        
        insert into rental(rental_startDate, rental_endDate, estimated_total, vehicle, customer, employee)
			values('2024-05-01', '2024-05-04', 595.00, 4, 6, 1),
            ('2024-11-10', '2024-11-13', 1450.00, 5, 10, 1),
            ('2024-12-10', '2024-12-13', 1305.00, 5, 7, 1),
            ('2024-04-03', '2024-04-05', 325.00, 1, 2, 3),
            ('2024-06-03', '2024-06-05', 706.50, 3, 7, 3),
            ('2024-08-03', '2024-08-05', 276.25, 1, 6, 3);
            
		insert into rentalreturns(total_after_return, return_fee, rental)
			values(595.00, null, 6),
            (1450.00, null, 7),
            (1355.00, 3, 8),
            (325.00, null, 9),
            (806.50, 4, 10),
            (276.25, null, 11);
            
            
            DELIMITER $$
            create function max_expended_customer() 
				returns VARCHAR(100)
                deterministic
                begin
					Declare result VARCHAR(100);
                    select concat(c.first_name, ' ', c.last_name)
                    into result
                    from customer c
                    join rental r on c.customer_id = r.customer
                    join rentalreturns rr on r.rental_id = rr.rental
                    group by c.customer_id
                    order by sum(rr.total_after_return) desc
                    limit 1;
                    return result;
				end$$
			DELIMITER ;
            
            select max_expended_customer();
            
            DELIMITER $$
            create function minimum_salary_employee()
				returns VARCHAR(100)
                deterministic
                begin
					declare result VARCHAR(100);
                    select concat(e.first_name, ' ', e.last_name)
                    into result 
                    from employee e
                    join position p on e.position = p.position_id
                    order by p.salary asc 
                    limit 1;
                    return result;
				end $$
                DELIMITER ;
                
			select minimum_salary_employee();
            select * from position;
            select * from employee;
            
            DELIMITER $$ 
            create function most_rented_vehicle()
				returns VARCHAR(100)
                deterministic
                begin 
					declare result VARCHAR(100);
                    select concat(m.brand, ' ', m.model)
                    into result
                    from vehicle v
                    join manufacturer m on v.manufacturer = m.manufacturer_id
                    join rental r on v.vehicle_id = r.vehicle
                    group by v.vehicle_id, m.brand, m.model
                    order by count(r.vehicle) desc
                    limit 1;
                    return result;
				end $$
                DELIMITER ;
            
            select most_rented_vehicle();
            
            DELIMITER $$
            create procedure update_vehicle_rent(
				in p_rental_id INT,
                in p_new_total DECIMAL(10,2))
                begin
					if exists (select 1 from rental where rental_id = p_rental_id) then
						update rental
                        set estimated_total = p_new_total
                        where rental_id = p_rental_id;
					else 
						signal sqlstate '45000'
                        set message_text = 'Rental ID does not exist';
					end if;
				end $$
			DELIMITER ; 
			
            -- call update_vehicle_rent(22, 1000.00);
			call update_vehicle_rent(2, 400.00);
            select * from rental;
            
            DELIMITER $$
            create procedure maximum_rental_price()
				begin 
					select max(estimated_total) as max_rental_price from rental;
				end $$
			DELIMITER ;
            
            select * from rental;
            call maximum_rental_price();
            
            DELIMITER $$
            create procedure count_female_rentals()
				begin
					select count(*) as female_rentals 
                    from rental r
                    join customer c on r.customer = c.customer_id
                    where lower(c.sex) = 'female';
				end $$
			DELIMITER ;
            
            call count_female_rentals();
            select * from customer;
            select * from rental;
                    
                    
            
            
		select * from vehicle_maintenance_fee;
        select * from employee;
        select * from position;
        select * from customer;
        select * from rental;
        select * from rentalReturns;
        select * from returnfees;
        select * from vehicle;
        select * from manufacturer;
        select * from corporatecustomer;
        
        
        -- Assignment 3
        
        -- trigger after insert on rental to update the availability in the vehicles table
        DELIMITER $$
        create trigger after_rental_insert_trigger
        after insert on rental
        for each row 
		begin
			update vehicle
            set availability = 0
            where vehicle_id = NEW.vehicle;
		end $$
        DELIMITER ;
        
        show triggers from vehicalrental;
        select * from vehicle;
		
        insert into Rental (rental_startDate, rental_endDate, estimated_total, vehicle, customer, employee)
		values ('2026-04-15', '2026-04-16', 500.00, 3, 1, 2);
        select * from rental;
        
        -- view for customer and rental stats
        create view customer_rental_information as 
        select
			c.customer_id,
            concat(c.first_name, ' ', c.last_name) as customer_name,
            c.dob,
            count(r.rental_id) as total_rentals,
            coalesce(sum(rr.total_after_return), 0) as total_cost_of_rental
            from Customer c
            left join Rental r on c.customer_id = r.customer
            left join rentalReturns rr on r.rental_id = rr.rental
            group by c.customer_id, c.first_name, c.last_name, c.dob;
            
		select * from customer_rental_information;
        select * from rental;
        select * from rentalreturns;
        select * from customer
        
        
            
		
            
		
            
        