create database if not exists food_to_table;

use food_to_table;

-- stores info about each farm supplying product
create table if not exists farms(
	farm_id int primary key auto_increment,
    farm_name varchar(100) not null,
    contact_name varchar(100) not null,
    city varchar(50) not null,
    state char(20) not null,
    phone varchar(20) not null
);

-- organize crops into categories
create table if not exists crop_categories(
	category_id int primary key auto_increment,
    category_name varchar(50) not null unique,
    description varchar(255)
);

-- different types of product
create table if not exists crops(
		crop_id int primary key auto_increment,
        category_id int,
        crop_name varchar(100) not null unique,
        
        foreign key (category_id)
			references crop_categories(category_id)
);

-- produce harvested by each farm
create table if not exists harvest_info(
	batch_id int primary key auto_increment,
    farm_id int not null,
    crop_id int not null,
    harvest_date date not null,
    weight_lbs	decimal(10, 2) not null check (weight_lbs >= 0),
    
    foreign key (farm_id)
		references farms(farm_id),
        
	foreign key (crop_id)
		references crops(crop_id)
);

-- areas this delivery covers
create table if not exists delivery_areas(
	zone_id int primary key auto_increment,
    zone_name varchar(100) not null unique,
    delivery_day varchar(10) not null,
    delivery_fee decimal(6, 2) not null
		check (delivery_fee >= 0)
);

-- box options
create table if not exists box_sizes(
	size_id int primary key auto_increment,
    size_name varchar(30) not null unique,
    weekly_price decimal(6, 2) 
		check (weekly_price >= 0),
    description varchar(255) 
);

-- customer info
create table if not exists customers(
	subscriber_id int primary key auto_increment,
    zone_id int not null,
    size_id int not null, 
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    email varchar(100) not null unique,
    phone varchar(20) not null,
    street_address varchar (150) not null,
    city varchar(50) not null,
    state char(2) not null,
    zip_code varchar(10) not null,
    subscription_start datetime not null,
    subscription_status varchar(20) not null, 
    
    foreign key (zone_id)
		references delivery_areas(zone_id),
        
	foreign key (size_id)
		references box_sizes(size_id)
);

-- box size and delivery date for that week
create table if not exists weekly_boxes(
	box_id int primary key auto_increment,
    size_id int not null,
    distribution_date date not null,
    
    foreign key (size_id)
		references box_sizes(size_id),
        
	unique (size_id, distribution_date)
);

-- box content
create table if not exists box_content(
	box_id int not null,
    batch_id int not null,
    quantity_lbs decimal(8, 2) not null 
		check (quantity_lbs >= 0),
        
	primary key (box_id, batch_id),
    
    foreign key (box_id)
		references weekly_boxes(box_id),
        
	foreign key (batch_id)
		references harvest_info(batch_id)
);

-- tracks deliveries
create table if not exists deliveries(
	delivery_id int primary key auto_increment,
    subscriber_id int not null,
    box_id int not null,
    delivery_date date not null,
    delivery_status varchar(20) not null,
    delivery_notes varchar(255),
    
    foreign key (subscriber_id)
		references customers(subscriber_id),
        
	foreign key (box_id)
		references weekly_boxes(box_id),
        
	unique (subscriber_id, box_id)
);
