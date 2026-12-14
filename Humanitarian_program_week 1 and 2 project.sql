CREATE DATABASE humanitarian_program;

USE humanitarian_program;

CREATE TABLE village_locations (
    village_id INT PRIMARY KEY,
    village VARCHAR(30) UNIQUE,
    latitude VARCHAR(30),
    longitude VARCHAR(30),
    total_population INT
);

CREATE TABLE beneficiary_partner_data (
    partner_id INT PRIMARY KEY,
    partner VARCHAR(30),
    village VARCHAR(30),
    beneficiaries INT,
    beneficiary_type VARCHAR(30),
    FOREIGN KEY (village) REFERENCES village_locations(village)
);

CREATE TABLE jurisdiction_hierarchy (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    type VARCHAR(20),
    parent_id INT,
    FOREIGN KEY (parent_id) REFERENCES jurisdiction_hierarchy(id)
);

INSERT INTO village_locations
(village_id, village, latitude, longitude, total_population)
VALUES
(1, 'Dharkenley', '2.0469', '45.3182', 5000),
(2, 'Bulo-Kahin', '2.0560', '45.3250', 4200),
(3, 'Hilo Kelyo', '2.0650', '45.3300', 3800),
(4, 'Xubow', '2.1000', '45.3500', 6000),
(5, 'Xiintooy', '2.1100', '45.3600', 4500),
(6, 'Dhagax Jebis', '2.1200', '45.3700', 5200),
(7, 'Filtare', '2.1300', '45.3800', 3900),
(8, 'Howl-Wadaag', '2.1400', '45.3900', 4700),
(9, 'Balcad', '2.1500', '45.4000', 5500),
(10, 'Mareeray', '2.1600', '45.4100', 4300),
(11, 'Kulmis', '2.1700', '45.4200', 6058),
(12, 'Sabuun', '2.1800', '45.4300', 5100),
(13, 'Bayaxaw', '2.1900', '45.4400', 3600),
(14, 'Bayaxawo', '2.2000', '45.4500', 4000);

INSERT INTO beneficiary_partner_data
(partner_id, partner, village, beneficiaries, beneficiary_type)
VALUES
(1, 'World Vision', 'Dharkenley', 1200, 'Individuals'),
(2, 'World Vision', 'Bulo-Kahin', 350, 'Households'),
(3, 'CARE', 'Dharkenley', 800, 'Individuals'),
(4, 'CARE', 'Hilo Kelyo', 250, 'Households'),
(5, 'IRC', 'Xubow', 1500, 'Individuals'),
(6, 'IRC', 'Xiintooy', 300, 'Households'),
(7, 'World Vision', 'Dhagax Jebis', 900, 'Individuals'),
(8, 'CARE', 'Filtare', 450, 'Households'),
(9, 'IRC', 'Howl-Wadaag', 1100, 'Individuals'),
(10, 'World Vision', 'Balcad', 700, 'Households'),
(11, 'CARE', 'Mareeray', 600, 'Individuals'),
(12, 'IRC', 'Kulmis', 400, 'Households'),
(13, 'World Vision', 'Sabuun', 1000, 'Individuals'),
(14, 'CARE', 'Bayaxaw', 500, 'Households'),
(15, 'IRC', 'Bayaxawo', 1300, 'Individuals'),
(16, 'World Vision', 'Dharkenley', 700, 'Households'),
(17, 'CARE', 'Bulo-Kahin', 550, 'Individuals'),
(18, 'IRC', 'Hilo Kelyo', 900, 'Individuals');

INSERT INTO jurisdiction_hierarchy
(id, name, type, parent_id)
VALUES
(1, 'Middle Shabelle', 'Region', NULL),
(2, 'Hiraan', 'Region', NULL);

#Inserting disctricts
INSERT INTO jurisdiction_hierarchy
(id, name, type, parent_id)
VALUES
(3, 'Balcad', 'District', 1),
(4, 'Jowhar', 'District', 1),
(5, 'Beledweyn', 'District', 2);

