create database IndieStream;
use IndieStream;

create table Director (
	director_id int auto_increment primary key,
    name varchar(100) not null,
    bio text,
    country varchar(50)
);

create table Films (
	film_id int auto_increment primary key,
    title varchar(150) not null,
    publish_date date not null,
    film_description text,
    duration_min int,
    genre varchar(50),
	director_id int,
    foreign key (director_id) references Director(director_id)
);

create table Plan (
	plan_id int auto_increment primary key,
    plan_name varchar(50) not null,
    price decimal(5,2) not null,
    duration_months int not null
);

create table User (
	user_id int auto_increment primary key,
    username varchar(50) not null,
    email varchar(100) not null,
    password varchar(100) not null,
    plan_id int,
    foreign key (plan_id) references Plan(plan_id)
);

insert into Director (name, bio, country)
values ('Hideo Kojima', 'Japanese video game designer, writer, director, best known for creating the Metal Gear series and the Death Stranding duology', 'Japan'),
		('Denis Villeneuve', 'French-Canadian film director and writer, best known for Arrival, Blade Runner 2049 and Dune Part I & II', 'Canada'),
        ('Steven Spielberg', 'American Filmmaker, bestknown for Jaws, E.T., Jurassic Park', 'USA');

insert into Films (title, publish_date, film_description, duration_min, genre, director_id)
values ('Shadows of Tommorrow', '2019-07-02', 'A surreal indie drama about memory and time', 120, 'Drama', 2),
		('Echoes of Freedom', '2022-03-23', 'Documentary on social movement', 85, 'Documentary', 3),
        ('P.T', '2014-08-12', 'A psychological horror based on Silent Hill, set in a neverending haunted corridor', 90, 'Horror', 1);

insert into Plan (plan_name, price, duration_months)
values ('Basic', 7.99, 1),
		('Premium', 12.99, 1);
        
INSERT INTO User (username, email, password, plan_id)
VALUES ('cinephiles', 'ilovefilms007@gmail.com', 'pinkfluffyunicorn212', 2),
		('NamesJazz', 'Jazzlovesanimals321@gmail.com', 'idkpassword101', 1),
		('luvfilms', 'mcflybeflying01@gmail.com', 'iluvgingersbtw06', 2),
		('heisenberg01', 'callmeJack12@gmail.com', 'SayMyNamejess', 1);