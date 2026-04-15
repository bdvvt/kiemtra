--PHẦN 1: Thao tác với dữ liệu các bảng
--1
create table  customer (
                           customer_id VARCHAR(5) primary key,
                           customer_full_name VARCHAR(100),
                           customer_email VARCHAR(100),
                           customer_phone VARCHAR(15),
                           customer_address VARCHAR(255)

);

create table  Room (
                          room_id VARCHAR(5) primary key,
                          room_type VARCHAR(50),
                          room_price DECIMAL(10, 2),
                          room_status VARCHAR(20),
                          room_area INT
);

create table  Booking (
                          booking_id INT primary key ,
                          customer_id VARCHAR(5),
                          room_id VARCHAR(5),
                          check_in_date DATE,
                          check_out_date DATE,
                          total_amount DECIMAL(10, 2),
    foreign key (room_id) references Room(room_id),
                          foreign key (customer_id) references customer(customer_id)
);

create table Payment (
                         payment_id INT primary key ,
                         booking_id int,
                         payment_method VARCHAR(50),
                         payment_date DATE,
                         payment_amount DECIMAL(10, 2),
    foreign key  (booking_id) references  Booking(booking_id)
);


--2
insert into  customer(customer_id, customer_full_name, customer_email, customer_phone, customer_address)
values ('C001','Nguyen Anh Tu','tu.nguyen@example.com','0912345678','Hanoi, Vietnam'),
       ('C002','Tran Thi Mai','mai.tran@example.com','0923456789','Ho Chi Minh, Vietnam'),
       ('C003','Le Minh Hoang','hoang.le@example.com','0934567890','Danang, Vietnam'),
       ('C004','Pham Hoang Nam','nam.pham@example.com','0945678901','Hue, Vietnam'),
       ('C005','Vu Minh Thu','thu.vu@example.com','0956789012','Hai Phong, Vietnam'),
       ('C006','Nguyen Thi Lan','lan.nguyen@example.com','0967890123','Quang Ninh, Vietnam'),
       ('C007','Bui Minh Tuan','tuan.bui@example.com','0978901234','Bac Giang, Vietnam'),
       ('C008','Pham Quang Hieu','hieu.pham@example.com','0989012345','Quang Nam, Vietnam'),
       ('C009','Le Thi Lan','lan.le@example.com','0990123456','Da Lat, Vietnam'),
       ('C0010','Nguyen Thi Mai','mai.nguyen@example.com','0901234567','Can Tho, Vietnam');

insert  into Room(room_id, room_type, room_price, room_status, room_area)
VALUES ('R001','Single',100.0,'Available',25),
       ('R002','Double',150.0,'Booked',40),
       ('R003','Suite',250.0,'Available',60),
       ('R004','Single',120.0,'Booked',30),
       ('R005','Double',160.0,'Available',35);

insert into  Booking(booking_id, customer_id, room_id, check_in_date, check_out_date, total_amount)
VALUES (1,'C001','R001','2025-03-01','2025-03-05','400.0'),
       (2,'C002','R002','2025-03-02','2025-03-06','600.0'),
       (3,'C003','R003','2025-03-03','2025-03-07','1000.0'),
       (4,'C004','R004','2025-03-04','2025-03-08','480.0'),
       (5,'C005','R005','2025-03-05','2025-03-09','800.0'),
       (6,'C006','R001','2025-03-06','2025-03-10','400.0'),
       (7,'C007','R002','2025-03-07','2025-03-11','600.0'),
       (8,'C008','R003','2025-03-08','2025-03-12','1000.0'),
       (9,'C009','R004','2025-03-09','2025-03-13','480.0'),
       (10,'C0010','R005','2025-03-10','2025-03-14','800.0');

insert into  Payment(payment_id, booking_id, payment_method, payment_date, payment_amount)
VALUES (1,1,'Cash','2025-03-05','400.0'),
       (2,2,'Credit Card','2025-03-06','600.0'),
       (3,3,'Bank Transfer','2025-03-07','1000.0'),
       (4,4,'Cash','2025-03-08','480.0'),
       (5,5,'Credit Card','2025-03-09','800.0'),
       (6,6,'Bank Transfer','2025-03-10','400.0'),
       (7,7,'Cash','2025-03-11','600.0'),
       (8,8,'Credit Card','2025-03-12','1000.0'),
       (9,9,'Bank Transfer','2025-03-13','480.0'),
       (10,10,'Cash','2025-03-14','800.0');