#Inserting villages
INSERT INTO jurisdiction_hierarchy
(id, name, type, parent_id)
VALUES
(6, 'Dharkenley', 'Village', 3),
(7, 'Bulo-Kahin', 'Village', 3),
(8, 'Hilo Kelyo', 'Village', 3),
(9, 'Xubow', 'Village', 4),
(10, 'Xiintooy', 'Village', 4),
(11, 'Dhagax Jebis', 'Village', 4),
(12, 'Filtare', 'Village', 4),
(13, 'Howl-Wadaag', 'Village', 4),
(14, 'Balcad', 'Village', 4),
(15, 'Mareeray', 'Village', 4),
(16, 'Kulmis', 'Village', 4),
(17, 'Sabuun', 'Village', 4),
(18, 'Bayaxaw', 'Village', 4),
(19, 'Bayaxawo', 'Village', 4);

#Checking the values in the questions 
#Task 1
# Question 1
SELECT * FROM jurisdiction_hierarchy;
SELECT * FROM village_locations;
SELECT * FROM jurisdiction_hierarchy;

#Question 2 Displaying the partnre, village and beneficiaries
SELECT partner, village, beneficiaries
FROM beneficiary_partner_data;

#Question 3 finding villages with a population greater than 4,500.
SELECT * FROM village_locations
WHERE total_population > 4500;

#Question 4 finding records where the beneficiary type is Households
SELECT * FROM beneficiary_partner_data
WHERE beneficiary_type = 'Households';

#Task 2
#Question 1 Converting  Beneficiary Counts
#Households represent an estimated 6 individuals per household.Using CASE WHEN to create individual_beneficiaries.alter
SELECT 
	CASE
        WHEN beneficiary_type = 'Individuals' THEN beneficiaries
        WHEN beneficiary_type = 'Households' THEN beneficiaries * 6
		END AS individual_beneficiaries
FROM beneficiary_partner_data;

SELECT * FROM beneficiary_partner_data;

#Task 3
#For each partner, calculate:
-- 	Total individual beneficiaries
-- 	Number of distinct villages served
-- Average individual beneficiaries per record
-- Order the results by total beneficiaries from highest to lowest.
#Question 1
SELECT
    partner,
    SUM(
        CASE 
			WHEN beneficiary_type = 'Households' THEN beneficiaries * 6
            WHEN beneficiary_type = 'Individuals' THEN beneficiaries
		END
		) AS total_individual_beneficiaries
FROM beneficiary_partner_data
GROUP BY partner;

#Question 2
SELECT 
	partner,
    COUNT(DISTINCT village)AS villages_served
FROM beneficiary_partner_data
GROUP BY partner;

#Question 3
SELECT
    partner,
    AVG(
        CASE 
			WHEN beneficiary_type = 'Households' THEN beneficiaries * 6
            WHEN beneficiary_type = 'Individuals' THEN beneficiaries
		END
		) AS total_individual_beneficiaries
FROM beneficiary_partner_data
GROUP BY partner;

#Question 4
SELECT
    partner,
    SUM(
        CASE 
			WHEN beneficiary_type = 'Households' THEN beneficiaries * 6
            WHEN beneficiary_type = 'Individuals' THEN beneficiaries
		END
		) AS total_individual_beneficiaries
FROM beneficiary_partner_data
GROUP BY partner 
ORDER BY total_individual_beneficiaries DESC;

#Task 4
-- Join beneficiary_partner_data with village_locations.
-- Display:
 #Partner,Village,Individual beneficiaries,Village population
-- Calculate: text
-- Coverage (%) = Individual Beneficiaries / Village Population × 100

#Question 1
SELECT
    b.partner,
    b.village,
    b.beneficiaries,
    v.total_population
FROM beneficiary_partner_data b
JOIN village_locations v
ON b.village = v.village;

#Question 2
SELECT
    b.partner,
    b.village,
    CASE
		WHEN b.beneficiary_type = 'Households' THEN b.beneficiaries * 6
        WHEN b.beneficiary_type = 'Individuals' THEN b.beneficiaries
        END AS individual_beneficiaries,
		v.total_population
FROM beneficiary_partner_data b
JOIN village_locations v
ON b.village = v.village;

