create database ngo_analytics;
use ngo_analytics;

create table donors (
	donor_id varchar(50) primary key,
    donor_name varchar(100) ,
    donor_type varchar(50),
    location varchar(50)
);

select * from donors;

create table campaigns (
	campaign_id varchar(10) primary key,
    campaign_name varchar(100),
    start_date date,
    end_date date
);

create table donations (
	donation_id varchar(10) primary key,
    donor_id varchar(10),
    campaign_id varchar(10),
    donation_amount decimal(10,2),
    donation_date date,
    payment_method varchar(50),
    foreign key (donor_id) references donors(donor_id),
    foreign key (campaign_id) references campaigns(campaign_id)
);

create table engagement (
	engagement_id varchar(10) primary key,
    donor_id varchar(10),
    activity_type varchar(50),
    activity_date date,
    foreign key (donor_id) references donors(donor_id)
);
INSERT INTO donors (donor_id, donor_name, donor_type, location)
SELECT donor_id, donor_name, donor_type, location
FROM donors_cleaned;

INSERT INTO engagement (engagement_id, donor_id, activity_type, activity_date)
SELECT engagement_id, donor_id, activity_type, activity_date
FROM engagement_cleaned;

select count(*) from donors;
select count(*) from campaigns;
select count(*) from donations;
select count(*) from engagement;

select * from engagement;

drop table donors_cleaned;
drop table engagement_cleaned;

SHOW VARIABLES LIKE 'secure_file_priv';

SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/campaigns_cleaned.csv'
INTO TABLE campaigns
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE donations;
TRUNCATE TABLE engagement;
TRUNCATE TABLE campaigns;
TRUNCATE TABLE donors;

SET FOREIGN_KEY_CHECKS = 1;

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/donors_cleaned.csv'
INTO TABLE donors
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/campaigns_cleaned.csv'
INTO TABLE campaigns
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/donations_cleaned.csv'
INTO TABLE donations
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/engagement_cleaned.csv'
INTO TABLE engagement
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

select count(*) from campaigns;


-- Which campaigns are generating the most funds?

select c.campaign_name, sum(d.donation_amount) as total_donations
from donations d
join campaigns c on d.campaign_id = c.campaign_id
group by c.campaign_name
order by total_donations desc; 

-- Are donations seasonal or time-dependent?

SELECT 
    DATE_FORMAT(donation_date, '%Y-%m') AS month,
    SUM(donation_amount) AS total_donations
FROM donations
GROUP BY month
ORDER BY month;

-- Which donor group is most valuable?
SELECT 
    dn.donor_type,
    ROUND(AVG(d.donation_amount), 2) AS avg_donation
FROM donations d
JOIN donors dn ON d.donor_id = dn.donor_id
GROUP BY dn.donor_type
ORDER BY avg_donation DESC;

-- Are repeat donors more valuable?
SELECT 
    donor_id,
    COUNT(*) AS donation_count,
    SUM(donation_amount) AS total_donated
FROM donations
GROUP BY donor_id
HAVING COUNT(*) > 1;

-- Which campaigns attract more donors vs fewer high-value donors?
SELECT 
    c.campaign_name,
    COUNT(DISTINCT d.donor_id) AS donor_count
FROM donations d
JOIN campaigns c ON d.campaign_id = c.campaign_id
GROUP BY c.campaign_name
ORDER BY donor_count DESC;

-- Does engagement lead to donations?
SELECT 
    e.activity_type,
    COUNT(DISTINCT e.donor_id) AS engaged_donors
FROM engagement e
JOIN donations d ON e.donor_id = d.donor_id
GROUP BY e.activity_type;




-- Which campaigns attract more donors vs fewer high-value donors?
SELECT 
    e.activity_type,
    COUNT(DISTINCT e.donor_id) AS engaged_donors
FROM engagement e
JOIN donations d ON e.donor_id = d.donor_id
GROUP BY e.activity_type;

-- Do longer campaigns raise more funds?
SELECT 
    c.campaign_name,
    DATEDIFF(c.end_date, c.start_date) AS campaign_duration_days,
    SUM(d.donation_amount) AS total_donations
FROM campaigns c
JOIN donations d ON c.campaign_id = d.campaign_id
GROUP BY c.campaign_name, campaign_duration_days
ORDER BY total_donations DESC;




