--3
update Booking b
set total_amount = r.room_price * (b.check_out_date - b.check_in_date)
from room r
where  b.room_id = b.room_id
and room_status = 'Booked'
and check_in_date < current_date;

--4
delete from Payment
where payment_method = 'Cash'
and payment_amount < 500;

--PHẦN 2: Truy vấn dữ liệu
--5
select customer_id,customer_full_name,customer_email,customer_phone,customer_address
from customer
order by  customer_full_name;

--6
select room_id, room_type, room_price, room_area
from Room
order by room_price desc ;

--7
select c.customer_id,c.customer_full_name,b.room_id,b.check_in_date,b.check_out_date
from customer c
join Booking b on c.customer_id = b.customer_id;

--8
select c.customer_id,c.customer_full_name,p.payment_method,p.payment_amount
    from customer c
join Booking B on c.customer_id = B.customer_id
join Payment P on B.booking_id = P.booking_id
order by p.payment_amount desc ;

--9
select *
from customer
order by  customer_full_name
limit 3 offset 1;

--10
select c.customer_id,c.customer_full_name,count(b.room_id) as total_room
from customer c
join Booking b on c.customer_id = b.customer_id
join Payment p on b.booking_id = p.booking_id
group by c.customer_id
having count(b.room_id) >= 2 and  sum(p.payment_amount) > 1000;

--11
select r.room_id, r.room_type,r.room_price,sum(P.payment_amount) as total
    from Room r
join Booking B on r.room_id = B.room_id
join Payment P on B.booking_id = P.booking_id
group by r.room_id
having sum(P.payment_amount) <1000 and count(distinct b.customer_id) >=3;

--12
select c.customer_id ,c.customer_full_name,B.room_id,sum(P.payment_amount) as total
    from customer c
join Booking B on c.customer_id = B.customer_id
join Payment P on B.booking_id = P.booking_id
group by c.customer_id, b.room_id
having sum(P.payment_amount) >1000;

--13
select customer_id,customer_full_name,customer_email,customer_phone
from customer
where customer_full_name = '%Minh%'
or customer_address ilike '%Hanoi%'
order by customer_full_name;

--14
select room_id,room_type,room_price
from Room
order by room_price desc
limit 5 offset 5;

--PHẦN 3: Tạo View
--15
create view  view_room_booking as
select b.room_id,r.room_type, c.customer_id ,customer_full_name
from Booking b
join customer c on b.customer_id = c.customer_id
join Room r on b.room_id = r.room_id
where b.check_in_date < '2025-03-10';

--16
create view  view_room as
select c.customer_id,c.customer_full_name,b.room_id,r.room_area
from Booking b
join Room R on R.room_id = b.room_id
join customer c on b.customer_id = c.customer_id
where r.room_area > 30;

--PHẦN 4: Tạo Trigger
--17
create or replace function check_insert_booking()
returns trigger as $$
    begin
        if new.check_in_date >  new.check_out_date then
            raise exception 'Ngày đặt phòng không thể sau ngày trả phòng được !';
        end if;
        return  new;
    end;
$$ language plpgsql;

create trigger trg_check_insert_booking
    before insert on booking
    for each row
    execute function check_insert_booking();

--18
create or replace function update_room_status_on_booking()
    returns trigger as $$
begin
    update room
    set room_status = 'Booked'
    where room_id = new.room_id;

    return  new;
end;
$$ language plpgsql;

create trigger trg_update_room_status_on_booking
    before insert on booking
    for each row
    execute  function update_room_status_on_booking();

--PHẦN 5: Tạo Store Procedure
--19
create or replace  procedure  add_customer(
    p_id varchar,
    p_name varchar,
    p_phone varchar,
    p_email varchar
    )
language plpgsql
as $$
    begin
        insert into customer values (p_id,p_name,p_email,p_phone);
    end;
    $$;

--20
create or replace  procedure  add_payment(
    p_booking_id int,
    p_payment_method varchar,
    p_payment_amount numeric,
    p_payment_date date
)
    language plpgsql
as $$
begin
    insert into Payment(booking_id,payment_method,payment_amount,payment_date)
    values (p_booking_id,p_payment_method,p_payment_amount,p_payment_date);
end;
$$;