#Question 3
SELECT
	b.partner,
    b.village,
	CASE
        WHEN b.beneficiary_type = 'Individuals' THEN b.beneficiaries
        WHEN b.beneficiary_type = 'Households' THEN b.beneficiaries * 6
		END AS individual_beneficiaries,
        v.total_population,
	ROUND(
        (CASE
			WHEN b.beneficiary_type = 'Individuals' THEN b.beneficiaries
			WHEN b.beneficiary_type = 'Households' THEN b.beneficiaries * 6
            END) / v.total_population * 100, 2
    ) AS coverage_percentage

FROM beneficiary_partner_data b
JOIN village_locations v
ON b.village = v.village;

#Task 5
#Use jurisdiction_hierarchy to identify the district associated with each village.
#Display:
#	Partner
#	Village
#	District
#	Individual beneficiaries
SELECT
    b.partner,
    b.village,
    d.name district,
    CASE
		WHEN b.beneficiary_type = 'Individuals' THEN b.beneficiaries
        WHEN b.beneficiary_type = 'Households' THEN b.beneficiaries * 6
        ELSE b.beneficiaries
    END AS individual_beneficiaries

FROM beneficiary_partner_data b
JOIN jurisdiction_hierarchy v
ON b.village = v.name
JOIN jurisdiction_hierarchy d
ON v.parent_id = d.id
WHERE v.type = 'Village'
AND d.type = 'District';

#Task 6: Multiple-Partner Villages
-- Identify villages served by more than one partner.
-- Display
-- Village
-- Number of distinct partners
SELECT
    village,
    COUNT(DISTINCT partner) AS number_of_partners
FROM beneficiary_partner_data
GROUP BY village
HAVING COUNT(DISTINCT partner) > 1;

#Task 7
#Create a table called Partner_summary containing:
-- Partner
-- Total beneficiaries
-- Villages served
-- Average beneficiaries
#Create another table called District_summary containing:
-- 	District
-- Total individual beneficiaries
-- Number of villages served
#Question 1
CREATE TABLE Partner_summary (
    partner VARCHAR(30),
    total_beneficiaries INT,
    villages_served INT,
    average_beneficiaries DECIMAL(10,2)
	);

SELECT * FROM Partner_summary; # i have realised no values exist in the rows so ii have to do the whole aggregate function within the question.

DROP TABLE IF EXISTS Partner_summary;


CREATE TABLE Partner_summary AS
SELECT
    partner,
    SUM(
        CASE
            WHEN beneficiary_type = 'Individuals' THEN beneficiaries
            WHEN beneficiary_type = 'Households' THEN beneficiaries * 6
        END
    ) AS total_individual_beneficiaries,
    COUNT(DISTINCT village) AS villages_served,
    ROUND(AVG(
        CASE
            WHEN beneficiary_type = 'Individuals' THEN beneficiaries
            WHEN beneficiary_type = 'Households' THEN beneficiaries * 6
        END
    )) AS average_individual_beneficiaries
FROM beneficiary_partner_data
GROUP BY partner;

#Question 2 District Summary
CREATE TABLE District_summary AS
SELECT
    d.name AS district,
	SUM(
        CASE
            WHEN b.beneficiary_type = 'Individuals' THEN b.beneficiaries
            WHEN b.beneficiary_type = 'Households' THEN b.beneficiaries * 6
        END
    ) AS total_individual_beneficiaries,

    COUNT(DISTINCT b.village) AS villages_served

FROM beneficiary_partner_data b
JOIN jurisdiction_hierarchy v
ON b.village = v.name
JOIN jurisdiction_hierarchy d
ON v.parent_id = d.id
WHERE v.type = 'Village'
AND d.type = 'District'
GROUP BY d.name;

SELECT * FROM District_summary;




----  Week 2 Advanced Project----
 --- Task 1 Advanced Aggregation .
 #Group by , Having and Case When .
#Question 1 Partners thata have more than 500 individual beneficiaries.
 SELECT * FROM beneficiary_partner_data;
 SELECT * FROM partner_summary;
 
 SELECT
    partner,
    SUM(beneficiaries) AS total_individual_beneficiaries

FROM beneficiary_partner_data
WHERE beneficiary_type = 'Individuals'
GROUP BY partner
HAVING SUM(beneficiaries) > 5000;

