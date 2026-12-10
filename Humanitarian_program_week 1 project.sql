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






	