#Question 2 Villages served by more than 1 partner.
select *from beneficiary_partner_data;
SELECT
    village,
    COUNT(partner) AS number_of_partners
FROM beneficiary_partner_data
GROUP BY village
HAVING COUNT(partner) > 1;

#Question 3 ,Partners that operate in more than 3 villages.
SELECT
    partner,
    COUNT(Distinct village) AS villages_served
FROM beneficiary_partner_data
GROUP BY partner
HAVING COUNT(Distinct village) > 3;

#Question 4 Districts having more than 10000 individual beneficiaries.Each result invlude relevant totals.
SELECT * from district_summary;
SELECT
	district ,total_individual_beneficiaries,
	CASE
		WHEN total_individual_beneficiaries >=10000 THEN 'Highest benficiary reach'  
	END AS DistrictBeneficiaryClassification 
FROM district_summary;	

SELECT
    district,
    total_individual_beneficiaries
FROM district_summary
WHERE total_individual_beneficiaries >= 10000;

--- Task 2 Combining Querries. Using union or usions all to create a report that shows;
#all villages in the database.
#Partners serving those villages 
SELECT 
	v.village,
    b.partner
FROM village_locations v
JOIN beneficiary_partner_data b
ON v.village=b.village
WHERE b.partner is NULL

UNION 

Select 
	village,
    partner
FROM beneficiary_partner_data ;

-- confirming the matching records .
#SELECT *
#From village_locations;
#SELECT *
#FROM beneficiary_partner_data;

--- Task 3 Nested Queries/Subqueries 
#Question 1 Finding villages whose coverage is higher than the average village coverage. Display 
#village,population,beneficiaries,coverage .
SELECT
    v.village,
    v.total_population ,
    SUM(b.beneficiaries) AS beneficiaries,
    SUM(b.beneficiaries) / v.total_population * 100 AS coverage
FROM village_locations v
JOIN beneficiary_partner_data b
    ON v.village= b.village
WHERE b.beneficiary_type = 'Individuals'
GROUP BY v.village, v.total_population
HAVING coverage > (
    SELECT AVG(coverage)
    FROM (
        SELECT
            SUM(b2.beneficiaries) / v2.total_population * 100 AS coverage
        FROM village_locations v2
        JOIN beneficiary_partner_data b2
            ON v2.village = b2.village
        WHERE b2.beneficiary_type = 'Individuals'
        GROUP BY v2.village, v2.total_population
    ) AS average_coverage
);

# Above_Average Partners .Find partners whose total individual beneficaries are above the average partner total. Display partner , total individual beneficaries.
SELECT
	partner,
    SUM(beneficiaries)AS total_beneficiaries
FROM beneficiary_partner_data
WHERE beneficiary_type='Individuals'
GROUP BY partner
HAVING SUM(beneficiaries) > (
			SELECT AVG(partner_total)
			FROM(
				SELECT SUM(beneficiaries) AS partner_total
                FROM beneficiary_partner_data
                WHERE beneficiary_type='Individuals'
                GROUP BY partner
			)AS partner_averages
);

--- Task 4 CTEs to create district-level analysis.Result should contain Region,District,Total individual beneficiaries,District population,Coverage,Number of partners 
select* from jurisdiction_hierarchy;
WITH district_data AS (
    SELECT
        r.name AS region,
        d.name AS district,
        b.partner,
        b.village,
        b.beneficiaries,
        vl.total_population
    FROM beneficiary_partner_data b
    JOIN jurisdiction_hierarchy v
        ON b.village = v.name
    JOIN jurisdiction_hierarchy d
        ON v.parent_id = d.id
    JOIN jurisdiction_hierarchy r
        ON d.parent_id = r.id
    JOIN village_locations vl
        ON b.village = v.name
    WHERE b.beneficiary_type = 'Individuals'
)

SELECT
    region,
    district,
    SUM(beneficiaries) AS total_individual_beneficiaries,
    SUM(total_population) AS district_population,
    SUM(beneficiaries) / SUM(total_population) * 100 AS coverage,
    COUNT(DISTINCT partner) AS number_of_partners
FROM district_data
GROUP BY region, district;


-- Task 5 Window Functions Using Ranks to solve these questions.
#Partner Ranking - based on total individual beneficiaries.
SELECT
    partner,
    SUM(beneficiaries) AS total_beneficiaries,
    RANK() OVER (ORDER BY SUM(beneficiaries) DESC) AS partner_rank
FROM beneficiary_partner_data
WHERE beneficiary_type = 'Individuals'
GROUP BY partner;

#B.District ranking within regions.alter
#have to joitn the tables and different to find a common ground to ordere the hierachies of the beneficiaries.
SELECT 
	r.name AS Region,
    d.name AS District,
	SUM(beneficiaries)AS total_individual_beneficiaries,
    RANK()OVER(
		PARTITION BY(r.name)
        ORDER BY SUM(b.beneficiaries)DESC
	)AS district_rank
    FROM beneficiary_partner_data b
    JOIN jurisdiction_hierarchy v
    ON b.village=v.name
    JOIN jurisdiction_hierarchy d
    ON v.parent_id=d.id
    JOIN jurisdiction_hierarchy r
    ON d.parent_id=r.id
    WHERE beneficiary_type='individuals'
    GROUP BY r.name,d.name;
    
#C Top partner/district .Highest performing in each district.
SELECT *
FROM (
    SELECT
        d.name AS district,
        b.partner,
        SUM(b.beneficiaries) AS total_beneficiaries,
        ROW_NUMBER() OVER (
			PARTITION BY d.name
            ORDER BY SUM(b.beneficiaries) DESC
        ) AS ranking
    FROM beneficiary_partner_data b
    JOIN jurisdiction_hierarchy v
        ON b.village = v.name
    JOIN jurisdiction_hierarchy d
        ON v.parent_id = d.id
    WHERE b.beneficiary_type = 'Individuals'
    GROUP BY d.name, b.partner
) AS partner_totals
WHERE ranking = 1;

-- Task 6 Views
--- Create reusable views for programme reporting
#A district _summary,.Create a view containing :
#Region,District,District_population,Total  individual beneficiaries ,Coverage , numeber of partners.
# Creating the view then joining the tables since they are located in different tables. then doing the aggregate functions of getting total beneficiaries , coverage and the number of partners .

CREATE VIEW summary_of_district AS
SELECT
    r.name AS region,
    d.name AS district,
    SUM(b.beneficiaries) AS individual_beneficiaries,
    SUM(vl.total_population) AS district_population,
    SUM(b.beneficiaries) / SUM(vl.total_population) * 100 AS coverage,
    COUNT(DISTINCT b.partner) AS number_of_partners
FROM beneficiary_partner_data b
JOIN jurisdiction_hierarchy v
    ON b.village = v.name
JOIN jurisdiction_hierarchy d
    ON v.parent_id = d.id
JOIN jurisdiction_hierarchy r
    ON d.parent_id = r.id
JOIN village_locations vl
    ON b.village = vl.village
WHERE b.beneficiary_type = 'Individuals'
GROUP BY r.name, d.name;

#B.partner_summary .Create a view containing 
#partner, total individual beneficiaries ,villages served , districts reachead.
# Creating a view is the first step, then aggregate functions to calculate the total villages served, individual_beneficiaries, districts_reached, then joining the tables and from there grouping according to the partners ....
CREATE VIEW summary_of_partners AS
SELECT
    b.partner,
    SUM(b.beneficiaries) AS individual_beneficiaries,
    COUNT(DISTINCT b.village) AS villages_served,
    COUNT(DISTINCT d.name) AS districts_reached
FROM beneficiary_partner_data b
JOIN jurisdiction_hierarchy v
    ON b.village = v.name
JOIN jurisdiction_hierarchy d
    ON v.parent_id = d.id
WHERE b.beneficiary_type = 'Individuals'
GROUP BY b.partner;

-- Task 7 Triggers
-- A.Beneficiary Validation 
#Create a BEFORE INSERT trigger that prevents a record from being inserted when beneficiaries is negative.
DELIMITER //

CREATE TRIGGER check_beneficiaries
BEFORE INSERT ON beneficiary_partner_data
FOR EACH ROW
BEGIN
    IF NEW.beneficiaries < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Beneficiaries cannot be negative';
    END IF;
END //

DELIMITER ;

--- 7 B Insert Logging 
##Create a trigger that records information whenever a new beneficiary record is inserted.
#Create a suitable log table containing information such as:
-- Log ID ,Partner,Village,Beneficiaries

CREATE TABLE beneficiary_log (
    log_id VARCHAR(36),
    partner VARCHAR(100),
    village VARCHAR(100),
    beneficiaries INT,
    insertion_date DATETIME
);

#Creating the trigger.
DELIMITER //
CREATE TRIGGER record_beneficiary
AFTER INSERT ON beneficiary_partner_data
FOR EACH ROW
BEGIN
    INSERT INTO beneficiary_log
    VALUES (
        UUID(),
        NEW.partner,
        NEW.village,
        NEW.beneficiaries,
        NOW()
    );
END //

DELIMITER ;

-- Task 8: Stored Procedures
-- Create stored procedures that allow programme managers to request reports for a specific partner or district.
#A. GetPartnerReport(partner_name)
#The procedure should return:
-- Partner name,Total individual beneficiaries,Villages served,Districts reached,Partner ranking

DELIMITER //

CREATE PROCEDURE GetPartnerReport(IN partner_name VARCHAR(100))
BEGIN
    SELECT
        b.partner,
        SUM(b.beneficiaries) AS total_beneficiaries,
        COUNT(DISTINCT b.village) AS villages_served,
        COUNT(DISTINCT d.name) AS districts_reached
    FROM beneficiary_partner_data b
    JOIN jurisdiction_hierarchy v
        ON b.village = v.name
    JOIN jurisdiction_hierarchy d
        ON v.parent_id = d.id
    WHERE b.beneficiary_type = 'Individuals'
      AND b.partner = partner_name
    GROUP BY b.partner;
END //

DELIMITER ;

CALL GetPartnerReport('IRC');

-- B GetDistrictImpact(district_name)
-- The procedure should return: Region,District,District population,Total individual beneficiaries,Coverage rate,Number of partners
DESCRIBE village_locations;

DELIMITER //

CREATE PROCEDURE GetDistrictImpact(IN district_name VARCHAR(100))
BEGIN
	SELECT
        r.name AS region,
        d.name AS district,
        SUM(DISTINCT vl.total_population) AS district_population,
        SUM(b.beneficiaries) AS individual_beneficiaries,
        SUM(b.beneficiaries) / SUM(DISTINCT vl.total_population) * 100 AS coverage,
        COUNT(DISTINCT b.partner) AS number_of_partners
	FROM beneficiary_partner_data b
	JOIN jurisdiction_hierarchy v
        ON b.village = v.name
	JOIN jurisdiction_hierarchy d
        ON v.parent_id = d.id
	JOIN jurisdiction_hierarchy r
        ON d.parent_id = r.id
	JOIN village_locations vl
        ON v.name = vl.village
	WHERE b.beneficiary_type = 'Individuals'
      AND d.name = district_name
	GROUP BY r.name, d.name;

END //
DELIMITER ;

DROP PROCEDURE GetDistrictImpact;


####Advanced challenges .
-- Challenge 1Identify the partner with the highest number of beneficiaries in each district.
#Creating the outer querry that contains defines the specific columns we want to achievee and the sum aggregate for thretotal beneficiaries.
#Inner querry Using rank in order to list the districts according to the different total_benefiaries performance ,thejoining the tables beneficiary tothe jurisdictiona table ,sine columns come from different tables.

SELECT *
FROM (
    SELECT
        d.name AS district,
        b.partner,
        SUM(b.beneficiaries) AS total_beneficiaries,
		RANK() OVER (
            PARTITION BY d.name
            ORDER BY SUM(b.beneficiaries) DESC
        ) AS ranking

    FROM beneficiary_partner_data b
	JOIN jurisdiction_hierarchy v
        ON b.village = v.name
	JOIN jurisdiction_hierarchy d
        ON v.parent_id = d.id
	WHERE b.beneficiary_type = 'Individuals'
	GROUP BY d.name, b.partner
) AS partner_ranking
WHERE ranking=1;



	
