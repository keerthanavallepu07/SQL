
create database  DigitalScam

--1. Location
create table Location
(
 Location_ID           int           primary key,                    
 Country               varchar(60)   not null default 'India',      
 State                 varchar(60)   not null,                       
 District              varchar(60)   null,                           
 City                  varchar(80)   not null,                      
 Area_Name             varchar(80)   null,                           
 Pincode               varchar(10)   null check (Pincode not like '%[^0-9]%'),   
 Latitude              decimal(9,6)  null check (Latitude between -90 and 90),
 Longitude             decimal(9,6)  null check (Longitude between -180 and 180),
 Location_Type         varchar(10)   not null default 'Urban'
                       check (Location_Type in ('Urban','Semi-Urban','Rural')),  
 Cyber_Police_Station  varchar(100)  null,                          
 Is_High_Risk_Zone     bit           not null default 0,             
 Is_Active             bit           not null default 1,             
 Created_At            datetime      not null default getdate(),     
 Updated_At            datetime      null,                           
 unique (Country, State, City, Area_Name)                            
)

insert into Location(Location_ID, Country, State, District, City, Area_Name, Pincode, Latitude, Longitude, Location_Type, Cyber_Police_Station, Is_High_Risk_Zone, Is_Active, Created_At, Updated_At) values
('1', 'India', 'Telangana', 'Hyderabad', 'Hyderabad', 'Central Market 1', '500001', '9.1', '73.8', 'Urban', 'Hyderabad Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('2', 'India', 'Karnataka', 'Bengaluru Urban', 'Bengaluru', 'Tech Park 1', '500002', '10.2', '74.6', 'Semi-Urban', 'Bengaluru Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('3', 'India', 'Tamil Nadu', 'Chennai', 'Chennai', 'Railway Colony 1', '500003', '11.3', '75.4', 'Rural', 'Chennai Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('4', 'India', 'Kerala', 'Ernakulam', 'Kochi', 'Lake View 1', '500004', '12.4', '76.2', 'Urban', 'Kochi Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('5', 'India', 'Maharashtra', 'Pune', 'Pune', 'Old Town 1', '500005', '13.5', '77.0', 'Semi-Urban', 'Pune Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('6', 'India', 'Delhi', 'New Delhi', 'New Delhi', 'Green Avenue 1', '500006', '14.6', '77.8', 'Rural', 'New Delhi Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('7', 'India', 'West Bengal', 'Kolkata', 'Kolkata', 'University Road 1', '500007', '15.7', '78.6', 'Urban', 'Kolkata Cyber Police Station', '1', '1', '2026-01-01 09:00:00', NULL),
('8', 'India', 'Gujarat', 'Ahmedabad', 'Ahmedabad', 'Industrial Area 1', '500008', '16.8', '79.4', 'Semi-Urban', 'Ahmedabad Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('9', 'India', 'Rajasthan', 'Jaipur', 'Jaipur', 'Central Market 2', '500009', '17.9', '80.2', 'Rural', 'Jaipur Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('10', 'India', 'Uttar Pradesh', 'Lucknow', 'Lucknow', 'Tech Park 2', '500010', '19.0', '81.0', 'Urban', 'Lucknow Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('11', 'India', 'Andhra Pradesh', 'Visakhapatnam', 'Visakhapatnam', 'Railway Colony 2', '500011', '20.1', '81.8', 'Semi-Urban', 'Visakhapatnam Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('12', 'India', 'Odisha', 'Khordha', 'Bhubaneswar', 'Lake View 2', '500012', '21.2', '82.6', 'Rural', 'Bhubaneswar Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('13', 'India', 'Madhya Pradesh', 'Indore', 'Indore', 'Old Town 2', '500013', '22.3', '83.4', 'Urban', 'Indore Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('14', 'India', 'Bihar', 'Patna', 'Patna', 'Green Avenue 2', '500014', '23.4', '84.2', 'Semi-Urban', 'Patna Cyber Police Station', '1', '1', '2026-01-01 09:00:00', NULL),
('15', 'India', 'Goa', 'North Goa', 'Panaji', 'University Road 2', '500015', '24.5', '85.0', 'Rural', 'Panaji Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('16', 'India', 'Telangana', 'Hyderabad', 'Hyderabad', 'Industrial Area 2', '500016', '25.6', '85.8', 'Urban', 'Hyderabad Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('17', 'India', 'Karnataka', 'Bengaluru Urban', 'Bengaluru', 'Central Market 3', '500017', '26.7', '86.6', 'Semi-Urban', 'Bengaluru Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('18', 'India', 'Tamil Nadu', 'Chennai', 'Chennai', 'Tech Park 3', '500018', '27.8', '87.4', 'Rural', 'Chennai Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('19', 'India', 'Kerala', 'Ernakulam', 'Kochi', 'Railway Colony 3', '500019', '28.9', '88.2', 'Urban', 'Kochi Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('20', 'India', 'Maharashtra', 'Pune', 'Pune', 'Lake View 3', '500020', '30.0', '89.0', 'Semi-Urban', 'Pune Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('21', 'India', 'Delhi', 'New Delhi', 'New Delhi', 'Old Town 3', '500021', '31.1', '89.8', 'Rural', 'New Delhi Cyber Police Station', '1', '1', '2026-01-01 09:00:00', NULL),
('22', 'India', 'West Bengal', 'Kolkata', 'Kolkata', 'Green Avenue 3', '500022', '32.2', '90.6', 'Urban', 'Kolkata Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('23', 'India', 'Gujarat', 'Ahmedabad', 'Ahmedabad', 'University Road 3', '500023', '33.3', '91.4', 'Semi-Urban', 'Ahmedabad Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('24', 'India', 'Rajasthan', 'Jaipur', 'Jaipur', 'Industrial Area 3', '500024', '34.4', '92.2', 'Rural', 'Jaipur Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('25', 'India', 'Uttar Pradesh', 'Lucknow', 'Lucknow', 'Central Market 4', '500025', '35.5', '93.0', 'Urban', 'Lucknow Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('26', 'India', 'Andhra Pradesh', 'Visakhapatnam', 'Visakhapatnam', 'Tech Park 4', '500026', '36.6', '93.8', 'Semi-Urban', 'Visakhapatnam Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('27', 'India', 'Odisha', 'Khordha', 'Bhubaneswar', 'Railway Colony 4', '500027', '37.7', '94.6', 'Rural', 'Bhubaneswar Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('28', 'India', 'Madhya Pradesh', 'Indore', 'Indore', 'Lake View 4', '500028', '38.8', '95.4', 'Urban', 'Indore Cyber Police Station', '1', '1', '2026-01-01 09:00:00', NULL),
('29', 'India', 'Bihar', 'Patna', 'Patna', 'Old Town 4', '500029', '39.9', '96.2', 'Semi-Urban', 'Patna Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('30', 'India', 'Goa', 'North Goa', 'Panaji', 'Green Avenue 4', '500030', '8.0', '97.0', 'Rural', 'Panaji Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('31', 'India', 'Telangana', 'Hyderabad', 'Hyderabad', 'University Road 4', '500031', '9.1', '97.8', 'Urban', 'Hyderabad Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('32', 'India', 'Karnataka', 'Bengaluru Urban', 'Bengaluru', 'Industrial Area 4', '500032', '10.2', '98.6', 'Semi-Urban', 'Bengaluru Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('33', 'India', 'Tamil Nadu', 'Chennai', 'Chennai', 'Central Market 5', '500033', '11.3', '99.4', 'Rural', 'Chennai Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('34', 'India', 'Kerala', 'Ernakulam', 'Kochi', 'Tech Park 5', '500034', '12.4', '100.2', 'Urban', 'Kochi Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('35', 'India', 'Maharashtra', 'Pune', 'Pune', 'Railway Colony 5', '500035', '13.5', '101.0', 'Semi-Urban', 'Pune Cyber Police Station', '1', '1', '2026-01-01 09:00:00', NULL),
('36', 'India', 'Delhi', 'New Delhi', 'New Delhi', 'Lake View 5', '500036', '14.6', '101.8', 'Rural', 'New Delhi Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('37', 'India', 'West Bengal', 'Kolkata', 'Kolkata', 'Old Town 5', '500037', '15.7', '102.6', 'Urban', 'Kolkata Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('38', 'India', 'Gujarat', 'Ahmedabad', 'Ahmedabad', 'Green Avenue 5', '500038', '16.8', '103.4', 'Semi-Urban', 'Ahmedabad Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('39', 'India', 'Rajasthan', 'Jaipur', 'Jaipur', 'University Road 5', '500039', '17.9', '104.2', 'Rural', 'Jaipur Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('40', 'India', 'Uttar Pradesh', 'Lucknow', 'Lucknow', 'Industrial Area 5', '500040', '19.0', '73.0', 'Urban', 'Lucknow Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('41', 'India', 'Andhra Pradesh', 'Visakhapatnam', 'Visakhapatnam', 'Central Market 6', '500041', '20.1', '73.8', 'Semi-Urban', 'Visakhapatnam Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('42', 'India', 'Odisha', 'Khordha', 'Bhubaneswar', 'Tech Park 6', '500042', '21.2', '74.6', 'Rural', 'Bhubaneswar Cyber Police Station', '1', '1', '2026-01-01 09:00:00', NULL),
('43', 'India', 'Madhya Pradesh', 'Indore', 'Indore', 'Railway Colony 6', '500043', '22.3', '75.4', 'Urban', 'Indore Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('44', 'India', 'Bihar', 'Patna', 'Patna', 'Lake View 6', '500044', '23.4', '76.2', 'Semi-Urban', 'Patna Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('45', 'India', 'Goa', 'North Goa', 'Panaji', 'Old Town 6', '500045', '24.5', '77.0', 'Rural', 'Panaji Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('46', 'India', 'Telangana', 'Hyderabad', 'Hyderabad', 'Green Avenue 6', '500046', '25.6', '77.8', 'Urban', 'Hyderabad Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('47', 'India', 'Karnataka', 'Bengaluru Urban', 'Bengaluru', 'University Road 6', '500047', '26.7', '78.6', 'Semi-Urban', 'Bengaluru Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('48', 'India', 'Tamil Nadu', 'Chennai', 'Chennai', 'Industrial Area 6', '500048', '27.8', '79.4', 'Rural', 'Chennai Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('49', 'India', 'Kerala', 'Ernakulam', 'Kochi', 'Central Market 7', '500049', '28.9', '80.2', 'Urban', 'Kochi Cyber Police Station', '1', '1', '2026-01-01 09:00:00', NULL),
('50', 'India', 'Maharashtra', 'Pune', 'Pune', 'Tech Park 7', '500050', '30.0', '81.0', 'Semi-Urban', 'Pune Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('51', 'India', 'Delhi', 'New Delhi', 'New Delhi', 'Railway Colony 7', '500051', '31.1', '81.8', 'Rural', 'New Delhi Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('52', 'India', 'West Bengal', 'Kolkata', 'Kolkata', 'Lake View 7', '500052', '32.2', '82.6', 'Urban', 'Kolkata Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('53', 'India', 'Gujarat', 'Ahmedabad', 'Ahmedabad', 'Old Town 7', '500053', '33.3', '83.4', 'Semi-Urban', 'Ahmedabad Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('54', 'India', 'Rajasthan', 'Jaipur', 'Jaipur', 'Green Avenue 7', '500054', '34.4', '84.2', 'Rural', 'Jaipur Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('55', 'India', 'Uttar Pradesh', 'Lucknow', 'Lucknow', 'University Road 7', '500055', '35.5', '85.0', 'Urban', 'Lucknow Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('56', 'India', 'Andhra Pradesh', 'Visakhapatnam', 'Visakhapatnam', 'Industrial Area 7', '500056', '36.6', '85.8', 'Semi-Urban', 'Visakhapatnam Cyber Police Station', '1', '1', '2026-01-01 09:00:00', NULL),
('57', 'India', 'Odisha', 'Khordha', 'Bhubaneswar', 'Central Market 8', '500057', '37.7', '86.6', 'Rural', 'Bhubaneswar Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('58', 'India', 'Madhya Pradesh', 'Indore', 'Indore', 'Tech Park 8', '500058', '38.8', '87.4', 'Urban', 'Indore Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('59', 'India', 'Bihar', 'Patna', 'Patna', 'Railway Colony 8', '500059', '39.9', '88.2', 'Semi-Urban', 'Patna Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('60', 'India', 'Goa', 'North Goa', 'Panaji', 'Lake View 8', '500060', '8.0', '89.0', 'Rural', 'Panaji Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('61', 'India', 'Telangana', 'Hyderabad', 'Hyderabad', 'Old Town 8', '500061', '9.1', '89.8', 'Urban', 'Hyderabad Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('62', 'India', 'Karnataka', 'Bengaluru Urban', 'Bengaluru', 'Green Avenue 8', '500062', '10.2', '90.6', 'Semi-Urban', 'Bengaluru Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('63', 'India', 'Tamil Nadu', 'Chennai', 'Chennai', 'University Road 8', '500063', '11.3', '91.4', 'Rural', 'Chennai Cyber Police Station', '1', '1', '2026-01-01 09:00:00', NULL),
('64', 'India', 'Kerala', 'Ernakulam', 'Kochi', 'Industrial Area 8', '500064', '12.4', '92.2', 'Urban', 'Kochi Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('65', 'India', 'Maharashtra', 'Pune', 'Pune', 'Central Market 9', '500065', '13.5', '93.0', 'Semi-Urban', 'Pune Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('66', 'India', 'Delhi', 'New Delhi', 'New Delhi', 'Tech Park 9', '500066', '14.6', '93.8', 'Rural', 'New Delhi Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('67', 'India', 'West Bengal', 'Kolkata', 'Kolkata', 'Railway Colony 9', '500067', '15.7', '94.6', 'Urban', 'Kolkata Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('68', 'India', 'Gujarat', 'Ahmedabad', 'Ahmedabad', 'Lake View 9', '500068', '16.8', '95.4', 'Semi-Urban', 'Ahmedabad Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('69', 'India', 'Rajasthan', 'Jaipur', 'Jaipur', 'Old Town 9', '500069', '17.9', '96.2', 'Rural', 'Jaipur Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('70', 'India', 'Uttar Pradesh', 'Lucknow', 'Lucknow', 'Green Avenue 9', '500070', '19.0', '97.0', 'Urban', 'Lucknow Cyber Police Station', '1', '1', '2026-01-01 09:00:00', NULL),
('71', 'India', 'Andhra Pradesh', 'Visakhapatnam', 'Visakhapatnam', 'University Road 9', '500071', '20.1', '97.8', 'Semi-Urban', 'Visakhapatnam Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('72', 'India', 'Odisha', 'Khordha', 'Bhubaneswar', 'Industrial Area 9', '500072', '21.2', '98.6', 'Rural', 'Bhubaneswar Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('73', 'India', 'Madhya Pradesh', 'Indore', 'Indore', 'Central Market 10', '500073', '22.3', '99.4', 'Urban', 'Indore Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('74', 'India', 'Bihar', 'Patna', 'Patna', 'Tech Park 10', '500074', '23.4', '100.2', 'Semi-Urban', 'Patna Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('75', 'India', 'Goa', 'North Goa', 'Panaji', 'Railway Colony 10', '500075', '24.5', '101.0', 'Rural', 'Panaji Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('76', 'India', 'Telangana', 'Hyderabad', 'Hyderabad', 'Lake View 10', '500076', '25.6', '101.8', 'Urban', 'Hyderabad Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('77', 'India', 'Karnataka', 'Bengaluru Urban', 'Bengaluru', 'Old Town 10', '500077', '26.7', '102.6', 'Semi-Urban', 'Bengaluru Cyber Police Station', '1', '1', '2026-01-01 09:00:00', NULL),
('78', 'India', 'Tamil Nadu', 'Chennai', 'Chennai', 'Green Avenue 10', '500078', '27.8', '103.4', 'Rural', 'Chennai Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('79', 'India', 'Kerala', 'Ernakulam', 'Kochi', 'University Road 10', '500079', '28.9', '104.2', 'Urban', 'Kochi Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL),
('80', 'India', 'Maharashtra', 'Pune', 'Pune', 'Industrial Area 10', '500080', '30.0', '73.0', 'Semi-Urban', 'Pune Cyber Police Station', '0', '1', '2026-01-01 09:00:00', NULL);


select * from Location

-- 2. Case_Status 
create table Case_Status
(
 Status_ID        int          primary key,
 Status_Name      varchar(30)  not null unique,
 Description      varchar(200) null,
 Stage_Order      tinyint      not null unique,
 Is_Closed_State  bit          not null default 0,
 Is_Active        bit          not null default 1,
 Created_At       datetime     not null default getdate()
)

insert into Case_Status (Status_ID, Status_Name, Description, Stage_Order, Is_Closed_State, Is_Active, Created_At) values
('1', 'Registered', 'Case stage 1: Registered.', '1', '0', '1', '2026-01-01 09:00:00'),
('2', 'Initial Review', 'Case stage 2: Initial Review.', '2', '0', '1', '2026-01-01 09:00:00'),
('3', 'Identity Verification', 'Case stage 3: Identity Verification.', '3', '0', '1', '2026-01-01 09:00:00'),
('4', 'Victim Verification', 'Case stage 4: Victim Verification.', '4', '0', '1', '2026-01-01 09:00:00'),
('5', 'Document Review', 'Case stage 5: Document Review.', '5', '0', '1', '2026-01-01 09:00:00'),
('6', 'Evidence Collection', 'Case stage 6: Evidence Collection.', '6', '0', '1', '2026-01-01 09:00:00'),
('7', 'Digital Evidence Review', 'Case stage 7: Digital Evidence Review.', '7', '0', '1', '2026-01-01 09:00:00'),
('8', 'Bank Record Review', 'Case stage 8: Bank Record Review.', '8', '0', '1', '2026-01-01 09:00:00'),
('9', 'Telecom Record Review', 'Case stage 9: Telecom Record Review.', '9', '0', '1', '2026-01-01 09:00:00'),
('10', 'Payment Trace Started', 'Case stage 10: Payment Trace Started.', '10', '0', '1', '2026-01-01 09:00:00'),
('11', 'Account Analysis', 'Case stage 11: Account Analysis.', '11', '0', '1', '2026-01-01 09:00:00'),
('12', 'Indicator Analysis', 'Case stage 12: Indicator Analysis.', '12', '0', '1', '2026-01-01 09:00:00'),
('13', 'Pattern Analysis', 'Case stage 13: Pattern Analysis.', '13', '0', '1', '2026-01-01 09:00:00'),
('14', 'Scammer Profiling', 'Case stage 14: Scammer Profiling.', '14', '0', '1', '2026-01-01 09:00:00'),
('15', 'Suspect Identification', 'Case stage 15: Suspect Identification.', '15', '0', '1', '2026-01-01 09:00:00'),
('16', 'Suspect Verification', 'Case stage 16: Suspect Verification.', '16', '0', '1', '2026-01-01 09:00:00'),
('17', 'Account Linking', 'Case stage 17: Account Linking.', '17', '0', '1', '2026-01-01 09:00:00'),
('18', 'Transaction Analysis', 'Case stage 18: Transaction Analysis.', '18', '0', '1', '2026-01-01 09:00:00'),
('19', 'Fund Flow Mapping', 'Case stage 19: Fund Flow Mapping.', '19', '0', '1', '2026-01-01 09:00:00'),
('20', 'Cross Case Comparison', 'Case stage 20: Cross Case Comparison.', '20', '0', '1', '2026-01-01 09:00:00'),
('21', 'Risk Assessment', 'Case stage 21: Risk Assessment.', '21', '0', '1', '2026-01-01 09:00:00'),
('22', 'Alert Generated', 'Case stage 22: Alert Generated.', '22', '0', '1', '2026-01-01 09:00:00'),
('23', 'Investigation Assigned', 'Case stage 23: Investigation Assigned.', '23', '0', '1', '2026-01-01 09:00:00'),
('24', 'Investigation Started', 'Case stage 24: Investigation Started.', '24', '0', '1', '2026-01-01 09:00:00'),
('25', 'Financial Investigation', 'Case stage 25: Financial Investigation.', '25', '0', '1', '2026-01-01 09:00:00'),
('26', 'Cyber Forensic Review', 'Case stage 26: Cyber Forensic Review.', '26', '0', '1', '2026-01-01 09:00:00'),
('27', 'Social Media Review', 'Case stage 27: Social Media Review.', '27', '0', '1', '2026-01-01 09:00:00'),
('28', 'Telecom Analysis', 'Case stage 28: Telecom Analysis.', '28', '0', '1', '2026-01-01 09:00:00'),
('29', 'Field Verification', 'Case stage 29: Field Verification.', '29', '0', '1', '2026-01-01 09:00:00'),
('30', 'Interstate Coordination', 'Case stage 30: Interstate Coordination.', '30', '0', '1', '2026-01-01 09:00:00'),
('31', 'Interagency Coordination', 'Case stage 31: Interagency Coordination.', '31', '0', '1', '2026-01-01 09:00:00'),
('32', 'Legal Review', 'Case stage 32: Legal Review.', '32', '0', '1', '2026-01-01 09:00:00'),
('33', 'Notice Prepared', 'Case stage 33: Notice Prepared.', '33', '0', '1', '2026-01-01 09:00:00'),
('34', 'Notice Issued', 'Case stage 34: Notice Issued.', '34', '0', '1', '2026-01-01 09:00:00'),
('35', 'Statement Recorded', 'Case stage 35: Statement Recorded.', '35', '0', '1', '2026-01-01 09:00:00'),
('36', 'Victim Statement Recorded', 'Case stage 36: Victim Statement Recorded.', '36', '0', '1', '2026-01-01 09:00:00'),
('37', 'Witness Statement Recorded', 'Case stage 37: Witness Statement Recorded.', '37', '0', '1', '2026-01-01 09:00:00'),
('38', 'Suspect Statement Recorded', 'Case stage 38: Suspect Statement Recorded.', '38', '0', '1', '2026-01-01 09:00:00'),
('39', 'Recovery Initiated', 'Case stage 39: Recovery Initiated.', '39', '0', '1', '2026-01-01 09:00:00'),
('40', 'Recovery In Progress', 'Case stage 40: Recovery In Progress.', '40', '0', '1', '2026-01-01 09:00:00'),
('41', 'Account Freeze Requested', 'Case stage 41: Account Freeze Requested.', '41', '0', '1', '2026-01-01 09:00:00'),
('42', 'Account Frozen', 'Case stage 42: Account Frozen.', '42', '0', '1', '2026-01-01 09:00:00'),
('43', 'Bank Reversal Requested', 'Case stage 43: Bank Reversal Requested.', '43', '0', '1', '2026-01-01 09:00:00'),
('44', 'Bank Reversal In Progress', 'Case stage 44: Bank Reversal In Progress.', '44', '0', '1', '2026-01-01 09:00:00'),
('45', 'Court Order Requested', 'Case stage 45: Court Order Requested.', '45', '0', '1', '2026-01-01 09:00:00'),
('46', 'Court Order Received', 'Case stage 46: Court Order Received.', '46', '0', '1', '2026-01-01 09:00:00'),
('47', 'Partial Recovery', 'Case stage 47: Partial Recovery.', '47', '0', '1', '2026-01-01 09:00:00'),
('48', 'Full Recovery', 'Case stage 48: Full Recovery.', '48', '0', '1', '2026-01-01 09:00:00'),
('49', 'Closure Review', 'Case stage 49: Closure Review.', '49', '0', '1', '2026-01-01 09:00:00'),
('50', 'Closure Approved', 'Case stage 50: Closure Approved.', '50', '0', '1', '2026-01-01 09:00:00'),
('51', 'Closed', 'Case stage 51: Closed.', '51', '1', '1', '2026-01-01 09:00:00'),
('52', 'Rejected', 'Case stage 52: Rejected.', '52', '1', '1', '2026-01-01 09:00:00'),
('53', 'False Positive Review', 'Case stage 53: False Positive Review.', '53', '0', '1', '2026-01-01 09:00:00'),
('54', 'False Positive', 'Case stage 54: False Positive.', '54', '1', '1', '2026-01-01 09:00:00'),
('55', 'Duplicate Review', 'Case stage 55: Duplicate Review.', '55', '0', '1', '2026-01-01 09:00:00'),
('56', 'Duplicate Confirmed', 'Case stage 56: Duplicate Confirmed.', '56', '1', '1', '2026-01-01 09:00:00'),
('57', 'Escalated', 'Case stage 57: Escalated.', '57', '0', '1', '2026-01-01 09:00:00'),
('58', 'On Hold', 'Case stage 58: On Hold.', '58', '0', '1', '2026-01-01 09:00:00'),
('59', 'Reopened', 'Case stage 59: Reopened.', '59', '0', '1', '2026-01-01 09:00:00'),
('60', 'Archived', 'Case stage 60: Archived.', '60', '1', '1', '2026-01-01 09:00:00');

select * from Case_Status


-- 3. Scam_Type
create table Scam_Type
(
 Scam_Type_ID          int           primary key,
 Type_Name             varchar(60)   not null unique,
 Category              varchar(15)   not null check (Category in ('Financial','Identity','Social','Cyber','Other')),
 Description           varchar(300)  not null,
 Risk_Level            varchar(8)    not null check (Risk_Level in ('Low','Medium','High','Critical')),
 Trend_Indicator       varchar(8)    not null default 'Stable' check (Trend_Indicator in ('Rising','Stable','Falling')),
 Typical_Channel       varchar(15)   null check (Typical_Channel in ('Call','SMS','Email','Social Media','Website','App','In-Person')),
 Typical_Target_Group  varchar(60)   null,
 Avg_Loss_Estimate     decimal(12,2) null check (Avg_Loss_Estimate >= 0),
 Legal_Section         varchar(60)   null,
 Detection_Tips        varchar(300)  null,
 Prevention_Tips       varchar(300)  null,
 First_Observed_Year   smallint      null check (First_Observed_Year between 1990 and 2100),
 Is_Active             bit           not null default 1,
 Created_At            datetime      not null default getdate(),
 Updated_At            datetime      null
)

insert into  Scam_Type (Scam_Type_ID, Type_Name, Category, Description, Risk_Level, Trend_Indicator, Typical_Channel, Typical_Target_Group, Avg_Loss_Estimate, Legal_Section, Detection_Tips, Prevention_Tips, First_Observed_Year, Is_Active, Created_At, Updated_At) values
('1', 'UPI Phishing 01', 'Financial', 'Fictional upi phishing 01 involving deceptive digital activity.', 'Low', 'Rising', 'Call', 'Senior Citizens', '1775.5', 'Cyber/Fraud Section 101', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2011', '1', '2026-01-01 09:00:00', NULL),
('2', 'Bank Phishing 02', 'Financial', 'Fictional bank phishing 02 involving deceptive digital activity.', 'Medium', 'Stable', 'SMS', 'Online Shoppers', '2051.0', 'Cyber/Fraud Section 102', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2012', '1', '2026-01-01 09:00:00', NULL),
('3', 'Card Phishing 03', 'Financial', 'Fictional card phishing 03 involving deceptive digital activity.', 'High', 'Falling', 'Email', 'Job Seekers', '2326.5', 'Cyber/Fraud Section 103', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2013', '1', '2026-01-01 09:00:00', NULL),
('4', 'Identity Phishing 04', 'Identity', 'Fictional identity phishing 04 involving deceptive digital activity.', 'Critical', 'Rising', 'Social Media', 'Small Businesses', '2602.0', 'Cyber/Fraud Section 104', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2014', '1', '2026-01-01 09:00:00', NULL),
('5', 'Social Media Phishing 05', 'Social', 'Fictional social media phishing 05 involving deceptive digital activity.', 'Low', 'Stable', 'Website', 'Students', '2877.5', 'Cyber/Fraud Section 105', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2015', '1', '2026-01-01 09:00:00', NULL),
('6', 'Online Phishing 06', 'Cyber', 'Fictional online phishing 06 involving deceptive digital activity.', 'Medium', 'Falling', 'App', 'Senior Citizens', '3153.0', 'Cyber/Fraud Section 106', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2016', '1', '2026-01-01 09:00:00', NULL),
('7', 'Email Phishing 07', 'Cyber', 'Fictional email phishing 07 involving deceptive digital activity.', 'High', 'Rising', 'In-Person', 'Online Shoppers', '3428.5', 'Cyber/Fraud Section 107', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2017', '1', '2026-01-01 09:00:00', NULL),
('8', 'Investment Phishing 08', 'Other', 'Fictional investment phishing 08 involving deceptive digital activity.', 'Critical', 'Stable', 'Call', 'Job Seekers', '3704.0', 'Cyber/Fraud Section 108', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2018', '1', '2026-01-01 09:00:00', NULL),
('9', 'UPI Impersonation 09', 'Financial', 'Fictional upi impersonation 09 involving deceptive digital activity.', 'Low', 'Falling', 'SMS', 'Small Businesses', '3979.5', 'Cyber/Fraud Section 109', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2019', '1', '2026-01-01 09:00:00', NULL),
('10', 'Bank Impersonation 10', 'Financial', 'Fictional bank impersonation 10 involving deceptive digital activity.', 'Medium', 'Rising', 'Email', 'Students', '4255.0', 'Cyber/Fraud Section 110', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2020', '1', '2026-01-01 09:00:00', NULL),
('11', 'Card Impersonation 11', 'Financial', 'Fictional card impersonation 11 involving deceptive digital activity.', 'High', 'Stable', 'Social Media', 'Senior Citizens', '4530.5', 'Cyber/Fraud Section 111', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2021', '1', '2026-01-01 09:00:00', NULL),
('12', 'Identity Impersonation 12', 'Identity', 'Fictional identity impersonation 12 involving deceptive digital activity.', 'Critical', 'Falling', 'Website', 'Online Shoppers', '4806.0', 'Cyber/Fraud Section 112', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2022', '1', '2026-01-01 09:00:00', NULL),
('13', 'Social Media Impersonation 13', 'Social', 'Fictional social media impersonation 13 involving deceptive digital activity.', 'Low', 'Rising', 'App', 'Job Seekers', '5081.5', 'Cyber/Fraud Section 113', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2023', '1', '2026-01-01 09:00:00', NULL),
('14', 'Online Impersonation 14', 'Cyber', 'Fictional online impersonation 14 involving deceptive digital activity.', 'Medium', 'Stable', 'In-Person', 'Small Businesses', '5357.0', 'Cyber/Fraud Section 114', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2024', '1', '2026-01-01 09:00:00', NULL),
('15', 'Email Impersonation 15', 'Cyber', 'Fictional email impersonation 15 involving deceptive digital activity.', 'High', 'Falling', 'Call', 'Students', '5632.5', 'Cyber/Fraud Section 115', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2025', '1', '2026-01-01 09:00:00', NULL),
('16', 'Investment Impersonation 16', 'Other', 'Fictional investment impersonation 16 involving deceptive digital activity.', 'Critical', 'Rising', 'SMS', 'Senior Citizens', '5908.0', 'Cyber/Fraud Section 116', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2010', '1', '2026-01-01 09:00:00', NULL),
('17', 'UPI Fraud 17', 'Financial', 'Fictional upi fraud 17 involving deceptive digital activity.', 'Low', 'Stable', 'Email', 'Online Shoppers', '6183.5', 'Cyber/Fraud Section 117', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2011', '1', '2026-01-01 09:00:00', NULL),
('18', 'Bank Fraud 18', 'Financial', 'Fictional bank fraud 18 involving deceptive digital activity.', 'Medium', 'Falling', 'Social Media', 'Job Seekers', '6459.0', 'Cyber/Fraud Section 118', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2012', '1', '2026-01-01 09:00:00', NULL),
('19', 'Card Fraud 19', 'Financial', 'Fictional card fraud 19 involving deceptive digital activity.', 'High', 'Rising', 'Website', 'Small Businesses', '6734.5', 'Cyber/Fraud Section 119', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2013', '1', '2026-01-01 09:00:00', NULL),
('20', 'Identity Fraud 20', 'Identity', 'Fictional identity fraud 20 involving deceptive digital activity.', 'Critical', 'Stable', 'App', 'Students', '7010.0', 'Cyber/Fraud Section 120', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2014', '1', '2026-01-01 09:00:00', NULL),
('21', 'Social Media Fraud 21', 'Social', 'Fictional social media fraud 21 involving deceptive digital activity.', 'Low', 'Falling', 'In-Person', 'Senior Citizens', '7285.5', 'Cyber/Fraud Section 121', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2015', '1', '2026-01-01 09:00:00', NULL),
('22', 'Online Fraud 22', 'Cyber', 'Fictional online fraud 22 involving deceptive digital activity.', 'Medium', 'Rising', 'Call', 'Online Shoppers', '7561.0', 'Cyber/Fraud Section 122', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2016', '1', '2026-01-01 09:00:00', NULL),
('23', 'Email Fraud 23', 'Cyber', 'Fictional email fraud 23 involving deceptive digital activity.', 'High', 'Stable', 'SMS', 'Job Seekers', '7836.5', 'Cyber/Fraud Section 123', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2017', '1', '2026-01-01 09:00:00', NULL),
('24', 'Investment Fraud 24', 'Other', 'Fictional investment fraud 24 involving deceptive digital activity.', 'Critical', 'Falling', 'Email', 'Small Businesses', '8112.0', 'Cyber/Fraud Section 124', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2018', '1', '2026-01-01 09:00:00', NULL),
('25', 'UPI Scam 25', 'Financial', 'Fictional upi scam 25 involving deceptive digital activity.', 'Low', 'Rising', 'Social Media', 'Students', '8387.5', 'Cyber/Fraud Section 125', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2019', '1', '2026-01-01 09:00:00', NULL),
('26', 'Bank Scam 26', 'Financial', 'Fictional bank scam 26 involving deceptive digital activity.', 'Medium', 'Stable', 'Website', 'Senior Citizens', '8663.0', 'Cyber/Fraud Section 126', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2020', '1', '2026-01-01 09:00:00', NULL),
('27', 'Card Scam 27', 'Financial', 'Fictional card scam 27 involving deceptive digital activity.', 'High', 'Falling', 'App', 'Online Shoppers', '8938.5', 'Cyber/Fraud Section 127', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2021', '1', '2026-01-01 09:00:00', NULL),
('28', 'Identity Scam 28', 'Identity', 'Fictional identity scam 28 involving deceptive digital activity.', 'Critical', 'Rising', 'In-Person', 'Job Seekers', '9214.0', 'Cyber/Fraud Section 128', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2022', '1', '2026-01-01 09:00:00', NULL),
('29', 'Social Media Scam 29', 'Social', 'Fictional social media scam 29 involving deceptive digital activity.', 'Low', 'Stable', 'Call', 'Small Businesses', '9489.5', 'Cyber/Fraud Section 129', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2023', '1', '2026-01-01 09:00:00', NULL),
('30', 'Online Scam 30', 'Cyber', 'Fictional online scam 30 involving deceptive digital activity.', 'Medium', 'Falling', 'SMS', 'Students', '9765.0', 'Cyber/Fraud Section 130', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2024', '1', '2026-01-01 09:00:00', NULL),
('31', 'Email Scam 31', 'Cyber', 'Fictional email scam 31 involving deceptive digital activity.', 'High', 'Rising', 'Email', 'Senior Citizens', '10040.5', 'Cyber/Fraud Section 131', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2025', '1', '2026-01-01 09:00:00', NULL),
('32', 'Investment Scam 32', 'Other', 'Fictional investment scam 32 involving deceptive digital activity.', 'Critical', 'Stable', 'Social Media', 'Online Shoppers', '10316.0', 'Cyber/Fraud Section 132', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2010', '1', '2026-01-01 09:00:00', NULL),
('33', 'UPI Attack 33', 'Financial', 'Fictional upi attack 33 involving deceptive digital activity.', 'Low', 'Falling', 'Website', 'Job Seekers', '10591.5', 'Cyber/Fraud Section 133', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2011', '1', '2026-01-01 09:00:00', NULL),
('34', 'Bank Attack 34', 'Financial', 'Fictional bank attack 34 involving deceptive digital activity.', 'Medium', 'Rising', 'App', 'Small Businesses', '10867.0', 'Cyber/Fraud Section 134', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2012', '1', '2026-01-01 09:00:00', NULL),
('35', 'Card Attack 35', 'Financial', 'Fictional card attack 35 involving deceptive digital activity.', 'High', 'Stable', 'In-Person', 'Students', '11142.5', 'Cyber/Fraud Section 135', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2013', '1', '2026-01-01 09:00:00', NULL),
('36', 'Identity Attack 36', 'Identity', 'Fictional identity attack 36 involving deceptive digital activity.', 'Critical', 'Falling', 'Call', 'Senior Citizens', '11418.0', 'Cyber/Fraud Section 136', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2014', '1', '2026-01-01 09:00:00', NULL),
('37', 'Social Media Attack 37', 'Social', 'Fictional social media attack 37 involving deceptive digital activity.', 'Low', 'Rising', 'SMS', 'Online Shoppers', '11693.5', 'Cyber/Fraud Section 137', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2015', '1', '2026-01-01 09:00:00', NULL),
('38', 'Online Attack 38', 'Cyber', 'Fictional online attack 38 involving deceptive digital activity.', 'Medium', 'Stable', 'Email', 'Job Seekers', '11969.0', 'Cyber/Fraud Section 138', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2016', '1', '2026-01-01 09:00:00', NULL),
('39', 'Email Attack 39', 'Cyber', 'Fictional email attack 39 involving deceptive digital activity.', 'High', 'Falling', 'Social Media', 'Small Businesses', '12244.5', 'Cyber/Fraud Section 139', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2017', '1', '2026-01-01 09:00:00', NULL),
('40', 'Investment Attack 40', 'Other', 'Fictional investment attack 40 involving deceptive digital activity.', 'Critical', 'Rising', 'Website', 'Students', '12520.0', 'Cyber/Fraud Section 140', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2018', '1', '2026-01-01 09:00:00', NULL),
('41', 'UPI Deception 41', 'Financial', 'Fictional upi deception 41 involving deceptive digital activity.', 'Low', 'Stable', 'App', 'Senior Citizens', '12795.5', 'Cyber/Fraud Section 141', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2019', '1', '2026-01-01 09:00:00', NULL),
('42', 'Bank Deception 42', 'Financial', 'Fictional bank deception 42 involving deceptive digital activity.', 'Medium', 'Falling', 'In-Person', 'Online Shoppers', '13071.0', 'Cyber/Fraud Section 142', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2020', '1', '2026-01-01 09:00:00', NULL),
('43', 'Card Deception 43', 'Financial', 'Fictional card deception 43 involving deceptive digital activity.', 'High', 'Rising', 'Call', 'Job Seekers', '13346.5', 'Cyber/Fraud Section 143', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2021', '1', '2026-01-01 09:00:00', NULL),
('44', 'Identity Deception 44', 'Identity', 'Fictional identity deception 44 involving deceptive digital activity.', 'Critical', 'Stable', 'SMS', 'Small Businesses', '13622.0', 'Cyber/Fraud Section 144', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2022', '1', '2026-01-01 09:00:00', NULL),
('45', 'Social Media Deception 45', 'Social', 'Fictional social media deception 45 involving deceptive digital activity.', 'Low', 'Falling', 'Email', 'Students', '13897.5', 'Cyber/Fraud Section 145', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2023', '1', '2026-01-01 09:00:00', NULL),
('46', 'Online Deception 46', 'Cyber', 'Fictional online deception 46 involving deceptive digital activity.', 'Medium', 'Rising', 'Social Media', 'Senior Citizens', '14173.0', 'Cyber/Fraud Section 146', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2024', '1', '2026-01-01 09:00:00', NULL),
('47', 'Email Deception 47', 'Cyber', 'Fictional email deception 47 involving deceptive digital activity.', 'High', 'Stable', 'Website', 'Online Shoppers', '14448.5', 'Cyber/Fraud Section 147', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2025', '1', '2026-01-01 09:00:00', NULL),
('48', 'Investment Deception 48', 'Other', 'Fictional investment deception 48 involving deceptive digital activity.', 'Critical', 'Falling', 'App', 'Job Seekers', '14724.0', 'Cyber/Fraud Section 148', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2010', '1', '2026-01-01 09:00:00', NULL),
('49', 'UPI Extortion 49', 'Financial', 'Fictional upi extortion 49 involving deceptive digital activity.', 'Low', 'Rising', 'In-Person', 'Small Businesses', '14999.5', 'Cyber/Fraud Section 149', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2011', '1', '2026-01-01 09:00:00', NULL),
('50', 'Bank Extortion 50', 'Financial', 'Fictional bank extortion 50 involving deceptive digital activity.', 'Medium', 'Stable', 'Call', 'Students', '15275.0', 'Cyber/Fraud Section 150', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2012', '1', '2026-01-01 09:00:00', NULL),
('51', 'Card Extortion 51', 'Financial', 'Fictional card extortion 51 involving deceptive digital activity.', 'High', 'Falling', 'SMS', 'Senior Citizens', '15550.5', 'Cyber/Fraud Section 151', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2013', '1', '2026-01-01 09:00:00', NULL),
('52', 'Identity Extortion 52', 'Identity', 'Fictional identity extortion 52 involving deceptive digital activity.', 'Critical', 'Rising', 'Email', 'Online Shoppers', '15826.0', 'Cyber/Fraud Section 152', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2014', '1', '2026-01-01 09:00:00', NULL),
('53', 'Social Media Extortion 53', 'Social', 'Fictional social media extortion 53 involving deceptive digital activity.', 'Low', 'Stable', 'Social Media', 'Job Seekers', '16101.5', 'Cyber/Fraud Section 153', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2015', '1', '2026-01-01 09:00:00', NULL),
('54', 'Online Extortion 54', 'Cyber', 'Fictional online extortion 54 involving deceptive digital activity.', 'Medium', 'Falling', 'Website', 'Small Businesses', '16377.0', 'Cyber/Fraud Section 154', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2016', '1', '2026-01-01 09:00:00', NULL),
('55', 'Email Extortion 55', 'Cyber', 'Fictional email extortion 55 involving deceptive digital activity.', 'High', 'Rising', 'App', 'Students', '16652.5', 'Cyber/Fraud Section 155', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2017', '1', '2026-01-01 09:00:00', NULL),
('56', 'Investment Extortion 56', 'Other', 'Fictional investment extortion 56 involving deceptive digital activity.', 'Critical', 'Stable', 'In-Person', 'Senior Citizens', '16928.0', 'Cyber/Fraud Section 156', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2018', '1', '2026-01-01 09:00:00', NULL),
('57', 'UPI Manipulation 57', 'Financial', 'Fictional upi manipulation 57 involving deceptive digital activity.', 'Low', 'Falling', 'Call', 'Online Shoppers', '17203.5', 'Cyber/Fraud Section 157', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2019', '1', '2026-01-01 09:00:00', NULL),
('58', 'Bank Manipulation 58', 'Financial', 'Fictional bank manipulation 58 involving deceptive digital activity.', 'Medium', 'Rising', 'SMS', 'Job Seekers', '17479.0', 'Cyber/Fraud Section 158', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2020', '1', '2026-01-01 09:00:00', NULL),
('59', 'Card Manipulation 59', 'Financial', 'Fictional card manipulation 59 involving deceptive digital activity.', 'High', 'Stable', 'Email', 'Small Businesses', '17754.5', 'Cyber/Fraud Section 159', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2021', '1', '2026-01-01 09:00:00', NULL),
('60', 'Identity Manipulation 60', 'Identity', 'Fictional identity manipulation 60 involving deceptive digital activity.', 'Critical', 'Falling', 'Social Media', 'Students', '18030.0', 'Cyber/Fraud Section 160', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2022', '1', '2026-01-01 09:00:00', NULL),
('61', 'Social Media Manipulation 61', 'Social', 'Fictional social media manipulation 61 involving deceptive digital activity.', 'Low', 'Rising', 'Website', 'Senior Citizens', '18305.5', 'Cyber/Fraud Section 161', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2023', '1', '2026-01-01 09:00:00', NULL),
('62', 'Online Manipulation 62', 'Cyber', 'Fictional online manipulation 62 involving deceptive digital activity.', 'Medium', 'Stable', 'App', 'Online Shoppers', '18581.0', 'Cyber/Fraud Section 162', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2024', '1', '2026-01-01 09:00:00', NULL),
('63', 'Email Manipulation 63', 'Cyber', 'Fictional email manipulation 63 involving deceptive digital activity.', 'High', 'Falling', 'In-Person', 'Job Seekers', '18856.5', 'Cyber/Fraud Section 163', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2025', '1', '2026-01-01 09:00:00', NULL),
('64', 'Investment Manipulation 64', 'Other', 'Fictional investment manipulation 64 involving deceptive digital activity.', 'Critical', 'Rising', 'Call', 'Small Businesses', '19132.0', 'Cyber/Fraud Section 164', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2010', '1', '2026-01-01 09:00:00', NULL),
('65', 'UPI Theft 65', 'Financial', 'Fictional upi theft 65 involving deceptive digital activity.', 'Low', 'Stable', 'SMS', 'Students', '19407.5', 'Cyber/Fraud Section 165', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2011', '1', '2026-01-01 09:00:00', NULL),
('66', 'Bank Theft 66', 'Financial', 'Fictional bank theft 66 involving deceptive digital activity.', 'Medium', 'Falling', 'Email', 'Senior Citizens', '19683.0', 'Cyber/Fraud Section 166', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2012', '1', '2026-01-01 09:00:00', NULL),
('67', 'Card Theft 67', 'Financial', 'Fictional card theft 67 involving deceptive digital activity.', 'High', 'Rising', 'Social Media', 'Online Shoppers', '19958.5', 'Cyber/Fraud Section 167', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2013', '1', '2026-01-01 09:00:00', NULL),
('68', 'Identity Theft 68', 'Identity', 'Fictional identity theft 68 involving deceptive digital activity.', 'Critical', 'Stable', 'Website', 'Job Seekers', '20234.0', 'Cyber/Fraud Section 168', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2014', '1', '2026-01-01 09:00:00', NULL),
('69', 'Social Media Theft 69', 'Social', 'Fictional social media theft 69 involving deceptive digital activity.', 'Low', 'Falling', 'App', 'Small Businesses', '20509.5', 'Cyber/Fraud Section 169', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2015', '1', '2026-01-01 09:00:00', NULL),
('70', 'Online Theft 70', 'Cyber', 'Fictional online theft 70 involving deceptive digital activity.', 'Medium', 'Rising', 'In-Person', 'Students', '20785.0', 'Cyber/Fraud Section 170', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2016', '1', '2026-01-01 09:00:00', NULL),
('71', 'Email Theft 71', 'Cyber', 'Fictional email theft 71 involving deceptive digital activity.', 'High', 'Stable', 'Call', 'Senior Citizens', '21060.5', 'Cyber/Fraud Section 171', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2017', '1', '2026-01-01 09:00:00', NULL),
('72', 'Investment Theft 72', 'Other', 'Fictional investment theft 72 involving deceptive digital activity.', 'Critical', 'Falling', 'SMS', 'Online Shoppers', '21336.0', 'Cyber/Fraud Section 172', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2018', '1', '2026-01-01 09:00:00', NULL),
('73', 'UPI Abuse 73', 'Financial', 'Fictional upi abuse 73 involving deceptive digital activity.', 'Low', 'Rising', 'Email', 'Job Seekers', '21611.5', 'Cyber/Fraud Section 173', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2019', '1', '2026-01-01 09:00:00', NULL),
('74', 'Bank Abuse 74', 'Financial', 'Fictional bank abuse 74 involving deceptive digital activity.', 'Medium', 'Stable', 'Social Media', 'Small Businesses', '21887.0', 'Cyber/Fraud Section 174', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2020', '1', '2026-01-01 09:00:00', NULL),
('75', 'Card Abuse 75', 'Financial', 'Fictional card abuse 75 involving deceptive digital activity.', 'High', 'Falling', 'Website', 'Students', '22162.5', 'Cyber/Fraud Section 175', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2021', '1', '2026-01-01 09:00:00', NULL),
('76', 'Identity Abuse 76', 'Identity', 'Fictional identity abuse 76 involving deceptive digital activity.', 'Critical', 'Rising', 'App', 'Senior Citizens', '22438.0', 'Cyber/Fraud Section 176', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2022', '1', '2026-01-01 09:00:00', NULL),
('77', 'Social Media Abuse 77', 'Social', 'Fictional social media abuse 77 involving deceptive digital activity.', 'Low', 'Stable', 'In-Person', 'Online Shoppers', '22713.5', 'Cyber/Fraud Section 177', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2023', '1', '2026-01-01 09:00:00', NULL),
('78', 'Online Abuse 78', 'Cyber', 'Fictional online abuse 78 involving deceptive digital activity.', 'Medium', 'Falling', 'Call', 'Job Seekers', '22989.0', 'Cyber/Fraud Section 178', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2024', '1', '2026-01-01 09:00:00', NULL),
('79', 'Email Abuse 79', 'Cyber', 'Fictional email abuse 79 involving deceptive digital activity.', 'High', 'Rising', 'SMS', 'Small Businesses', '23264.5', 'Cyber/Fraud Section 179', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2025', '1', '2026-01-01 09:00:00', NULL),
('80', 'Investment Abuse 80', 'Other', 'Fictional investment abuse 80 involving deceptive digital activity.', 'Critical', 'Stable', 'Email', 'Students', '23540.0', 'Cyber/Fraud Section 180', 'Verify the sender and transaction before responding.', 'Use official channels and enable account security controls.', '2010', '1', '2026-01-01 09:00:00', NULL);

select * from Scam_Type


-- 4. Scam_Method
create table Scam_Method
(
 Method_ID                 int          primary key,
 Method_Name               varchar(60)  not null unique,
 Category                  varchar(20)  not null check (Category in ('Phishing','Vishing','Smishing','Impersonation','Malware','Social Engineering','Other')),
 Description               varchar(300) not null,
 Medium                    varchar(15)  not null check (Medium in ('Call','SMS','Email','Social Media','Website','App','In-Person')),
 Uses_Social_Engineering   bit          not null default 0,
 Uses_Malware              bit          not null default 0,
 Needs_Victim_Action       bit          not null default 1,
 Detection_Difficulty      varchar(6)   not null default 'Medium' check (Detection_Difficulty in ('Low','Medium','High')),
 Typical_Duration_Minutes  int          null check (Typical_Duration_Minutes > 0),
 Example_Script            varchar(400) null,
 Countermeasure            varchar(300) null,
 Reference_URL             varchar(300) null,
 Is_Active                 bit          not null default 1,
 Created_At                datetime     not null default getdate(),
 Updated_At                datetime     null
)

insert into Scam_Method (Method_ID, Method_Name, Category, Description, Medium, Uses_Social_Engineering, Uses_Malware, Needs_Victim_Action, Detection_Difficulty, Typical_Duration_Minutes, Example_Script, Countermeasure, Reference_URL, Is_Active, Created_At, Updated_At) values
('1', 'Phishing Method 01', 'Phishing', 'Fictional phishing technique using call.', 'Call', '0', '0', '1', 'Low', '6', 'This is a fictional example script for method 1.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/1', '1', '2026-01-01 09:00:00', NULL),
('2', 'Vishing Method 02', 'Vishing', 'Fictional vishing technique using sms.', 'SMS', '1', '0', '1', 'Medium', '7', 'This is a fictional example script for method 2.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/2', '1', '2026-01-01 09:00:00', NULL),
('3', 'Smishing Method 03', 'Smishing', 'Fictional smishing technique using email.', 'Email', '0', '0', '1', 'High', '8', 'This is a fictional example script for method 3.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/3', '1', '2026-01-01 09:00:00', NULL),
('4', 'Impersonation Method 04', 'Impersonation', 'Fictional impersonation technique using social media.', 'Social Media', '1', '0', '1', 'Low', '9', 'This is a fictional example script for method 4.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/4', '1', '2026-01-01 09:00:00', NULL),
('5', 'Malware Method 05', 'Malware', 'Fictional malware technique using website.', 'Website', '0', '1', '1', 'Medium', '10', 'This is a fictional example script for method 5.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/5', '1', '2026-01-01 09:00:00', NULL),
('6', 'Social Engineering Method 06', 'Social Engineering', 'Fictional social engineering technique using app.', 'App', '1', '0', '1', 'High', '11', 'This is a fictional example script for method 6.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/6', '1', '2026-01-01 09:00:00', NULL),
('7', 'Other Method 07', 'Other', 'Fictional other technique using in-person.', 'In-Person', '0', '0', '1', 'Low', '12', 'This is a fictional example script for method 7.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/7', '1', '2026-01-01 09:00:00', NULL),
('8', 'Phishing Method 08', 'Phishing', 'Fictional phishing technique using call.', 'Call', '0', '0', '1', 'Medium', '13', 'This is a fictional example script for method 8.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/8', '1', '2026-01-01 09:00:00', NULL),
('9', 'Vishing Method 09', 'Vishing', 'Fictional vishing technique using sms.', 'SMS', '1', '0', '1', 'High', '14', 'This is a fictional example script for method 9.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/9', '1', '2026-01-01 09:00:00', NULL),
('10', 'Smishing Method 10', 'Smishing', 'Fictional smishing technique using email.', 'Email', '0', '0', '1', 'Low', '15', 'This is a fictional example script for method 10.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/10', '1', '2026-01-01 09:00:00', NULL),
('11', 'Impersonation Method 11', 'Impersonation', 'Fictional impersonation technique using social media.', 'Social Media', '1', '0', '1', 'Medium', '16', 'This is a fictional example script for method 11.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/11', '1', '2026-01-01 09:00:00', NULL),
('12', 'Malware Method 12', 'Malware', 'Fictional malware technique using website.', 'Website', '0', '1', '1', 'High', '17', 'This is a fictional example script for method 12.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/12', '1', '2026-01-01 09:00:00', NULL),
('13', 'Social Engineering Method 13', 'Social Engineering', 'Fictional social engineering technique using app.', 'App', '1', '0', '1', 'Low', '18', 'This is a fictional example script for method 13.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/13', '1', '2026-01-01 09:00:00', NULL),
('14', 'Other Method 14', 'Other', 'Fictional other technique using in-person.', 'In-Person', '0', '0', '1', 'Medium', '19', 'This is a fictional example script for method 14.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/14', '1', '2026-01-01 09:00:00', NULL),
('15', 'Phishing Method 15', 'Phishing', 'Fictional phishing technique using call.', 'Call', '0', '0', '1', 'High', '20', 'This is a fictional example script for method 15.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/15', '1', '2026-01-01 09:00:00', NULL),
('16', 'Vishing Method 16', 'Vishing', 'Fictional vishing technique using sms.', 'SMS', '1', '0', '1', 'Low', '21', 'This is a fictional example script for method 16.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/16', '1', '2026-01-01 09:00:00', NULL),
('17', 'Smishing Method 17', 'Smishing', 'Fictional smishing technique using email.', 'Email', '0', '0', '1', 'Medium', '22', 'This is a fictional example script for method 17.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/17', '1', '2026-01-01 09:00:00', NULL),
('18', 'Impersonation Method 18', 'Impersonation', 'Fictional impersonation technique using social media.', 'Social Media', '1', '0', '1', 'High', '23', 'This is a fictional example script for method 18.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/18', '1', '2026-01-01 09:00:00', NULL),
('19', 'Malware Method 19', 'Malware', 'Fictional malware technique using website.', 'Website', '0', '1', '1', 'Low', '24', 'This is a fictional example script for method 19.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/19', '1', '2026-01-01 09:00:00', NULL),
('20', 'Social Engineering Method 20', 'Social Engineering', 'Fictional social engineering technique using app.', 'App', '1', '0', '1', 'Medium', '25', 'This is a fictional example script for method 20.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/20', '1', '2026-01-01 09:00:00', NULL),
('21', 'Other Method 21', 'Other', 'Fictional other technique using in-person.', 'In-Person', '0', '0', '1', 'High', '26', 'This is a fictional example script for method 21.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/21', '1', '2026-01-01 09:00:00', NULL),
('22', 'Phishing Method 22', 'Phishing', 'Fictional phishing technique using call.', 'Call', '0', '0', '1', 'Low', '27', 'This is a fictional example script for method 22.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/22', '1', '2026-01-01 09:00:00', NULL),
('23', 'Vishing Method 23', 'Vishing', 'Fictional vishing technique using sms.', 'SMS', '1', '0', '1', 'Medium', '28', 'This is a fictional example script for method 23.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/23', '1', '2026-01-01 09:00:00', NULL),
('24', 'Smishing Method 24', 'Smishing', 'Fictional smishing technique using email.', 'Email', '0', '0', '1', 'High', '29', 'This is a fictional example script for method 24.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/24', '1', '2026-01-01 09:00:00', NULL),
('25', 'Impersonation Method 25', 'Impersonation', 'Fictional impersonation technique using social media.', 'Social Media', '1', '0', '1', 'Low', '30', 'This is a fictional example script for method 25.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/25', '1', '2026-01-01 09:00:00', NULL),
('26', 'Malware Method 26', 'Malware', 'Fictional malware technique using website.', 'Website', '0', '1', '1', 'Medium', '31', 'This is a fictional example script for method 26.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/26', '1', '2026-01-01 09:00:00', NULL),
('27', 'Social Engineering Method 27', 'Social Engineering', 'Fictional social engineering technique using app.', 'App', '1', '0', '1', 'High', '32', 'This is a fictional example script for method 27.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/27', '1', '2026-01-01 09:00:00', NULL),
('28', 'Other Method 28', 'Other', 'Fictional other technique using in-person.', 'In-Person', '0', '0', '1', 'Low', '33', 'This is a fictional example script for method 28.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/28', '1', '2026-01-01 09:00:00', NULL),
('29', 'Phishing Method 29', 'Phishing', 'Fictional phishing technique using call.', 'Call', '0', '0', '1', 'Medium', '34', 'This is a fictional example script for method 29.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/29', '1', '2026-01-01 09:00:00', NULL),
('30', 'Vishing Method 30', 'Vishing', 'Fictional vishing technique using sms.', 'SMS', '1', '0', '1', 'High', '35', 'This is a fictional example script for method 30.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/30', '1', '2026-01-01 09:00:00', NULL),
('31', 'Smishing Method 31', 'Smishing', 'Fictional smishing technique using email.', 'Email', '0', '0', '1', 'Low', '36', 'This is a fictional example script for method 31.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/31', '1', '2026-01-01 09:00:00', NULL),
('32', 'Impersonation Method 32', 'Impersonation', 'Fictional impersonation technique using social media.', 'Social Media', '1', '0', '1', 'Medium', '37', 'This is a fictional example script for method 32.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/32', '1', '2026-01-01 09:00:00', NULL),
('33', 'Malware Method 33', 'Malware', 'Fictional malware technique using website.', 'Website', '0', '1', '1', 'High', '38', 'This is a fictional example script for method 33.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/33', '1', '2026-01-01 09:00:00', NULL),
('34', 'Social Engineering Method 34', 'Social Engineering', 'Fictional social engineering technique using app.', 'App', '1', '0', '1', 'Low', '39', 'This is a fictional example script for method 34.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/34', '1', '2026-01-01 09:00:00', NULL),
('35', 'Other Method 35', 'Other', 'Fictional other technique using in-person.', 'In-Person', '0', '0', '1', 'Medium', '40', 'This is a fictional example script for method 35.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/35', '1', '2026-01-01 09:00:00', NULL),
('36', 'Phishing Method 36', 'Phishing', 'Fictional phishing technique using call.', 'Call', '0', '0', '1', 'High', '41', 'This is a fictional example script for method 36.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/36', '1', '2026-01-01 09:00:00', NULL),
('37', 'Vishing Method 37', 'Vishing', 'Fictional vishing technique using sms.', 'SMS', '1', '0', '1', 'Low', '42', 'This is a fictional example script for method 37.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/37', '1', '2026-01-01 09:00:00', NULL),
('38', 'Smishing Method 38', 'Smishing', 'Fictional smishing technique using email.', 'Email', '0', '0', '1', 'Medium', '43', 'This is a fictional example script for method 38.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/38', '1', '2026-01-01 09:00:00', NULL),
('39', 'Impersonation Method 39', 'Impersonation', 'Fictional impersonation technique using social media.', 'Social Media', '1', '0', '1', 'High', '44', 'This is a fictional example script for method 39.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/39', '1', '2026-01-01 09:00:00', NULL),
('40', 'Malware Method 40', 'Malware', 'Fictional malware technique using website.', 'Website', '0', '1', '1', 'Low', '45', 'This is a fictional example script for method 40.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/40', '1', '2026-01-01 09:00:00', NULL),
('41', 'Social Engineering Method 41', 'Social Engineering', 'Fictional social engineering technique using app.', 'App', '1', '0', '1', 'Medium', '46', 'This is a fictional example script for method 41.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/41', '1', '2026-01-01 09:00:00', NULL),
('42', 'Other Method 42', 'Other', 'Fictional other technique using in-person.', 'In-Person', '0', '0', '1', 'High', '47', 'This is a fictional example script for method 42.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/42', '1', '2026-01-01 09:00:00', NULL),
('43', 'Phishing Method 43', 'Phishing', 'Fictional phishing technique using call.', 'Call', '0', '0', '1', 'Low', '48', 'This is a fictional example script for method 43.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/43', '1', '2026-01-01 09:00:00', NULL),
('44', 'Vishing Method 44', 'Vishing', 'Fictional vishing technique using sms.', 'SMS', '1', '0', '1', 'Medium', '49', 'This is a fictional example script for method 44.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/44', '1', '2026-01-01 09:00:00', NULL),
('45', 'Smishing Method 45', 'Smishing', 'Fictional smishing technique using email.', 'Email', '0', '0', '1', 'High', '50', 'This is a fictional example script for method 45.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/45', '1', '2026-01-01 09:00:00', NULL),
('46', 'Impersonation Method 46', 'Impersonation', 'Fictional impersonation technique using social media.', 'Social Media', '1', '0', '1', 'Low', '51', 'This is a fictional example script for method 46.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/46', '1', '2026-01-01 09:00:00', NULL),
('47', 'Malware Method 47', 'Malware', 'Fictional malware technique using website.', 'Website', '0', '1', '1', 'Medium', '52', 'This is a fictional example script for method 47.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/47', '1', '2026-01-01 09:00:00', NULL),
('48', 'Social Engineering Method 48', 'Social Engineering', 'Fictional social engineering technique using app.', 'App', '1', '0', '1', 'High', '53', 'This is a fictional example script for method 48.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/48', '1', '2026-01-01 09:00:00', NULL),
('49', 'Other Method 49', 'Other', 'Fictional other technique using in-person.', 'In-Person', '0', '0', '1', 'Low', '54', 'This is a fictional example script for method 49.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/49', '1', '2026-01-01 09:00:00', NULL),
('50', 'Phishing Method 50', 'Phishing', 'Fictional phishing technique using call.', 'Call', '0', '0', '1', 'Medium', '55', 'This is a fictional example script for method 50.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/50', '1', '2026-01-01 09:00:00', NULL),
('51', 'Vishing Method 51', 'Vishing', 'Fictional vishing technique using sms.', 'SMS', '1', '0', '1', 'High', '56', 'This is a fictional example script for method 51.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/51', '1', '2026-01-01 09:00:00', NULL),
('52', 'Smishing Method 52', 'Smishing', 'Fictional smishing technique using email.', 'Email', '0', '0', '1', 'Low', '57', 'This is a fictional example script for method 52.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/52', '1', '2026-01-01 09:00:00', NULL),
('53', 'Impersonation Method 53', 'Impersonation', 'Fictional impersonation technique using social media.', 'Social Media', '1', '0', '1', 'Medium', '58', 'This is a fictional example script for method 53.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/53', '1', '2026-01-01 09:00:00', NULL),
('54', 'Malware Method 54', 'Malware', 'Fictional malware technique using website.', 'Website', '0', '1', '1', 'High', '59', 'This is a fictional example script for method 54.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/54', '1', '2026-01-01 09:00:00', NULL),
('55', 'Social Engineering Method 55', 'Social Engineering', 'Fictional social engineering technique using app.', 'App', '1', '0', '1', 'Low', '5', 'This is a fictional example script for method 55.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/55', '1', '2026-01-01 09:00:00', NULL),
('56', 'Other Method 56', 'Other', 'Fictional other technique using in-person.', 'In-Person', '0', '0', '1', 'Medium', '6', 'This is a fictional example script for method 56.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/56', '1', '2026-01-01 09:00:00', NULL),
('57', 'Phishing Method 57', 'Phishing', 'Fictional phishing technique using call.', 'Call', '0', '0', '1', 'High', '7', 'This is a fictional example script for method 57.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/57', '1', '2026-01-01 09:00:00', NULL),
('58', 'Vishing Method 58', 'Vishing', 'Fictional vishing technique using sms.', 'SMS', '1', '0', '1', 'Low', '8', 'This is a fictional example script for method 58.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/58', '1', '2026-01-01 09:00:00', NULL),
('59', 'Smishing Method 59', 'Smishing', 'Fictional smishing technique using email.', 'Email', '0', '0', '1', 'Medium', '9', 'This is a fictional example script for method 59.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/59', '1', '2026-01-01 09:00:00', NULL),
('60', 'Impersonation Method 60', 'Impersonation', 'Fictional impersonation technique using social media.', 'Social Media', '1', '0', '1', 'High', '10', 'This is a fictional example script for method 60.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/60', '1', '2026-01-01 09:00:00', NULL),
('61', 'Malware Method 61', 'Malware', 'Fictional malware technique using website.', 'Website', '0', '1', '1', 'Low', '11', 'This is a fictional example script for method 61.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/61', '1', '2026-01-01 09:00:00', NULL),
('62', 'Social Engineering Method 62', 'Social Engineering', 'Fictional social engineering technique using app.', 'App', '1', '0', '1', 'Medium', '12', 'This is a fictional example script for method 62.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/62', '1', '2026-01-01 09:00:00', NULL),
('63', 'Other Method 63', 'Other', 'Fictional other technique using in-person.', 'In-Person', '0', '0', '1', 'High', '13', 'This is a fictional example script for method 63.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/63', '1', '2026-01-01 09:00:00', NULL),
('64', 'Phishing Method 64', 'Phishing', 'Fictional phishing technique using call.', 'Call', '0', '0', '1', 'Low', '14', 'This is a fictional example script for method 64.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/64', '1', '2026-01-01 09:00:00', NULL),
('65', 'Vishing Method 65', 'Vishing', 'Fictional vishing technique using sms.', 'SMS', '1', '0', '1', 'Medium', '15', 'This is a fictional example script for method 65.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/65', '1', '2026-01-01 09:00:00', NULL),
('66', 'Smishing Method 66', 'Smishing', 'Fictional smishing technique using email.', 'Email', '0', '0', '1', 'High', '16', 'This is a fictional example script for method 66.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/66', '1', '2026-01-01 09:00:00', NULL),
('67', 'Impersonation Method 67', 'Impersonation', 'Fictional impersonation technique using social media.', 'Social Media', '1', '0', '1', 'Low', '17', 'This is a fictional example script for method 67.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/67', '1', '2026-01-01 09:00:00', NULL),
('68', 'Malware Method 68', 'Malware', 'Fictional malware technique using website.', 'Website', '0', '1', '1', 'Medium', '18', 'This is a fictional example script for method 68.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/68', '1', '2026-01-01 09:00:00', NULL),
('69', 'Social Engineering Method 69', 'Social Engineering', 'Fictional social engineering technique using app.', 'App', '1', '0', '1', 'High', '19', 'This is a fictional example script for method 69.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/69', '1', '2026-01-01 09:00:00', NULL),
('70', 'Other Method 70', 'Other', 'Fictional other technique using in-person.', 'In-Person', '0', '0', '1', 'Low', '20', 'This is a fictional example script for method 70.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/70', '1', '2026-01-01 09:00:00', NULL),
('71', 'Phishing Method 71', 'Phishing', 'Fictional phishing technique using call.', 'Call', '0', '0', '1', 'Medium', '21', 'This is a fictional example script for method 71.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/71', '1', '2026-01-01 09:00:00', NULL),
('72', 'Vishing Method 72', 'Vishing', 'Fictional vishing technique using sms.', 'SMS', '1', '0', '1', 'High', '22', 'This is a fictional example script for method 72.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/72', '1', '2026-01-01 09:00:00', NULL),
('73', 'Smishing Method 73', 'Smishing', 'Fictional smishing technique using email.', 'Email', '0', '0', '1', 'Low', '23', 'This is a fictional example script for method 73.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/73', '1', '2026-01-01 09:00:00', NULL),
('74', 'Impersonation Method 74', 'Impersonation', 'Fictional impersonation technique using social media.', 'Social Media', '1', '0', '1', 'Medium', '24', 'This is a fictional example script for method 74.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/74', '1', '2026-01-01 09:00:00', NULL),
('75', 'Malware Method 75', 'Malware', 'Fictional malware technique using website.', 'Website', '0', '1', '1', 'High', '25', 'This is a fictional example script for method 75.', 'Confirm identity and use trusted contact channels.', 'https://example.org/scam-method/75', '1', '2026-01-01 09:00:00', NULL);

select * from Scam_Method


-- 5. Indicator_Type 
create table Indicator_Type
(
 Indicator_Type_ID    int          primary key,
 Type_Name            varchar(30)  not null unique,
 Description          varchar(200) null,
 Example_Value        varchar(100) null,
 Validation_Hint      varchar(100) null,
 Default_Risk_Weight  tinyint      not null default 5 check (Default_Risk_Weight between 1 and 10),
 Is_Searchable        bit          not null default 1,
 Is_Active            bit          not null default 1,
 Created_At           datetime     not null default getdate()
)

insert into Indicator_Type (Indicator_Type_ID, Type_Name, Description, Example_Value, Validation_Hint, Default_Risk_Weight, Is_Searchable, Is_Active, Created_At) values
('1', 'Phone Number', 'Indicator used for fraud intelligence analysis: Phone Number.', 'EXAMPLE-001', 'Validate format for Phone Number.', '2', '1', '1', '2026-01-01 09:00:00'),
('2', 'Email Address', 'Indicator used for fraud intelligence analysis: Email Address.', 'EXAMPLE-002', 'Validate format for Email Address.', '3', '1', '1', '2026-01-01 09:00:00'),
('3', 'IP Address', 'Indicator used for fraud intelligence analysis: IP Address.', 'EXAMPLE-003', 'Validate format for IP Address.', '4', '1', '1', '2026-01-01 09:00:00'),
('4', 'Domain', 'Indicator used for fraud intelligence analysis: Domain.', 'EXAMPLE-004', 'Validate format for Domain.', '5', '1', '1', '2026-01-01 09:00:00'),
('5', 'URL', 'Indicator used for fraud intelligence analysis: URL.', 'EXAMPLE-005', 'Validate format for URL.', '6', '1', '1', '2026-01-01 09:00:00'),
('6', 'UPI ID', 'Indicator used for fraud intelligence analysis: UPI ID.', 'EXAMPLE-006', 'Validate format for UPI ID.', '7', '1', '1', '2026-01-01 09:00:00'),
('7', 'Bank Account', 'Indicator used for fraud intelligence analysis: Bank Account.', 'EXAMPLE-007', 'Validate format for Bank Account.', '8', '1', '1', '2026-01-01 09:00:00'),
('8', 'IFSC Code', 'Indicator used for fraud intelligence analysis: IFSC Code.', 'EXAMPLE-008', 'Validate format for IFSC Code.', '9', '1', '1', '2026-01-01 09:00:00'),
('9', 'Device ID', 'Indicator used for fraud intelligence analysis: Device ID.', 'EXAMPLE-009', 'Validate format for Device ID.', '10', '1', '1', '2026-01-01 09:00:00'),
('10', 'Social Handle', 'Indicator used for fraud intelligence analysis: Social Handle.', 'EXAMPLE-010', 'Validate format for Social Handle.', '1', '1', '1', '2026-01-01 09:00:00'),
('11', 'Telegram Handle', 'Indicator used for fraud intelligence analysis: Telegram Handle.', 'EXAMPLE-011', 'Validate format for Telegram Handle.', '2', '1', '1', '2026-01-01 09:00:00'),
('12', 'WhatsApp Number', 'Indicator used for fraud intelligence analysis: WhatsApp Number.', 'EXAMPLE-012', 'Validate format for WhatsApp Number.', '3', '1', '1', '2026-01-01 09:00:00'),
('13', 'Crypto Wallet', 'Indicator used for fraud intelligence analysis: Crypto Wallet.', 'EXAMPLE-013', 'Validate format for Crypto Wallet.', '4', '1', '1', '2026-01-01 09:00:00'),
('14', 'Transaction Ref', 'Indicator used for fraud intelligence analysis: Transaction Ref.', 'EXAMPLE-014', 'Validate format for Transaction Ref.', '5', '1', '1', '2026-01-01 09:00:00'),
('15', 'SIM Number', 'Indicator used for fraud intelligence analysis: SIM Number.', 'EXAMPLE-015', 'Validate format for SIM Number.', '6', '1', '1', '2026-01-01 09:00:00'),
('16', 'Caller ID', 'Indicator used for fraud intelligence analysis: Caller ID.', 'EXAMPLE-016', 'Validate format for Caller ID.', '7', '1', '1', '2026-01-01 09:00:00'),
('17', 'Website', 'Indicator used for fraud intelligence analysis: Website.', 'EXAMPLE-017', 'Validate format for Website.', '8', '1', '1', '2026-01-01 09:00:00'),
('18', 'App Package', 'Indicator used for fraud intelligence analysis: App Package.', 'EXAMPLE-018', 'Validate format for App Package.', '9', '1', '1', '2026-01-01 09:00:00'),
('19', 'IMEI', 'Indicator used for fraud intelligence analysis: IMEI.', 'EXAMPLE-019', 'Validate format for IMEI.', '10', '1', '1', '2026-01-01 09:00:00'),
('20', 'Document Hash', 'Indicator used for fraud intelligence analysis: Document Hash.', 'EXAMPLE-020', 'Validate format for Document Hash.', '1', '1', '1', '2026-01-01 09:00:00'),
('21', 'File Hash', 'Indicator used for fraud intelligence analysis: File Hash.', 'EXAMPLE-021', 'Validate format for File Hash.', '2', '1', '1', '2026-01-01 09:00:00'),
('22', 'User Agent', 'Indicator used for fraud intelligence analysis: User Agent.', 'EXAMPLE-022', 'Validate format for User Agent.', '3', '1', '1', '2026-01-01 09:00:00'),
('23', 'Merchant ID', 'Indicator used for fraud intelligence analysis: Merchant ID.', 'EXAMPLE-023', 'Validate format for Merchant ID.', '4', '1', '1', '2026-01-01 09:00:00'),
('24', 'Card Last4', 'Indicator used for fraud intelligence analysis: Card Last4.', 'EXAMPLE-024', 'Validate format for Card Last4.', '5', '1', '1', '2026-01-01 09:00:00'),
('25', 'Beneficiary Name', 'Indicator used for fraud intelligence analysis: Beneficiary Name.', 'EXAMPLE-025', 'Validate format for Beneficiary Name.', '6', '1', '1', '2026-01-01 09:00:00'),
('26', 'Bank Name', 'Indicator used for fraud intelligence analysis: Bank Name.', 'EXAMPLE-026', 'Validate format for Bank Name.', '7', '1', '1', '2026-01-01 09:00:00'),
('27', 'Payment Handle', 'Indicator used for fraud intelligence analysis: Payment Handle.', 'EXAMPLE-027', 'Validate format for Payment Handle.', '8', '1', '1', '2026-01-01 09:00:00'),
('28', 'ASN', 'Indicator used for fraud intelligence analysis: ASN.', 'EXAMPLE-028', 'Validate format for ASN.', '9', '1', '1', '2026-01-01 09:00:00'),
('29', 'Port', 'Indicator used for fraud intelligence analysis: Port.', 'EXAMPLE-029', 'Validate format for Port.', '10', '1', '1', '2026-01-01 09:00:00'),
('30', 'DNS Record', 'Indicator used for fraud intelligence analysis: DNS Record.', 'EXAMPLE-030', 'Validate format for DNS Record.', '1', '1', '1', '2026-01-01 09:00:00'),
('31', 'SSL Certificate', 'Indicator used for fraud intelligence analysis: SSL Certificate.', 'EXAMPLE-031', 'Validate format for SSL Certificate.', '2', '1', '1', '2026-01-01 09:00:00'),
('32', 'MAC Address', 'Indicator used for fraud intelligence analysis: MAC Address.', 'EXAMPLE-032', 'Validate format for MAC Address.', '3', '1', '1', '2026-01-01 09:00:00'),
('33', 'Cookie ID', 'Indicator used for fraud intelligence analysis: Cookie ID.', 'EXAMPLE-033', 'Validate format for Cookie ID.', '4', '1', '1', '2026-01-01 09:00:00'),
('34', 'Session ID', 'Indicator used for fraud intelligence analysis: Session ID.', 'EXAMPLE-034', 'Validate format for Session ID.', '5', '1', '1', '2026-01-01 09:00:00'),
('35', 'Ad ID', 'Indicator used for fraud intelligence analysis: Ad ID.', 'EXAMPLE-035', 'Validate format for Ad ID.', '6', '1', '1', '2026-01-01 09:00:00'),
('36', 'Location Pattern', 'Indicator used for fraud intelligence analysis: Location Pattern.', 'EXAMPLE-036', 'Validate format for Location Pattern.', '7', '1', '1', '2026-01-01 09:00:00'),
('37', 'Time Pattern', 'Indicator used for fraud intelligence analysis: Time Pattern.', 'EXAMPLE-037', 'Validate format for Time Pattern.', '8', '1', '1', '2026-01-01 09:00:00'),
('38', 'Language Pattern', 'Indicator used for fraud intelligence analysis: Language Pattern.', 'EXAMPLE-038', 'Validate format for Language Pattern.', '9', '1', '1', '2026-01-01 09:00:00'),
('39', 'Script Phrase', 'Indicator used for fraud intelligence analysis: Script Phrase.', 'EXAMPLE-039', 'Validate format for Script Phrase.', '10', '1', '1', '2026-01-01 09:00:00'),
('40', 'Logo Copy', 'Indicator used for fraud intelligence analysis: Logo Copy.', 'EXAMPLE-040', 'Validate format for Logo Copy.', '1', '1', '1', '2026-01-01 09:00:00'),
('41', 'Profile Photo Hash', 'Indicator used for fraud intelligence analysis: Profile Photo Hash.', 'EXAMPLE-041', 'Validate format for Profile Photo Hash.', '2', '1', '1', '2026-01-01 09:00:00'),
('42', 'Voice Pattern', 'Indicator used for fraud intelligence analysis: Voice Pattern.', 'EXAMPLE-042', 'Validate format for Voice Pattern.', '3', '1', '1', '2026-01-01 09:00:00'),
('43', 'Call Pattern', 'Indicator used for fraud intelligence analysis: Call Pattern.', 'EXAMPLE-043', 'Validate format for Call Pattern.', '4', '1', '1', '2026-01-01 09:00:00'),
('44', 'Message Pattern', 'Indicator used for fraud intelligence analysis: Message Pattern.', 'EXAMPLE-044', 'Validate format for Message Pattern.', '5', '1', '1', '2026-01-01 09:00:00'),
('45', 'Sender Name', 'Indicator used for fraud intelligence analysis: Sender Name.', 'EXAMPLE-045', 'Validate format for Sender Name.', '6', '1', '1', '2026-01-01 09:00:00'),
('46', 'Reply Domain', 'Indicator used for fraud intelligence analysis: Reply Domain.', 'EXAMPLE-046', 'Validate format for Reply Domain.', '7', '1', '1', '2026-01-01 09:00:00'),
('47', 'Redirect URL', 'Indicator used for fraud intelligence analysis: Redirect URL.', 'EXAMPLE-047', 'Validate format for Redirect URL.', '8', '1', '1', '2026-01-01 09:00:00'),
('48', 'Short URL', 'Indicator used for fraud intelligence analysis: Short URL.', 'EXAMPLE-048', 'Validate format for Short URL.', '9', '1', '1', '2026-01-01 09:00:00'),
('49', 'QR Code', 'Indicator used for fraud intelligence analysis: QR Code.', 'EXAMPLE-049', 'Validate format for QR Code.', '10', '1', '1', '2026-01-01 09:00:00'),
('50', 'UPI QR', 'Indicator used for fraud intelligence analysis: UPI QR.', 'EXAMPLE-050', 'Validate format for UPI QR.', '1', '1', '1', '2026-01-01 09:00:00'),
('51', 'Payment Link', 'Indicator used for fraud intelligence analysis: Payment Link.', 'EXAMPLE-051', 'Validate format for Payment Link.', '2', '1', '1', '2026-01-01 09:00:00'),
('52', 'Support Number', 'Indicator used for fraud intelligence analysis: Support Number.', 'EXAMPLE-052', 'Validate format for Support Number.', '3', '1', '1', '2026-01-01 09:00:00'),
('53', 'Helpline Spoof', 'Indicator used for fraud intelligence analysis: Helpline Spoof.', 'EXAMPLE-053', 'Validate format for Helpline Spoof.', '4', '1', '1', '2026-01-01 09:00:00'),
('54', 'KYC Link', 'Indicator used for fraud intelligence analysis: KYC Link.', 'EXAMPLE-054', 'Validate format for KYC Link.', '5', '1', '1', '2026-01-01 09:00:00'),
('55', 'Tracking ID', 'Indicator used for fraud intelligence analysis: Tracking ID.', 'EXAMPLE-055', 'Validate format for Tracking ID.', '6', '1', '1', '2026-01-01 09:00:00'),
('56', 'Courier ID', 'Indicator used for fraud intelligence analysis: Courier ID.', 'EXAMPLE-056', 'Validate format for Courier ID.', '7', '1', '1', '2026-01-01 09:00:00'),
('57', 'Job ID', 'Indicator used for fraud intelligence analysis: Job ID.', 'EXAMPLE-057', 'Validate format for Job ID.', '8', '1', '1', '2026-01-01 09:00:00'),
('58', 'Investment ID', 'Indicator used for fraud intelligence analysis: Investment ID.', 'EXAMPLE-058', 'Validate format for Investment ID.', '9', '1', '1', '2026-01-01 09:00:00'),
('59', 'Loan ID', 'Indicator used for fraud intelligence analysis: Loan ID.', 'EXAMPLE-059', 'Validate format for Loan ID.', '10', '1', '1', '2026-01-01 09:00:00'),
('60', 'Refund ID', 'Indicator used for fraud intelligence analysis: Refund ID.', 'EXAMPLE-060', 'Validate format for Refund ID.', '1', '1', '1', '2026-01-01 09:00:00'),
('61', 'Social Group', 'Indicator used for fraud intelligence analysis: Social Group.', 'EXAMPLE-061', 'Validate format for Social Group.', '2', '1', '1', '2026-01-01 09:00:00'),
('62', 'Campaign ID', 'Indicator used for fraud intelligence analysis: Campaign ID.', 'EXAMPLE-062', 'Validate format for Campaign ID.', '3', '1', '1', '2026-01-01 09:00:00');

select * from Indicator_Type

-- 6. Payment_Method
create table Payment_Method
(
 Payment_Method_ID    int            primary key,
 Method_Name          varchar(40)    not null unique,
 Category             varchar(10)    not null check (Category in ('Bank','UPI','Card','Wallet','Crypto','Cash')),
 Provider             varchar(60) ,
 Description          varchar(200) ,
 Is_Online            bit           not null default 1,
 Is_Reversible        bit            not null default 0,
 Transfer_Speed       varchar(10)    not null default 'Instant' check (Transfer_Speed in ('Instant','Same Day','1-2 Days','Slow')),
 Per_Txn_Limit        decimal(14,2)  null check (Per_Txn_Limit > 0),
 Daily_Limit          decimal(14,2)  null check (Daily_Limit > 0),
 Requires_OTP         bit            not null default 1,
 Regulator            varchar(40)    null,
 Dispute_Window_Days  smallint       null check (Dispute_Window_Days >= 0),
 Helpline_Number      varchar(20)    null,
 Is_Active            bit            not null default 1,
 Created_At           datetime       not null default getdate()
)

insert into Payment_Method (Payment_Method_ID, Method_Name, Category, Provider, Description, Is_Online, Is_Reversible, Transfer_Speed, Per_Txn_Limit, Daily_Limit, Requires_OTP, Regulator, Dispute_Window_Days, Helpline_Number, Is_Active, Created_At) values
('1', 'Bank Method 01', 'Bank', 'State Bank', 'Fictional payment method record 1.', '1', '1', 'Instant', '6000', '30000', '1', 'RBI', '31', '+18005550001', '1', '2026-01-01 09:00:00'),
('2', 'UPI Method 02', 'UPI', 'Private Bank', 'Fictional payment method record 2.', '1', '1', 'Same Day', '7000', '35000', '1', 'RBI', '32', '+18005550002', '1', '2026-01-01 09:00:00'),
('3', 'Card Method 03', 'Card', 'National Bank', 'Fictional payment method record 3.', '1', '1', '1-2 Days', '8000', '40000', '1', 'RBI', '33', '+18005550003', '1', '2026-01-01 09:00:00'),
('4', 'Wallet Method 04', 'Wallet', 'UPI Network', 'Fictional payment method record 4.', '1', '1', 'Slow', '9000', '45000', '1', 'RBI', '34', '+18005550004', '1', '2026-01-01 09:00:00'),
('5', 'Crypto Method 05', 'Crypto', 'Card Network', 'Fictional payment method record 5.', '1', '0', 'Instant', '10000', '50000', '1', NULL, '35', '+18005550005', '1', '2026-01-01 09:00:00'),
('6', 'Cash Method 06', 'Cash', 'Digital Wallet', 'Fictional payment method record 6.', '0', '0', 'Same Day', '11000', '55000', '0', NULL, '36', '+18005550006', '1', '2026-01-01 09:00:00'),
('7', 'Bank Method 07', 'Bank', 'Crypto Exchange', 'Fictional payment method record 7.', '1', '1', '1-2 Days', '12000', '60000', '1', 'RBI', '37', '+18005550007', '1', '2026-01-01 09:00:00'),
('8', 'UPI Method 08', 'UPI', 'Cash Desk', 'Fictional payment method record 8.', '1', '1', 'Slow', '13000', '65000', '1', 'RBI', '38', '+18005550008', '1', '2026-01-01 09:00:00'),
('9', 'Card Method 09', 'Card', 'State Bank', 'Fictional payment method record 9.', '1', '1', 'Instant', '14000', '70000', '1', 'RBI', '39', '+18005550009', '1', '2026-01-01 09:00:00'),
('10', 'Wallet Method 10', 'Wallet', 'Private Bank', 'Fictional payment method record 10.', '1', '1', 'Same Day', '15000', '75000', '1', 'RBI', '40', '+18005550010', '1', '2026-01-01 09:00:00'),
('11', 'Crypto Method 11', 'Crypto', 'National Bank', 'Fictional payment method record 11.', '1', '0', '1-2 Days', '16000', '80000', '1', NULL, '41', '+18005550011', '1', '2026-01-01 09:00:00'),
('12', 'Cash Method 12', 'Cash', 'UPI Network', 'Fictional payment method record 12.', '0', '0', 'Slow', '17000', '85000', '0', NULL, '42', '+18005550012', '1', '2026-01-01 09:00:00'),
('13', 'Bank Method 13', 'Bank', 'Card Network', 'Fictional payment method record 13.', '1', '1', 'Instant', '18000', '90000', '1', 'RBI', '43', '+18005550013', '1', '2026-01-01 09:00:00'),
('14', 'UPI Method 14', 'UPI', 'Digital Wallet', 'Fictional payment method record 14.', '1', '1', 'Same Day', '19000', '95000', '1', 'RBI', '44', '+18005550014', '1', '2026-01-01 09:00:00'),
('15', 'Card Method 15', 'Card', 'Crypto Exchange', 'Fictional payment method record 15.', '1', '1', '1-2 Days', '20000', '100000', '1', 'RBI', '45', '+18005550015', '1', '2026-01-01 09:00:00'),
('16', 'Wallet Method 16', 'Wallet', 'Cash Desk', 'Fictional payment method record 16.', '1', '1', 'Slow', '21000', '105000', '1', 'RBI', '46', '+18005550016', '1', '2026-01-01 09:00:00'),
('17', 'Crypto Method 17', 'Crypto', 'State Bank', 'Fictional payment method record 17.', '1', '0', 'Instant', '22000', '110000', '1', NULL, '47', '+18005550017', '1', '2026-01-01 09:00:00'),
('18', 'Cash Method 18', 'Cash', 'Private Bank', 'Fictional payment method record 18.', '0', '0', 'Same Day', '23000', '115000', '0', NULL, '48', '+18005550018', '1', '2026-01-01 09:00:00'),
('19', 'Bank Method 19', 'Bank', 'National Bank', 'Fictional payment method record 19.', '1', '1', '1-2 Days', '24000', '120000', '1', 'RBI', '49', '+18005550019', '1', '2026-01-01 09:00:00'),
('20', 'UPI Method 20', 'UPI', 'UPI Network', 'Fictional payment method record 20.', '1', '1', 'Slow', '25000', '125000', '1', 'RBI', '50', '+18005550020', '1', '2026-01-01 09:00:00'),
('21', 'Card Method 21', 'Card', 'Card Network', 'Fictional payment method record 21.', '1', '1', 'Instant', '26000', '130000', '1', 'RBI', '51', '+18005550021', '1', '2026-01-01 09:00:00'),
('22', 'Wallet Method 22', 'Wallet', 'Digital Wallet', 'Fictional payment method record 22.', '1', '1', 'Same Day', '27000', '135000', '1', 'RBI', '52', '+18005550022', '1', '2026-01-01 09:00:00'),
('23', 'Crypto Method 23', 'Crypto', 'Crypto Exchange', 'Fictional payment method record 23.', '1', '0', '1-2 Days', '28000', '140000', '1', NULL, '53', '+18005550023', '1', '2026-01-01 09:00:00'),
('24', 'Cash Method 24', 'Cash', 'Cash Desk', 'Fictional payment method record 24.', '0', '0', 'Slow', '29000', '145000', '0', NULL, '54', '+18005550024', '1', '2026-01-01 09:00:00'),
('25', 'Bank Method 25', 'Bank', 'State Bank', 'Fictional payment method record 25.', '1', '1', 'Instant', '30000', '150000', '1', 'RBI', '55', '+18005550025', '1', '2026-01-01 09:00:00'),
('26', 'UPI Method 26', 'UPI', 'Private Bank', 'Fictional payment method record 26.', '1', '1', 'Same Day', '31000', '155000', '1', 'RBI', '56', '+18005550026', '1', '2026-01-01 09:00:00'),
('27', 'Card Method 27', 'Card', 'National Bank', 'Fictional payment method record 27.', '1', '1', '1-2 Days', '32000', '160000', '1', 'RBI', '57', '+18005550027', '1', '2026-01-01 09:00:00'),
('28', 'Wallet Method 28', 'Wallet', 'UPI Network', 'Fictional payment method record 28.', '1', '1', 'Slow', '33000', '165000', '1', 'RBI', '58', '+18005550028', '1', '2026-01-01 09:00:00'),
('29', 'Crypto Method 29', 'Crypto', 'Card Network', 'Fictional payment method record 29.', '1', '0', 'Instant', '34000', '170000', '1', NULL, '59', '+18005550029', '1', '2026-01-01 09:00:00'),
('30', 'Cash Method 30', 'Cash', 'Digital Wallet', 'Fictional payment method record 30.', '0', '0', 'Same Day', '35000', '175000', '0', NULL, '60', '+18005550030', '1', '2026-01-01 09:00:00'),
('31', 'Bank Method 31', 'Bank', 'Crypto Exchange', 'Fictional payment method record 31.', '1', '1', '1-2 Days', '36000', '180000', '1', 'RBI', '61', '+18005550031', '1', '2026-01-01 09:00:00'),
('32', 'UPI Method 32', 'UPI', 'Cash Desk', 'Fictional payment method record 32.', '1', '1', 'Slow', '37000', '185000', '1', 'RBI', '62', '+18005550032', '1', '2026-01-01 09:00:00'),
('33', 'Card Method 33', 'Card', 'State Bank', 'Fictional payment method record 33.', '1', '1', 'Instant', '38000', '190000', '1', 'RBI', '63', '+18005550033', '1', '2026-01-01 09:00:00'),
('34', 'Wallet Method 34', 'Wallet', 'Private Bank', 'Fictional payment method record 34.', '1', '1', 'Same Day', '39000', '195000', '1', 'RBI', '64', '+18005550034', '1', '2026-01-01 09:00:00'),
('35', 'Crypto Method 35', 'Crypto', 'National Bank', 'Fictional payment method record 35.', '1', '0', '1-2 Days', '40000', '200000', '1', NULL, '65', '+18005550035', '1', '2026-01-01 09:00:00'),
('36', 'Cash Method 36', 'Cash', 'UPI Network', 'Fictional payment method record 36.', '0', '0', 'Slow', '41000', '205000', '0', NULL, '66', '+18005550036', '1', '2026-01-01 09:00:00'),
('37', 'Bank Method 37', 'Bank', 'Card Network', 'Fictional payment method record 37.', '1', '1', 'Instant', '42000', '210000', '1', 'RBI', '67', '+18005550037', '1', '2026-01-01 09:00:00'),
('38', 'UPI Method 38', 'UPI', 'Digital Wallet', 'Fictional payment method record 38.', '1', '1', 'Same Day', '43000', '215000', '1', 'RBI', '68', '+18005550038', '1', '2026-01-01 09:00:00'),
('39', 'Card Method 39', 'Card', 'Crypto Exchange', 'Fictional payment method record 39.', '1', '1', '1-2 Days', '44000', '220000', '1', 'RBI', '69', '+18005550039', '1', '2026-01-01 09:00:00'),
('40', 'Wallet Method 40', 'Wallet', 'Cash Desk', 'Fictional payment method record 40.', '1', '1', 'Slow', '45000', '225000', '1', 'RBI', '70', '+18005550040', '1', '2026-01-01 09:00:00'),
('41', 'Crypto Method 41', 'Crypto', 'State Bank', 'Fictional payment method record 41.', '1', '0', 'Instant', '46000', '230000', '1', NULL, '71', '+18005550041', '1', '2026-01-01 09:00:00'),
('42', 'Cash Method 42', 'Cash', 'Private Bank', 'Fictional payment method record 42.', '0', '0', 'Same Day', '47000', '235000', '0', NULL, '72', '+18005550042', '1', '2026-01-01 09:00:00'),
('43', 'Bank Method 43', 'Bank', 'National Bank', 'Fictional payment method record 43.', '1', '1', '1-2 Days', '48000', '240000', '1', 'RBI', '73', '+18005550043', '1', '2026-01-01 09:00:00'),
('44', 'UPI Method 44', 'UPI', 'UPI Network', 'Fictional payment method record 44.', '1', '1', 'Slow', '49000', '245000', '1', 'RBI', '74', '+18005550044', '1', '2026-01-01 09:00:00'),
('45', 'Card Method 45', 'Card', 'Card Network', 'Fictional payment method record 45.', '1', '1', 'Instant', '50000', '250000', '1', 'RBI', '75', '+18005550045', '1', '2026-01-01 09:00:00'),
('46', 'Wallet Method 46', 'Wallet', 'Digital Wallet', 'Fictional payment method record 46.', '1', '1', 'Same Day', '51000', '255000', '1', 'RBI', '76', '+18005550046', '1', '2026-01-01 09:00:00'),
('47', 'Crypto Method 47', 'Crypto', 'Crypto Exchange', 'Fictional payment method record 47.', '1', '0', '1-2 Days', '52000', '260000', '1', NULL, '77', '+18005550047', '1', '2026-01-01 09:00:00'),
('48', 'Cash Method 48', 'Cash', 'Cash Desk', 'Fictional payment method record 48.', '0', '0', 'Slow', '53000', '265000', '0', NULL, '78', '+18005550048', '1', '2026-01-01 09:00:00'),
('49', 'Bank Method 49', 'Bank', 'State Bank', 'Fictional payment method record 49.', '1', '1', 'Instant', '54000', '270000', '1', 'RBI', '79', '+18005550049', '1', '2026-01-01 09:00:00'),
('50', 'UPI Method 50', 'UPI', 'Private Bank', 'Fictional payment method record 50.', '1', '1', 'Same Day', '55000', '275000', '1', 'RBI', '80', '+18005550050', '1', '2026-01-01 09:00:00'),
('51', 'Card Method 51', 'Card', 'National Bank', 'Fictional payment method record 51.', '1', '1', '1-2 Days', '56000', '280000', '1', 'RBI', '81', '+18005550051', '1', '2026-01-01 09:00:00'),
('52', 'Wallet Method 52', 'Wallet', 'UPI Network', 'Fictional payment method record 52.', '1', '1', 'Slow', '57000', '285000', '1', 'RBI', '82', '+18005550052', '1', '2026-01-01 09:00:00'),
('53', 'Crypto Method 53', 'Crypto', 'Card Network', 'Fictional payment method record 53.', '1', '0', 'Instant', '58000', '290000', '1', NULL, '83', '+18005550053', '1', '2026-01-01 09:00:00'),
('54', 'Cash Method 54', 'Cash', 'Digital Wallet', 'Fictional payment method record 54.', '0', '0', 'Same Day', '59000', '295000', '0', NULL, '84', '+18005550054', '1', '2026-01-01 09:00:00'),
('55', 'Bank Method 55', 'Bank', 'Crypto Exchange', 'Fictional payment method record 55.', '1', '1', '1-2 Days', '60000', '300000', '1', 'RBI', '85', '+18005550055', '1', '2026-01-01 09:00:00'),
('56', 'UPI Method 56', 'UPI', 'Cash Desk', 'Fictional payment method record 56.', '1', '1', 'Slow', '61000', '305000', '1', 'RBI', '86', '+18005550056', '1', '2026-01-01 09:00:00'),
('57', 'Card Method 57', 'Card', 'State Bank', 'Fictional payment method record 57.', '1', '1', 'Instant', '62000', '310000', '1', 'RBI', '87', '+18005550057', '1', '2026-01-01 09:00:00'),
('58', 'Wallet Method 58', 'Wallet', 'Private Bank', 'Fictional payment method record 58.', '1', '1', 'Same Day', '63000', '315000', '1', 'RBI', '88', '+18005550058', '1', '2026-01-01 09:00:00'),
('59', 'Crypto Method 59', 'Crypto', 'National Bank', 'Fictional payment method record 59.', '1', '0', '1-2 Days', '64000', '320000', '1', NULL, '89', '+18005550059', '1', '2026-01-01 09:00:00'),
('60', 'Cash Method 60', 'Cash', 'UPI Network', 'Fictional payment method record 60.', '0', '0', 'Slow', '65000', '325000', '0', NULL, '30', '+18005550060', '1', '2026-01-01 09:00:00'),
('61', 'Bank Method 61', 'Bank', 'Card Network', 'Fictional payment method record 61.', '1', '1', 'Instant', '66000', '330000', '1', 'RBI', '31', '+18005550061', '1', '2026-01-01 09:00:00'),
('62', 'UPI Method 62', 'UPI', 'Digital Wallet', 'Fictional payment method record 62.', '1', '1', 'Same Day', '67000', '335000', '1', 'RBI', '32', '+18005550062', '1', '2026-01-01 09:00:00'),
('63', 'Card Method 63', 'Card', 'Crypto Exchange', 'Fictional payment method record 63.', '1', '1', '1-2 Days', '68000', '340000', '1', 'RBI', '33', '+18005550063', '1', '2026-01-01 09:00:00'),
('64', 'Wallet Method 64', 'Wallet', 'Cash Desk', 'Fictional payment method record 64.', '1', '1', 'Slow', '69000', '345000', '1', 'RBI', '34', '+18005550064', '1', '2026-01-01 09:00:00'),
('65', 'Crypto Method 65', 'Crypto', 'State Bank', 'Fictional payment method record 65.', '1', '0', 'Instant', '70000', '350000', '1', NULL, '35', '+18005550065', '1', '2026-01-01 09:00:00');

select * from Payment_Method


-- 7. Officer
create table Officer
(
 Officer_ID       int           primary key,
 Badge_No         varchar(20)   not null unique,
 Full_Name        varchar(100)  not null,
 Designation      varchar(50)   not null,
 Department       varchar(60)   not null,
 Specialization   varchar(20)   not null default 'General' check (Specialization in ('General','Cyber Forensics','Financial Fraud','Social Media','Analytics')),
 Police_Station   varchar(100)  null,
 Region           varchar(60)   not null,
 Phone            varchar(15)   not null check (Phone not like '%[^0-9+]%'),
 Email            varchar(120)  not null unique check (Email like '%_@_%._%'),
 Date_Of_Joining  date          not null check (Date_Of_Joining <= getdate()),
 Role             varchar(12)   not null default 'Investigator' check (Role in ('Admin','Investigator','Analyst')),
 Password_Hash    varchar(255)  not null,
 Is_Active        bit           not null default 1,
 Last_Login_At    datetime      null,
 Created_At       datetime      not null default getdate()
)


insert into Officer (Officer_ID, Badge_No, Full_Name, Designation, Department, Specialization, Police_Station, Region, Phone, Email, Date_Of_Joining, Role, Password_Hash, Is_Active, Last_Login_At, Created_At) values
('1', 'BADGE-0001', 'Officer 001', 'Cyber Crime Officer', 'Digital Fraud Unit', 'General', 'Cyber Police Station 1', 'Hyderabad', '+919000000001', 'officer001@digitalscam.example', '2019-02-04', 'Admin', '4dbc3b7aac2c2786df4285606e26aaabd717ba02376d1380d9a7fe6992b91ca9', '1', NULL, '2026-01-01 09:00:00'),
('2', 'BADGE-0002', 'Officer 002', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Cyber Forensics', 'Cyber Police Station 2', 'Bengaluru', '+919000000002', 'officer002@digitalscam.example', '2020-03-07', 'Investigator', 'aa5f2aa4e5f911af5e129c37c836d88f405afddc58b89b2ff33c564854cbb93a', '1', NULL, '2026-01-01 09:00:00'),
('3', 'BADGE-0003', 'Officer 003', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Financial Fraud', 'Cyber Police Station 3', 'Chennai', '+919000000003', 'officer003@digitalscam.example', '2021-04-10', 'Analyst', '63411af68377a4ddde0c29d5a5b8117c9240de7f2e12de10b4a79cbe1f6436a8', '1', NULL, '2026-01-01 09:00:00'),
('4', 'BADGE-0004', 'Officer 004', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Social Media', 'Cyber Police Station 4', 'Kochi', '+919000000004', 'officer004@digitalscam.example', '2022-05-13', 'Admin', '76c7a92893a2e972ceb6246b92f401e7edfb8a61c048a70286672878a1e8193d', '1', NULL, '2026-01-01 09:00:00'),
('5', 'BADGE-0005', 'Officer 005', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Analytics', 'Cyber Police Station 5', 'Pune', '+919000000005', 'officer005@digitalscam.example', '2023-06-16', 'Investigator', '88e194a4c290504834c7f22cc45afa3f807c7104b954fb55aaf0dc6de1b1889e', '1', NULL, '2026-01-01 09:00:00'),
('6', 'BADGE-0006', 'Officer 006', 'Cyber Crime Officer', 'Digital Fraud Unit', 'General', 'Cyber Police Station 6', 'New Delhi', '+919000000006', 'officer006@digitalscam.example', '2024-07-19', 'Analyst', 'e0ac32aae5a1d58630124bf8edb7e6f9c736be36d41078ab999ab610eb31a29c', '1', NULL, '2026-01-01 09:00:00'),
('7', 'BADGE-0007', 'Officer 007', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Cyber Forensics', 'Cyber Police Station 7', 'Kolkata', '+919000000007', 'officer007@digitalscam.example', '2025-08-22', 'Admin', 'b34b36e9ec8c715b980776aa0a157806da69e6d8722f5bc21a46d262719e93b4', '1', NULL, '2026-01-01 09:00:00'),
('8', 'BADGE-0008', 'Officer 008', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Financial Fraud', 'Cyber Police Station 8', 'Ahmedabad', '+919000000008', 'officer008@digitalscam.example', '2018-09-25', 'Investigator', '4bcd031e5d2c9f29cfd6e75eb03a9b736bca9c9fec624160a3d1e66b089641a2', '1', NULL, '2026-01-01 09:00:00'),
('9', 'BADGE-0009', 'Officer 009', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Social Media', 'Cyber Police Station 9', 'Jaipur', '+919000000009', 'officer009@digitalscam.example', '2019-10-03', 'Analyst', '32d5029d75ec10165f1fefdb690891632d953691a121bccec7f8661baad31574', '1', NULL, '2026-01-01 09:00:00'),
('10', 'BADGE-0010', 'Officer 010', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Analytics', 'Cyber Police Station 10', 'Lucknow', '+919000000010', 'officer010@digitalscam.example', '2020-11-06', 'Admin', '8c6a569353087446aed06bebc2909811fdde024a45ff5af591407a701e966cc7', '1', NULL, '2026-01-01 09:00:00'),
('11', 'BADGE-0011', 'Officer 011', 'Cyber Crime Officer', 'Digital Fraud Unit', 'General', 'Cyber Police Station 11', 'Visakhapatnam', '+919000000011', 'officer011@digitalscam.example', '2021-12-09', 'Investigator', '267c840e3fecf0b3bf6764d270259b0f77c4f5e769c6f02d5ea600e0c5cc5b2c', '1', NULL, '2026-01-01 09:00:00'),
('12', 'BADGE-0012', 'Officer 012', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Cyber Forensics', 'Cyber Police Station 12', 'Bhubaneswar', '+919000000012', 'officer012@digitalscam.example', '2022-01-12', 'Analyst', '6dd2edb83ba2e900ed06f41cc484ef1753c2d9c244d59cd452ef6c3bb767b0f6', '1', NULL, '2026-01-01 09:00:00'),
('13', 'BADGE-0013', 'Officer 013', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Financial Fraud', 'Cyber Police Station 13', 'Indore', '+919000000013', 'officer013@digitalscam.example', '2023-02-15', 'Admin', '9e92fe68a4480da18c13f73052059e6770bb9c381ae33c51168d44d5dff446b1', '1', NULL, '2026-01-01 09:00:00'),
('14', 'BADGE-0014', 'Officer 014', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Social Media', 'Cyber Police Station 14', 'Patna', '+919000000014', 'officer014@digitalscam.example', '2024-03-18', 'Investigator', '93c91a976aae81be7a867d3481e6228b24c57acb7745bb485a7393fa94f9f7e8', '1', NULL, '2026-01-01 09:00:00'),
('15', 'BADGE-0015', 'Officer 015', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Analytics', 'Cyber Police Station 15', 'Panaji', '+919000000015', 'officer015@digitalscam.example', '2025-04-21', 'Analyst', '37fda29d5a16abe384f14d82ab0779c37a905886dfb0f719f32a5c07e729dd6e', '1', NULL, '2026-01-01 09:00:00'),
('16', 'BADGE-0016', 'Officer 016', 'Cyber Crime Officer', 'Digital Fraud Unit', 'General', 'Cyber Police Station 1', 'Hyderabad', '+919000000016', 'officer016@digitalscam.example', '2018-05-24', 'Admin', '34c75d9025567e7f31f7380f47aa7024d87eadc3db732f59752bedccb46f3909', '1', NULL, '2026-01-01 09:00:00'),
('17', 'BADGE-0017', 'Officer 017', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Cyber Forensics', 'Cyber Police Station 2', 'Bengaluru', '+919000000017', 'officer017@digitalscam.example', '2019-06-02', 'Investigator', '5dd1d97c5bfc7db26a37d7b5cce6ad5acc9fa0458f77622c95ecef373986d34f', '1', NULL, '2026-01-01 09:00:00'),
('18', 'BADGE-0018', 'Officer 018', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Financial Fraud', 'Cyber Police Station 3', 'Chennai', '+919000000018', 'officer018@digitalscam.example', '2020-07-05', 'Analyst', 'bc8f6693cf9c0bd4062041cd0b7aa77a815294caaef4b7623469e80b8149fafe', '1', NULL, '2026-01-01 09:00:00'),
('19', 'BADGE-0019', 'Officer 019', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Social Media', 'Cyber Police Station 4', 'Kochi', '+919000000019', 'officer019@digitalscam.example', '2021-08-08', 'Admin', 'ddbcc42b90bb8f9fa7b0116efaea5daef804d3973499026dd8b64c9c12e02cbd', '1', NULL, '2026-01-01 09:00:00'),
('20', 'BADGE-0020', 'Officer 020', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Analytics', 'Cyber Police Station 5', 'Pune', '+919000000020', 'officer020@digitalscam.example', '2022-09-11', 'Investigator', 'e438e350f7b4c97f159c65ca9ad10206b734a29af66af5b359c2f4abd8e6aa06', '1', NULL, '2026-01-01 09:00:00'),
('21', 'BADGE-0021', 'Officer 021', 'Cyber Crime Officer', 'Digital Fraud Unit', 'General', 'Cyber Police Station 6', 'New Delhi', '+919000000021', 'officer021@digitalscam.example', '2023-10-14', 'Analyst', '44dbaad9bd5ecec506c543b160f1b87fbe22824ce2526ecf599eddef51d922e2', '1', NULL, '2026-01-01 09:00:00'),
('22', 'BADGE-0022', 'Officer 022', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Cyber Forensics', 'Cyber Police Station 7', 'Kolkata', '+919000000022', 'officer022@digitalscam.example', '2024-11-17', 'Admin', 'c1fbf856300cc6398fd72c0fc2a05a973d47b15d8d081ae8c0b283b80dd78367', '1', NULL, '2026-01-01 09:00:00'),
('23', 'BADGE-0023', 'Officer 023', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Financial Fraud', 'Cyber Police Station 8', 'Ahmedabad', '+919000000023', 'officer023@digitalscam.example', '2025-12-20', 'Investigator', '6e1e34a0b8c0e9cd66914c52634691986b7e501490d9c2bf3f2881fe6feb50a9', '1', NULL, '2026-01-01 09:00:00'),
('24', 'BADGE-0024', 'Officer 024', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Social Media', 'Cyber Police Station 9', 'Jaipur', '+919000000024', 'officer024@digitalscam.example', '2018-01-23', 'Analyst', '1e80d063a050277a720295905ae16a618aa88c5debbcc6d13f4f0bc45323a9e7', '1', NULL, '2026-01-01 09:00:00'),
('25', 'BADGE-0025', 'Officer 025', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Analytics', 'Cyber Police Station 10', 'Lucknow', '+919000000025', 'officer025@digitalscam.example', '2019-02-01', 'Admin', '81bce2603c11dd2354639c8c2168140aa3369b2129ff23f98032f3c187c5bd73', '1', NULL, '2026-01-01 09:00:00'),
('26', 'BADGE-0026', 'Officer 026', 'Cyber Crime Officer', 'Digital Fraud Unit', 'General', 'Cyber Police Station 11', 'Visakhapatnam', '+919000000026', 'officer026@digitalscam.example', '2020-03-04', 'Investigator', '18c79afe2f76e9cb61d1db750687951a1af599d6caf46a9daf30a81fd040c242', '1', NULL, '2026-01-01 09:00:00'),
('27', 'BADGE-0027', 'Officer 027', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Cyber Forensics', 'Cyber Police Station 12', 'Bhubaneswar', '+919000000027', 'officer027@digitalscam.example', '2021-04-07', 'Analyst', '12cd8ba374b86d101bb25d51767c23ca4c39106189ad926fd629c4ebdc7633ed', '1', NULL, '2026-01-01 09:00:00'),
('28', 'BADGE-0028', 'Officer 028', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Financial Fraud', 'Cyber Police Station 13', 'Indore', '+919000000028', 'officer028@digitalscam.example', '2022-05-10', 'Admin', 'd8f77eca84fc5225b602dc78c04698ec62b9b4dda1f395185c7c5bb71ad0a81a', '1', NULL, '2026-01-01 09:00:00'),
('29', 'BADGE-0029', 'Officer 029', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Social Media', 'Cyber Police Station 14', 'Patna', '+919000000029', 'officer029@digitalscam.example', '2023-06-13', 'Investigator', '2ad782983f91491486188e99dc7ff1b1f566492e8e7eb1d834db8d5d4fb9225f', '1', NULL, '2026-01-01 09:00:00'),
('30', 'BADGE-0030', 'Officer 030', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Analytics', 'Cyber Police Station 15', 'Panaji', '+919000000030', 'officer030@digitalscam.example', '2024-07-16', 'Analyst', '8b961b305e6c3f99fe4864e76f6420b008fccbc72b0e2663896466a4da9d0305', '1', NULL, '2026-01-01 09:00:00'),
('31', 'BADGE-0031', 'Officer 031', 'Cyber Crime Officer', 'Digital Fraud Unit', 'General', 'Cyber Police Station 1', 'Hyderabad', '+919000000031', 'officer031@digitalscam.example', '2025-08-19', 'Admin', 'a0108f060ba6a553e7669e51367db3e1f13cf74a5cc397b1be5985eabf2b989e', '1', NULL, '2026-01-01 09:00:00'),
('32', 'BADGE-0032', 'Officer 032', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Cyber Forensics', 'Cyber Police Station 2', 'Bengaluru', '+919000000032', 'officer032@digitalscam.example', '2018-09-22', 'Investigator', '814fd4c5e39e9f3f50e12d3bf59259140e8dc8a2ac7a949af8d672f418135d68', '1', NULL, '2026-01-01 09:00:00'),
('33', 'BADGE-0033', 'Officer 033', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Financial Fraud', 'Cyber Police Station 3', 'Chennai', '+919000000033', 'officer033@digitalscam.example', '2019-10-25', 'Analyst', '0bd4f6b9d73f9b3cfc4cc81879e34aba48624744feebd8450feb2a36fad30a35', '1', NULL, '2026-01-01 09:00:00'),
('34', 'BADGE-0034', 'Officer 034', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Social Media', 'Cyber Police Station 4', 'Kochi', '+919000000034', 'officer034@digitalscam.example', '2020-11-03', 'Admin', '3a43ada83872928b815b38db61044d6d432490a52f6041247bb3e02d54bda7ec', '1', NULL, '2026-01-01 09:00:00'),
('35', 'BADGE-0035', 'Officer 035', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Analytics', 'Cyber Police Station 5', 'Pune', '+919000000035', 'officer035@digitalscam.example', '2021-12-06', 'Investigator', 'ffaca31bb5bd60d33c803653ea98772122a39a21d47255830f4faabc0f1419d0', '1', NULL, '2026-01-01 09:00:00'),
('36', 'BADGE-0036', 'Officer 036', 'Cyber Crime Officer', 'Digital Fraud Unit', 'General', 'Cyber Police Station 6', 'New Delhi', '+919000000036', 'officer036@digitalscam.example', '2022-01-09', 'Analyst', '0687b19548dbfab15e7782a7dbba76b8696ce65a1ec5a7341fc01efb51f02d2b', '1', NULL, '2026-01-01 09:00:00'),
('37', 'BADGE-0037', 'Officer 037', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Cyber Forensics', 'Cyber Police Station 7', 'Kolkata', '+919000000037', 'officer037@digitalscam.example', '2023-02-12', 'Admin', '0f955561bf7be86a9ab8a8b18e9f80c6d57518e58f726dc2e556d40b346bc72a', '1', NULL, '2026-01-01 09:00:00'),
('38', 'BADGE-0038', 'Officer 038', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Financial Fraud', 'Cyber Police Station 8', 'Ahmedabad', '+919000000038', 'officer038@digitalscam.example', '2024-03-15', 'Investigator', '9325d9602c85f8093677fa8020306ec5c28b7bd0e9e07bb5260f2e182e2d7da2', '1', NULL, '2026-01-01 09:00:00'),
('39', 'BADGE-0039', 'Officer 039', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Social Media', 'Cyber Police Station 9', 'Jaipur', '+919000000039', 'officer039@digitalscam.example', '2025-04-18', 'Analyst', '7637440157ce0d86b7359b1a2a1b2e78a199f91a5e844613a5f328151aa0729a', '1', NULL, '2026-01-01 09:00:00'),
('40', 'BADGE-0040', 'Officer 040', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Analytics', 'Cyber Police Station 10', 'Lucknow', '+919000000040', 'officer040@digitalscam.example', '2018-05-21', 'Admin', '173e008611ea4a8654ee7f2f361d613a4f3e6b192abdf4be6c2bd335d9d1ba46', '1', NULL, '2026-01-01 09:00:00'),
('41', 'BADGE-0041', 'Officer 041', 'Cyber Crime Officer', 'Digital Fraud Unit', 'General', 'Cyber Police Station 11', 'Visakhapatnam', '+919000000041', 'officer041@digitalscam.example', '2019-06-24', 'Investigator', '9a11f963f8045cc1e10a6d3b5c60113fe8354814fa1438c08653021c5f175bb5', '1', NULL, '2026-01-01 09:00:00'),
('42', 'BADGE-0042', 'Officer 042', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Cyber Forensics', 'Cyber Police Station 12', 'Bhubaneswar', '+919000000042', 'officer042@digitalscam.example', '2020-07-02', 'Analyst', '22adc320ab851a5a08067c273e4925903986b4987b3116340f011d1e14946bf0', '1', NULL, '2026-01-01 09:00:00'),
('43', 'BADGE-0043', 'Officer 043', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Financial Fraud', 'Cyber Police Station 13', 'Indore', '+919000000043', 'officer043@digitalscam.example', '2021-08-05', 'Admin', 'f49b39cc3445835733cf3b138e377ff4ac27179cdb11cabd750b7b7a600234c2', '1', NULL, '2026-01-01 09:00:00'),
('44', 'BADGE-0044', 'Officer 044', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Social Media', 'Cyber Police Station 14', 'Patna', '+919000000044', 'officer044@digitalscam.example', '2022-09-08', 'Investigator', '80fcfe30518a923a4539ff323cf6072ec9670c1963c8403356f2f005196d2227', '1', NULL, '2026-01-01 09:00:00'),
('45', 'BADGE-0045', 'Officer 045', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Analytics', 'Cyber Police Station 15', 'Panaji', '+919000000045', 'officer045@digitalscam.example', '2023-10-11', 'Analyst', '82be341bd7508298e7b260e7bbd73b2596deb5bcf71496c9b74d36fdc24cdb17', '1', NULL, '2026-01-01 09:00:00'),
('46', 'BADGE-0046', 'Officer 046', 'Cyber Crime Officer', 'Digital Fraud Unit', 'General', 'Cyber Police Station 1', 'Hyderabad', '+919000000046', 'officer046@digitalscam.example', '2024-11-14', 'Admin', '9c7cecde12a9b5c60759a076d91179431085c4d4c1490888462d6892ed0c1b8c', '1', NULL, '2026-01-01 09:00:00'),
('47', 'BADGE-0047', 'Officer 047', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Cyber Forensics', 'Cyber Police Station 2', 'Bengaluru', '+919000000047', 'officer047@digitalscam.example', '2025-12-17', 'Investigator', 'f2d8c80381a0fe546ec81f526a638f1c2e3b59b984ea15f33a67544b9ed83ead', '1', NULL, '2026-01-01 09:00:00'),
('48', 'BADGE-0048', 'Officer 048', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Financial Fraud', 'Cyber Police Station 3', 'Chennai', '+919000000048', 'officer048@digitalscam.example', '2018-01-20', 'Analyst', 'ed0f673c037d4d8e9b5631c1b80c08d5ae145e8307671f7e22b581a4941f3c6a', '1', NULL, '2026-01-01 09:00:00'),
('49', 'BADGE-0049', 'Officer 049', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Social Media', 'Cyber Police Station 4', 'Kochi', '+919000000049', 'officer049@digitalscam.example', '2019-02-23', 'Admin', '3a12b1ca7dc6f1f8ae0bf9b223625f5ca21641def9dcf8b91ec40d61fc04e635', '1', NULL, '2026-01-01 09:00:00'),
('50', 'BADGE-0050', 'Officer 050', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Analytics', 'Cyber Police Station 5', 'Pune', '+919000000050', 'officer050@digitalscam.example', '2020-03-01', 'Investigator', 'aeba6d9c8e2cb1e21aea65fb68be40f87fa493307efe8a23380ff8ab6a1dca88', '1', NULL, '2026-01-01 09:00:00'),
('51', 'BADGE-0051', 'Officer 051', 'Cyber Crime Officer', 'Digital Fraud Unit', 'General', 'Cyber Police Station 6', 'New Delhi', '+919000000051', 'officer051@digitalscam.example', '2021-04-04', 'Analyst', 'c2710a9181fba8ac6a17c3dadfa9c80218a0ba6eb56f826d1b2a1c36b140108c', '1', NULL, '2026-01-01 09:00:00'),
('52', 'BADGE-0052', 'Officer 052', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Cyber Forensics', 'Cyber Police Station 7', 'Kolkata', '+919000000052', 'officer052@digitalscam.example', '2022-05-07', 'Admin', '059c70d983a4f3652a9f7634f05082806cd0503c364e7e6fccd64290acf0368a', '1', NULL, '2026-01-01 09:00:00'),
('53', 'BADGE-0053', 'Officer 053', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Financial Fraud', 'Cyber Police Station 8', 'Ahmedabad', '+919000000053', 'officer053@digitalscam.example', '2023-06-10', 'Investigator', '77f869a010cd6ae6ba437ae05de7d9c01d75ceb9da595d810607e4d99bc729ab', '1', NULL, '2026-01-01 09:00:00'),
('54', 'BADGE-0054', 'Officer 054', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Social Media', 'Cyber Police Station 9', 'Jaipur', '+919000000054', 'officer054@digitalscam.example', '2024-07-13', 'Analyst', '3efba4076834ded863ca0feea0af9772a324312ea00825dbf8583a2da7076cb3', '1', NULL, '2026-01-01 09:00:00'),
('55', 'BADGE-0055', 'Officer 055', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Analytics', 'Cyber Police Station 10', 'Lucknow', '+919000000055', 'officer055@digitalscam.example', '2025-08-16', 'Admin', 'b590eae5ba6606d18411b96d8119a42d847a01b2aa40dcb577a4d56672dc034d', '1', NULL, '2026-01-01 09:00:00'),
('56', 'BADGE-0056', 'Officer 056', 'Cyber Crime Officer', 'Digital Fraud Unit', 'General', 'Cyber Police Station 11', 'Visakhapatnam', '+919000000056', 'officer056@digitalscam.example', '2018-09-19', 'Investigator', 'd13956b35512aef90e3124ef389ff66344c70050747f835dbca6d853b6d9ebba', '1', NULL, '2026-01-01 09:00:00'),
('57', 'BADGE-0057', 'Officer 057', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Cyber Forensics', 'Cyber Police Station 12', 'Bhubaneswar', '+919000000057', 'officer057@digitalscam.example', '2019-10-22', 'Analyst', '99f1041d399930b955b37f2131b6792167a46f9fb3570cccf448dc8a050af874', '1', NULL, '2026-01-01 09:00:00'),
('58', 'BADGE-0058', 'Officer 058', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Financial Fraud', 'Cyber Police Station 13', 'Indore', '+919000000058', 'officer058@digitalscam.example', '2020-11-25', 'Admin', 'f31669b2e3471b4282dcb254ef200f98c6e2266a5fe8d378d5605dd78f92cde1', '1', NULL, '2026-01-01 09:00:00'),
('59', 'BADGE-0059', 'Officer 059', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Social Media', 'Cyber Police Station 14', 'Patna', '+919000000059', 'officer059@digitalscam.example', '2021-12-03', 'Investigator', 'd4c5625ab76e63fd3b03f24e6760185a3f82d5d3efb09963ac5884c370ea1535', '1', NULL, '2026-01-01 09:00:00'),
('60', 'BADGE-0060', 'Officer 060', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Analytics', 'Cyber Police Station 15', 'Panaji', '+919000000060', 'officer060@digitalscam.example', '2022-01-06', 'Analyst', '168bc11869155bae8616ea6f91fa3bb9abea5a1e1b72d35acc681e8041d6d521', '1', NULL, '2026-01-01 09:00:00'),
('61', 'BADGE-0061', 'Officer 061', 'Cyber Crime Officer', 'Digital Fraud Unit', 'General', 'Cyber Police Station 1', 'Hyderabad', '+919000000061', 'officer061@digitalscam.example', '2023-02-09', 'Admin', '9e829eff39fc1e56eedb6d9faecbd1bcfbfb0397554dea221e7995aea7d304a0', '1', NULL, '2026-01-01 09:00:00'),
('62', 'BADGE-0062', 'Officer 062', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Cyber Forensics', 'Cyber Police Station 2', 'Bengaluru', '+919000000062', 'officer062@digitalscam.example', '2024-03-12', 'Investigator', 'd2171ce053ccd76629bdc1fc2193e2c54cf84ff858795d6f67c29a0fa6a32d52', '1', NULL, '2026-01-01 09:00:00'),
('63', 'BADGE-0063', 'Officer 063', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Financial Fraud', 'Cyber Police Station 3', 'Chennai', '+919000000063', 'officer063@digitalscam.example', '2025-04-15', 'Analyst', 'a72f48a04045f10cb31e1495f03d5de295502f4ae3645de935d36137cc9d2272', '1', NULL, '2026-01-01 09:00:00'),
('64', 'BADGE-0064', 'Officer 064', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Social Media', 'Cyber Police Station 4', 'Kochi', '+919000000064', 'officer064@digitalscam.example', '2018-05-18', 'Admin', 'ce734f162c77f803923270616c12df1bc5c2cb553fd86bef0e058f4eeb916487', '1', NULL, '2026-01-01 09:00:00'),
('65', 'BADGE-0065', 'Officer 065', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Analytics', 'Cyber Police Station 5', 'Pune', '+919000000065', 'officer065@digitalscam.example', '2019-06-21', 'Investigator', '3f52fb14b6f12839e571e428d93389e168e917d01821e48525037754473fab55', '1', NULL, '2026-01-01 09:00:00'),
('66', 'BADGE-0066', 'Officer 066', 'Cyber Crime Officer', 'Digital Fraud Unit', 'General', 'Cyber Police Station 6', 'New Delhi', '+919000000066', 'officer066@digitalscam.example', '2020-07-24', 'Analyst', '696791f5934645dfac56fceded369bda4edbe6fa236ff10d0fcd98d0a4665e0e', '1', NULL, '2026-01-01 09:00:00'),
('67', 'BADGE-0067', 'Officer 067', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Cyber Forensics', 'Cyber Police Station 7', 'Kolkata', '+919000000067', 'officer067@digitalscam.example', '2021-08-02', 'Admin', '1b159f321b4713930d0073681daa5cc0e6895819f5d06810c5431ce0abb61574', '1', NULL, '2026-01-01 09:00:00'),
('68', 'BADGE-0068', 'Officer 068', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Financial Fraud', 'Cyber Police Station 8', 'Ahmedabad', '+919000000068', 'officer068@digitalscam.example', '2022-09-05', 'Investigator', '848ba8089a449c369384660c65946441105f7f60ea41e5f919697cdf101cdf16', '1', NULL, '2026-01-01 09:00:00'),
('69', 'BADGE-0069', 'Officer 069', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Social Media', 'Cyber Police Station 9', 'Jaipur', '+919000000069', 'officer069@digitalscam.example', '2023-10-08', 'Analyst', 'f5e0b0857c00f167eaafa4f102fbf60fd6f2459f1b3c63b1a661d401fb2afc15', '1', NULL, '2026-01-01 09:00:00'),
('70', 'BADGE-0070', 'Officer 070', 'Cyber Crime Officer', 'Digital Fraud Unit', 'Analytics', 'Cyber Police Station 10', 'Lucknow', '+919000000070', 'officer070@digitalscam.example', '2024-11-11', 'Admin', '21f0361de78dc87db20f3138ae7114a8084034a99950b4e65ac24774e6571a8a', '1', NULL, '2026-01-01 09:00:00');


select * from Officer


-- 8. Victim
create table Victim
(
 Victim_ID              int           primary key,
 Location_ID            int           not null references Location(Location_ID),
 Full_Name              varchar(100)  not null,
 Date_Of_Birth          date          null check (Date_Of_Birth <= getdate()),
 Gender                 varchar(12)   not null default 'Undisclosed' check (Gender in ('Male','Female','Other','Undisclosed')),
 Email                  varchar(120)  null check (Email like '%_@_%._%'),
 Phone                  varchar(15)   not null check (Phone not like '%[^0-9+]%'),
 Alternate_Phone        varchar(15)   null check (Alternate_Phone not like '%[^0-9+]%'),
 Address_Line           varchar(200)  null,
 Occupation             varchar(60)   null,
 Income_Range           varchar(15)   null check (Income_Range in ('Below 2L','2L-5L','5L-10L','Above 10L')),
 Preferred_Language     varchar(20)   not null default 'English',
 Is_Identity_Verified   bit           not null default 0,
 Consent_To_Share_Data  bit           not null default 0,
 Is_Active              bit           not null default 1,
 Created_At             datetime      not null default getdate(),
 Updated_At             datetime      null
)

insert into Victim (Victim_ID, Location_ID, Full_Name, Date_Of_Birth, Gender, Email, Phone, Alternate_Phone, Address_Line, Occupation, Income_Range, Preferred_Language, Is_Identity_Verified, Consent_To_Share_Data, Is_Active, Created_At, Updated_At) values
('1', '1', 'Aarav Victim001', '1981-02-03', 'Male', 'victim001@example.test', '+919100000001', NULL, 'Fictional Address 1', 'Teacher', '2L-5L', 'Hindi', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('2', '2', 'Ananya Victim002', '1982-03-05', 'Female', 'victim002@example.test', '+919100000002', NULL, 'Fictional Address 2', 'Engineer', '5L-10L', 'Telugu', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('3', '3', 'Rohan Victim003', '1983-04-07', 'Other', 'victim003@example.test', '+919100000003', NULL, 'Fictional Address 3', 'Business Owner', 'Above 10L', 'Malayalam', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('4', '4', 'Sneha Victim004', '1984-05-09', 'Undisclosed', 'victim004@example.test', '+919100000004', '+919200000004', 'Fictional Address 4', 'Analyst', 'Below 2L', 'Tamil', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('5', '5', 'Vikram Victim005', '1985-06-11', 'Male', 'victim005@example.test', '+919100000005', NULL, 'Fictional Address 5', 'Student', '2L-5L', 'English', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('6', '6', 'Meera Victim006', '1986-07-13', 'Female', 'victim006@example.test', '+919100000006', NULL, 'Fictional Address 6', 'Teacher', '5L-10L', 'Hindi', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('7', '7', 'Kiran Victim007', '1987-08-15', 'Other', 'victim007@example.test', '+919100000007', NULL, 'Fictional Address 7', 'Engineer', 'Above 10L', 'Telugu', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('8', '8', 'Nisha Victim008', '1988-09-17', 'Undisclosed', 'victim008@example.test', '+919100000008', '+919200000008', 'Fictional Address 8', 'Business Owner', 'Below 2L', 'Malayalam', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('9', '9', 'Rahul Victim009', '1989-10-19', 'Male', 'victim009@example.test', '+919100000009', NULL, 'Fictional Address 9', 'Analyst', '2L-5L', 'Tamil', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('10', '10', 'Pooja Victim010', '1990-11-21', 'Female', 'victim010@example.test', '+919100000010', NULL, 'Fictional Address 10', 'Student', '5L-10L', 'English', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('11', '11', 'Arjun Victim011', '1991-12-23', 'Other', 'victim011@example.test', '+919100000011', NULL, 'Fictional Address 11', 'Teacher', 'Above 10L', 'Hindi', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('12', '12', 'Kavya Victim012', '1992-01-25', 'Undisclosed', 'victim012@example.test', '+919100000012', '+919200000012', 'Fictional Address 12', 'Engineer', 'Below 2L', 'Telugu', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('13', '13', 'Aditya Victim013', '1993-02-02', 'Male', 'victim013@example.test', '+919100000013', NULL, 'Fictional Address 13', 'Business Owner', '2L-5L', 'Malayalam', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('14', '14', 'Ishita Victim014', '1994-03-04', 'Female', 'victim014@example.test', '+919100000014', NULL, 'Fictional Address 14', 'Analyst', '5L-10L', 'Tamil', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('15', '15', 'Manoj Victim015', '1995-04-06', 'Other', 'victim015@example.test', '+919100000015', NULL, 'Fictional Address 15', 'Student', 'Above 10L', 'English', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('16', '16', 'Divya Victim016', '1996-05-08', 'Undisclosed', 'victim016@example.test', '+919100000016', '+919200000016', 'Fictional Address 16', 'Teacher', 'Below 2L', 'Hindi', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('17', '17', 'Sanjay Victim017', '1997-06-10', 'Male', 'victim017@example.test', '+919100000017', NULL, 'Fictional Address 17', 'Engineer', '2L-5L', 'Telugu', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('18', '18', 'Neha Victim018', '1998-07-12', 'Female', 'victim018@example.test', '+919100000018', NULL, 'Fictional Address 18', 'Business Owner', '5L-10L', 'Malayalam', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('19', '19', 'Varun Victim019', '1999-08-14', 'Other', 'victim019@example.test', '+919100000019', NULL, 'Fictional Address 19', 'Analyst', 'Above 10L', 'Tamil', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('20', '20', 'Priya Victim020', '2000-09-16', 'Undisclosed', 'victim020@example.test', '+919100000020', '+919200000020', 'Fictional Address 20', 'Student', 'Below 2L', 'English', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('21', '21', 'Aarav Victim021', '2001-10-18', 'Male', 'victim021@example.test', '+919100000021', NULL, 'Fictional Address 21', 'Teacher', '2L-5L', 'Hindi', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('22', '22', 'Ananya Victim022', '2002-11-20', 'Female', 'victim022@example.test', '+919100000022', NULL, 'Fictional Address 22', 'Engineer', '5L-10L', 'Telugu', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('23', '23', 'Rohan Victim023', '2003-12-22', 'Other', 'victim023@example.test', '+919100000023', NULL, 'Fictional Address 23', 'Business Owner', 'Above 10L', 'Malayalam', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('24', '24', 'Sneha Victim024', '2004-01-24', 'Undisclosed', 'victim024@example.test', '+919100000024', '+919200000024', 'Fictional Address 24', 'Analyst', 'Below 2L', 'Tamil', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('25', '25', 'Vikram Victim025', '1980-02-01', 'Male', 'victim025@example.test', '+919100000025', NULL, 'Fictional Address 25', 'Student', '2L-5L', 'English', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('26', '26', 'Meera Victim026', '1981-03-03', 'Female', 'victim026@example.test', '+919100000026', NULL, 'Fictional Address 26', 'Teacher', '5L-10L', 'Hindi', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('27', '27', 'Kiran Victim027', '1982-04-05', 'Other', 'victim027@example.test', '+919100000027', NULL, 'Fictional Address 27', 'Engineer', 'Above 10L', 'Telugu', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('28', '28', 'Nisha Victim028', '1983-05-07', 'Undisclosed', 'victim028@example.test', '+919100000028', '+919200000028', 'Fictional Address 28', 'Business Owner', 'Below 2L', 'Malayalam', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('29', '29', 'Rahul Victim029', '1984-06-09', 'Male', 'victim029@example.test', '+919100000029', NULL, 'Fictional Address 29', 'Analyst', '2L-5L', 'Tamil', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('30', '30', 'Pooja Victim030', '1985-07-11', 'Female', 'victim030@example.test', '+919100000030', NULL, 'Fictional Address 30', 'Student', '5L-10L', 'English', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('31', '31', 'Arjun Victim031', '1986-08-13', 'Other', 'victim031@example.test', '+919100000031', NULL, 'Fictional Address 31', 'Teacher', 'Above 10L', 'Hindi', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('32', '32', 'Kavya Victim032', '1987-09-15', 'Undisclosed', 'victim032@example.test', '+919100000032', '+919200000032', 'Fictional Address 32', 'Engineer', 'Below 2L', 'Telugu', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('33', '33', 'Aditya Victim033', '1988-10-17', 'Male', 'victim033@example.test', '+919100000033', NULL, 'Fictional Address 33', 'Business Owner', '2L-5L', 'Malayalam', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('34', '34', 'Ishita Victim034', '1989-11-19', 'Female', 'victim034@example.test', '+919100000034', NULL, 'Fictional Address 34', 'Analyst', '5L-10L', 'Tamil', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('35', '35', 'Manoj Victim035', '1990-12-21', 'Other', 'victim035@example.test', '+919100000035', NULL, 'Fictional Address 35', 'Student', 'Above 10L', 'English', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('36', '36', 'Divya Victim036', '1991-01-23', 'Undisclosed', 'victim036@example.test', '+919100000036', '+919200000036', 'Fictional Address 36', 'Teacher', 'Below 2L', 'Hindi', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('37', '37', 'Sanjay Victim037', '1992-02-25', 'Male', 'victim037@example.test', '+919100000037', NULL, 'Fictional Address 37', 'Engineer', '2L-5L', 'Telugu', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('38', '38', 'Neha Victim038', '1993-03-02', 'Female', 'victim038@example.test', '+919100000038', NULL, 'Fictional Address 38', 'Business Owner', '5L-10L', 'Malayalam', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('39', '39', 'Varun Victim039', '1994-04-04', 'Other', 'victim039@example.test', '+919100000039', NULL, 'Fictional Address 39', 'Analyst', 'Above 10L', 'Tamil', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('40', '40', 'Priya Victim040', '1995-05-06', 'Undisclosed', 'victim040@example.test', '+919100000040', '+919200000040', 'Fictional Address 40', 'Student', 'Below 2L', 'English', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('41', '41', 'Aarav Victim041', '1996-06-08', 'Male', 'victim041@example.test', '+919100000041', NULL, 'Fictional Address 41', 'Teacher', '2L-5L', 'Hindi', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('42', '42', 'Ananya Victim042', '1997-07-10', 'Female', 'victim042@example.test', '+919100000042', NULL, 'Fictional Address 42', 'Engineer', '5L-10L', 'Telugu', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('43', '43', 'Rohan Victim043', '1998-08-12', 'Other', 'victim043@example.test', '+919100000043', NULL, 'Fictional Address 43', 'Business Owner', 'Above 10L', 'Malayalam', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('44', '44', 'Sneha Victim044', '1999-09-14', 'Undisclosed', 'victim044@example.test', '+919100000044', '+919200000044', 'Fictional Address 44', 'Analyst', 'Below 2L', 'Tamil', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('45', '45', 'Vikram Victim045', '2000-10-16', 'Male', 'victim045@example.test', '+919100000045', NULL, 'Fictional Address 45', 'Student', '2L-5L', 'English', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('46', '46', 'Meera Victim046', '2001-11-18', 'Female', 'victim046@example.test', '+919100000046', NULL, 'Fictional Address 46', 'Teacher', '5L-10L', 'Hindi', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('47', '47', 'Kiran Victim047', '2002-12-20', 'Other', 'victim047@example.test', '+919100000047', NULL, 'Fictional Address 47', 'Engineer', 'Above 10L', 'Telugu', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('48', '48', 'Nisha Victim048', '2003-01-22', 'Undisclosed', 'victim048@example.test', '+919100000048', '+919200000048', 'Fictional Address 48', 'Business Owner', 'Below 2L', 'Malayalam', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('49', '49', 'Rahul Victim049', '2004-02-24', 'Male', 'victim049@example.test', '+919100000049', NULL, 'Fictional Address 49', 'Analyst', '2L-5L', 'Tamil', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('50', '50', 'Pooja Victim050', '1980-03-01', 'Female', 'victim050@example.test', '+919100000050', NULL, 'Fictional Address 50', 'Student', '5L-10L', 'English', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('51', '51', 'Arjun Victim051', '1981-04-03', 'Other', 'victim051@example.test', '+919100000051', NULL, 'Fictional Address 51', 'Teacher', 'Above 10L', 'Hindi', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('52', '52', 'Kavya Victim052', '1982-05-05', 'Undisclosed', 'victim052@example.test', '+919100000052', '+919200000052', 'Fictional Address 52', 'Engineer', 'Below 2L', 'Telugu', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('53', '53', 'Aditya Victim053', '1983-06-07', 'Male', 'victim053@example.test', '+919100000053', NULL, 'Fictional Address 53', 'Business Owner', '2L-5L', 'Malayalam', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('54', '54', 'Ishita Victim054', '1984-07-09', 'Female', 'victim054@example.test', '+919100000054', NULL, 'Fictional Address 54', 'Analyst', '5L-10L', 'Tamil', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('55', '55', 'Manoj Victim055', '1985-08-11', 'Other', 'victim055@example.test', '+919100000055', NULL, 'Fictional Address 55', 'Student', 'Above 10L', 'English', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('56', '56', 'Divya Victim056', '1986-09-13', 'Undisclosed', 'victim056@example.test', '+919100000056', '+919200000056', 'Fictional Address 56', 'Teacher', 'Below 2L', 'Hindi', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('57', '57', 'Sanjay Victim057', '1987-10-15', 'Male', 'victim057@example.test', '+919100000057', NULL, 'Fictional Address 57', 'Engineer', '2L-5L', 'Telugu', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('58', '58', 'Neha Victim058', '1988-11-17', 'Female', 'victim058@example.test', '+919100000058', NULL, 'Fictional Address 58', 'Business Owner', '5L-10L', 'Malayalam', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('59', '59', 'Varun Victim059', '1989-12-19', 'Other', 'victim059@example.test', '+919100000059', NULL, 'Fictional Address 59', 'Analyst', 'Above 10L', 'Tamil', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('60', '60', 'Priya Victim060', '1990-01-21', 'Undisclosed', 'victim060@example.test', '+919100000060', '+919200000060', 'Fictional Address 60', 'Student', 'Below 2L', 'English', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('61', '61', 'Aarav Victim061', '1991-02-23', 'Male', 'victim061@example.test', '+919100000061', NULL, 'Fictional Address 61', 'Teacher', '2L-5L', 'Hindi', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('62', '62', 'Ananya Victim062', '1992-03-25', 'Female', 'victim062@example.test', '+919100000062', NULL, 'Fictional Address 62', 'Engineer', '5L-10L', 'Telugu', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('63', '63', 'Rohan Victim063', '1993-04-02', 'Other', 'victim063@example.test', '+919100000063', NULL, 'Fictional Address 63', 'Business Owner', 'Above 10L', 'Malayalam', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('64', '64', 'Sneha Victim064', '1994-05-04', 'Undisclosed', 'victim064@example.test', '+919100000064', '+919200000064', 'Fictional Address 64', 'Analyst', 'Below 2L', 'Tamil', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('65', '65', 'Vikram Victim065', '1995-06-06', 'Male', 'victim065@example.test', '+919100000065', NULL, 'Fictional Address 65', 'Student', '2L-5L', 'English', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('66', '66', 'Meera Victim066', '1996-07-08', 'Female', 'victim066@example.test', '+919100000066', NULL, 'Fictional Address 66', 'Teacher', '5L-10L', 'Hindi', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('67', '67', 'Kiran Victim067', '1997-08-10', 'Other', 'victim067@example.test', '+919100000067', NULL, 'Fictional Address 67', 'Engineer', 'Above 10L', 'Telugu', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('68', '68', 'Nisha Victim068', '1998-09-12', 'Undisclosed', 'victim068@example.test', '+919100000068', '+919200000068', 'Fictional Address 68', 'Business Owner', 'Below 2L', 'Malayalam', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('69', '69', 'Rahul Victim069', '1999-10-14', 'Male', 'victim069@example.test', '+919100000069', NULL, 'Fictional Address 69', 'Analyst', '2L-5L', 'Tamil', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('70', '70', 'Pooja Victim070', '2000-11-16', 'Female', 'victim070@example.test', '+919100000070', NULL, 'Fictional Address 70', 'Student', '5L-10L', 'English', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('71', '71', 'Arjun Victim071', '2001-12-18', 'Other', 'victim071@example.test', '+919100000071', NULL, 'Fictional Address 71', 'Teacher', 'Above 10L', 'Hindi', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('72', '72', 'Kavya Victim072', '2002-01-20', 'Undisclosed', 'victim072@example.test', '+919100000072', '+919200000072', 'Fictional Address 72', 'Engineer', 'Below 2L', 'Telugu', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('73', '73', 'Aditya Victim073', '2003-02-22', 'Male', 'victim073@example.test', '+919100000073', NULL, 'Fictional Address 73', 'Business Owner', '2L-5L', 'Malayalam', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('74', '74', 'Ishita Victim074', '2004-03-24', 'Female', 'victim074@example.test', '+919100000074', NULL, 'Fictional Address 74', 'Analyst', '5L-10L', 'Tamil', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('75', '75', 'Manoj Victim075', '1980-04-01', 'Other', 'victim075@example.test', '+919100000075', NULL, 'Fictional Address 75', 'Student', 'Above 10L', 'English', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('76', '76', 'Divya Victim076', '1981-05-03', 'Undisclosed', 'victim076@example.test', '+919100000076', '+919200000076', 'Fictional Address 76', 'Teacher', 'Below 2L', 'Hindi', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('77', '77', 'Sanjay Victim077', '1982-06-05', 'Male', 'victim077@example.test', '+919100000077', NULL, 'Fictional Address 77', 'Engineer', '2L-5L', 'Telugu', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('78', '78', 'Neha Victim078', '1983-07-07', 'Female', 'victim078@example.test', '+919100000078', NULL, 'Fictional Address 78', 'Business Owner', '5L-10L', 'Malayalam', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('79', '79', 'Varun Victim079', '1984-08-09', 'Other', 'victim079@example.test', '+919100000079', NULL, 'Fictional Address 79', 'Analyst', 'Above 10L', 'Tamil', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('80', '80', 'Priya Victim080', '1985-09-11', 'Undisclosed', 'victim080@example.test', '+919100000080', '+919200000080', 'Fictional Address 80', 'Student', 'Below 2L', 'English', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('81', '1', 'Aarav Victim081', '1986-10-13', 'Male', 'victim081@example.test', '+919100000081', NULL, 'Fictional Address 81', 'Teacher', '2L-5L', 'Hindi', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('82', '2', 'Ananya Victim082', '1987-11-15', 'Female', 'victim082@example.test', '+919100000082', NULL, 'Fictional Address 82', 'Engineer', '5L-10L', 'Telugu', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('83', '3', 'Rohan Victim083', '1988-12-17', 'Other', 'victim083@example.test', '+919100000083', NULL, 'Fictional Address 83', 'Business Owner', 'Above 10L', 'Malayalam', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('84', '4', 'Sneha Victim084', '1989-01-19', 'Undisclosed', 'victim084@example.test', '+919100000084', '+919200000084', 'Fictional Address 84', 'Analyst', 'Below 2L', 'Tamil', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('85', '5', 'Vikram Victim085', '1990-02-21', 'Male', 'victim085@example.test', '+919100000085', NULL, 'Fictional Address 85', 'Student', '2L-5L', 'English', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('86', '6', 'Meera Victim086', '1991-03-23', 'Female', 'victim086@example.test', '+919100000086', NULL, 'Fictional Address 86', 'Teacher', '5L-10L', 'Hindi', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('87', '7', 'Kiran Victim087', '1992-04-25', 'Other', 'victim087@example.test', '+919100000087', NULL, 'Fictional Address 87', 'Engineer', 'Above 10L', 'Telugu', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('88', '8', 'Nisha Victim088', '1993-05-02', 'Undisclosed', 'victim088@example.test', '+919100000088', '+919200000088', 'Fictional Address 88', 'Business Owner', 'Below 2L', 'Malayalam', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('89', '9', 'Rahul Victim089', '1994-06-04', 'Male', 'victim089@example.test', '+919100000089', NULL, 'Fictional Address 89', 'Analyst', '2L-5L', 'Tamil', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('90', '10', 'Pooja Victim090', '1995-07-06', 'Female', 'victim090@example.test', '+919100000090', NULL, 'Fictional Address 90', 'Student', '5L-10L', 'English', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('91', '11', 'Arjun Victim091', '1996-08-08', 'Other', 'victim091@example.test', '+919100000091', NULL, 'Fictional Address 91', 'Teacher', 'Above 10L', 'Hindi', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('92', '12', 'Kavya Victim092', '1997-09-10', 'Undisclosed', 'victim092@example.test', '+919100000092', '+919200000092', 'Fictional Address 92', 'Engineer', 'Below 2L', 'Telugu', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('93', '13', 'Aditya Victim093', '1998-10-12', 'Male', 'victim093@example.test', '+919100000093', NULL, 'Fictional Address 93', 'Business Owner', '2L-5L', 'Malayalam', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('94', '14', 'Ishita Victim094', '1999-11-14', 'Female', 'victim094@example.test', '+919100000094', NULL, 'Fictional Address 94', 'Analyst', '5L-10L', 'Tamil', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('95', '15', 'Manoj Victim095', '2000-12-16', 'Other', 'victim095@example.test', '+919100000095', NULL, 'Fictional Address 95', 'Student', 'Above 10L', 'English', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('96', '16', 'Divya Victim096', '2001-01-18', 'Undisclosed', 'victim096@example.test', '+919100000096', '+919200000096', 'Fictional Address 96', 'Teacher', 'Below 2L', 'Hindi', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('97', '17', 'Sanjay Victim097', '2002-02-20', 'Male', 'victim097@example.test', '+919100000097', NULL, 'Fictional Address 97', 'Engineer', '2L-5L', 'Telugu', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('98', '18', 'Neha Victim098', '2003-03-22', 'Female', 'victim098@example.test', '+919100000098', NULL, 'Fictional Address 98', 'Business Owner', '5L-10L', 'Malayalam', '1', '1', '1', '2026-01-01 09:00:00', NULL),
('99', '19', 'Varun Victim099', '2004-04-24', 'Other', 'victim099@example.test', '+919100000099', NULL, 'Fictional Address 99', 'Analyst', 'Above 10L', 'Tamil', '0', '1', '1', '2026-01-01 09:00:00', NULL),
('100', '20', 'Priya Victim100', '1980-05-01', 'Undisclosed', 'victim100@example.test', '+919100000100', '+919200000100', 'Fictional Address 100', 'Student', 'Below 2L', 'English', '1', '1', '1', '2026-01-01 09:00:00', NULL);


select * from Victim


-- 9. Report
create table Report
(
 Report_ID            int            primary key,
 Victim_ID            int            not null references Victim(Victim_ID),
 Acknowledged_By      int            null references Officer(Officer_ID),
 Report_Number        varchar(25)    not null unique,
 Reported_Channel     varchar(15)    not null check (Reported_Channel in ('Portal','Helpline','Police Station','Mobile App','Email')),
 Report_Date          datetime       not null default getdate(),
 Incident_Date        date           not null,
 Complaint_Text       varchar(2000)  not null,
 Claimed_Amount_Lost  decimal(14,2)  not null default 0 check (Claimed_Amount_Lost >= 0),
 Priority             varchar(8)     not null default 'Medium' check (Priority in ('Low','Medium','High','Urgent')),
 Status               varchar(12)    not null default 'Submitted' check (Status in ('Submitted','Verified','Converted','Rejected')),
 Acknowledged_At      datetime       null,
 Is_Duplicate         bit            not null default 0,
 Language_Code        varchar(10)    not null default 'en',
 Remarks              varchar(300)   null,
 Created_At           datetime       not null default getdate(),
 Updated_At           datetime       null, check (Incident_Date <= cast(Report_Date as date))
)

INSERT INTO Report (Report_ID, Victim_ID, Acknowledged_By, Report_Number, Reported_Channel, Report_Date, Incident_Date, Complaint_Text, Claimed_Amount_Lost, Priority, Status, Acknowledged_At, Is_Duplicate, Language_Code, Remarks, Created_At, Updated_At)
VALUES
('1', '1', '1', 'RPT-2026-00001', 'Portal', '2026-01-07 01:00:00', '2026-01-06', 'Fictional complaint 1: suspected digital scam and unauthorized payment.', '1321.25', 'Low', 'Submitted', '2026-01-07 03:00:00', '0', 'hi', NULL, '2026-01-07 01:00:00', NULL),
('2', '2', '2', 'RPT-2026-00002', 'Helpline', '2026-01-08 02:00:00', '2026-01-07', 'Fictional complaint 2: suspected digital scam and unauthorized payment.', '1642.50', 'Medium', 'Verified', '2026-01-08 04:00:00', '0', 'te', NULL, '2026-01-08 02:00:00', NULL),
('3', '3', NULL, 'RPT-2026-00003', 'Police Station', '2026-01-09 03:00:00', '2026-01-08', 'Fictional complaint 3: suspected digital scam and unauthorized payment.', '1963.75', 'High', 'Converted', NULL, '0', 'ml', NULL, '2026-01-09 03:00:00', NULL),
('4', '4', '4', 'RPT-2026-00004', 'Mobile App', '2026-01-10 04:00:00', '2026-01-09', 'Fictional complaint 4: suspected digital scam and unauthorized payment.', '2285.00', 'Urgent', 'Rejected', '2026-01-10 06:00:00', '0', 'ta', NULL, '2026-01-10 04:00:00', NULL),
('5', '5', '5', 'RPT-2026-00005', 'Email', '2026-01-11 05:00:00', '2026-01-10', 'Fictional complaint 5: suspected digital scam and unauthorized payment.', '2606.25', 'Low', 'Submitted', '2026-01-11 07:00:00', '0', 'en', NULL, '2026-01-11 05:00:00', NULL),
('6', '6', NULL, 'RPT-2026-00006', 'Portal', '2026-01-12 06:00:00', '2026-01-11', 'Fictional complaint 6: suspected digital scam and unauthorized payment.', '2927.50', 'Medium', 'Verified', NULL, '0', 'hi', NULL, '2026-01-12 06:00:00', NULL),
('7', '7', '7', 'RPT-2026-00007', 'Helpline', '2026-01-13 07:00:00', '2026-01-12', 'Fictional complaint 7: suspected digital scam and unauthorized payment.', '3248.75', 'High', 'Converted', '2026-01-13 09:00:00', '0', 'te', NULL, '2026-01-13 07:00:00', NULL),
('8', '8', '8', 'RPT-2026-00008', 'Police Station', '2026-01-14 00:00:00', '2026-01-13', 'Fictional complaint 8: suspected digital scam and unauthorized payment.', '3570.00', 'Urgent', 'Rejected', '2026-01-14 02:00:00', '0', 'ml', NULL, '2026-01-14 00:00:00', NULL),
('9', '9', NULL, 'RPT-2026-00009', 'Mobile App', '2026-01-15 01:00:00', '2026-01-14', 'Fictional complaint 9: suspected digital scam and unauthorized payment.', '3891.25', 'Low', 'Submitted', NULL, '0', 'ta', NULL, '2026-01-15 01:00:00', NULL),
('10', '10', '10', 'RPT-2026-00010', 'Email', '2026-01-16 02:00:00', '2026-01-15', 'Fictional complaint 10: suspected digital scam and unauthorized payment.', '4212.50', 'Medium', 'Verified', '2026-01-16 04:00:00', '0', 'en', NULL, '2026-01-16 02:00:00', NULL),
('11', '11', '11', 'RPT-2026-00011', 'Portal', '2026-01-17 03:00:00', '2026-01-16', 'Fictional complaint 11: suspected digital scam and unauthorized payment.', '4533.75', 'High', 'Converted', '2026-01-17 05:00:00', '0', 'hi', NULL, '2026-01-17 03:00:00', NULL),
('12', '12', NULL, 'RPT-2026-00012', 'Helpline', '2026-01-18 04:00:00', '2026-01-17', 'Fictional complaint 12: suspected digital scam and unauthorized payment.', '4855.00', 'Urgent', 'Rejected', NULL, '0', 'te', NULL, '2026-01-18 04:00:00', NULL),
('13', '13', '13', 'RPT-2026-00013', 'Police Station', '2026-01-19 05:00:00', '2026-01-18', 'Fictional complaint 13: suspected digital scam and unauthorized payment.', '5176.25', 'Low', 'Submitted', '2026-01-19 07:00:00', '0', 'ml', NULL, '2026-01-19 05:00:00', NULL),
('14', '14', '14', 'RPT-2026-00014', 'Mobile App', '2026-01-20 06:00:00', '2026-01-19', 'Fictional complaint 14: suspected digital scam and unauthorized payment.', '5497.50', 'Medium', 'Verified', '2026-01-20 08:00:00', '0', 'ta', NULL, '2026-01-20 06:00:00', NULL),
('15', '15', NULL, 'RPT-2026-00015', 'Email', '2026-01-21 07:00:00', '2026-01-20', 'Fictional complaint 15: suspected digital scam and unauthorized payment.', '5818.75', 'High', 'Converted', NULL, '0', 'en', NULL, '2026-01-21 07:00:00', NULL),
('16', '16', '16', 'RPT-2026-00016', 'Portal', '2026-01-22 00:00:00', '2026-01-21', 'Fictional complaint 16: suspected digital scam and unauthorized payment.', '6140.00', 'Urgent', 'Rejected', '2026-01-22 02:00:00', '0', 'hi', NULL, '2026-01-22 00:00:00', NULL),
('17', '17', '17', 'RPT-2026-00017', 'Helpline', '2026-01-23 01:00:00', '2026-01-22', 'Fictional complaint 17: suspected digital scam and unauthorized payment.', '6461.25', 'Low', 'Submitted', '2026-01-23 03:00:00', '1', 'te', NULL, '2026-01-23 01:00:00', NULL),
('18', '18', NULL, 'RPT-2026-00018', 'Police Station', '2026-01-24 02:00:00', '2026-01-23', 'Fictional complaint 18: suspected digital scam and unauthorized payment.', '6782.50', 'Medium', 'Verified', NULL, '0', 'ml', NULL, '2026-01-24 02:00:00', NULL),
('19', '19', '19', 'RPT-2026-00019', 'Mobile App', '2026-01-25 03:00:00', '2026-01-24', 'Fictional complaint 19: suspected digital scam and unauthorized payment.', '7103.75', 'High', 'Converted', '2026-01-25 05:00:00', '0', 'ta', NULL, '2026-01-25 03:00:00', NULL),
('20', '20', '20', 'RPT-2026-00020', 'Email', '2026-01-26 04:00:00', '2026-01-25', 'Fictional complaint 20: suspected digital scam and unauthorized payment.', '7425.00', 'Urgent', 'Rejected', '2026-01-26 06:00:00', '0', 'en', NULL, '2026-01-26 04:00:00', NULL),
('21', '21', NULL, 'RPT-2026-00021', 'Portal', '2026-01-27 05:00:00', '2026-01-26', 'Fictional complaint 21: suspected digital scam and unauthorized payment.', '7746.25', 'Low', 'Submitted', NULL, '0', 'hi', NULL, '2026-01-27 05:00:00', NULL),
('22', '22', '22', 'RPT-2026-00022', 'Helpline', '2026-01-28 06:00:00', '2026-01-27', 'Fictional complaint 22: suspected digital scam and unauthorized payment.', '8067.50', 'Medium', 'Verified', '2026-01-28 08:00:00', '0', 'te', NULL, '2026-01-28 06:00:00', NULL),
('23', '23', '23', 'RPT-2026-00023', 'Police Station', '2026-01-29 07:00:00', '2026-01-28', 'Fictional complaint 23: suspected digital scam and unauthorized payment.', '8388.75', 'High', 'Converted', '2026-01-29 09:00:00', '0', 'ml', NULL, '2026-01-29 07:00:00', NULL),
('24', '24', NULL, 'RPT-2026-00024', 'Mobile App', '2026-01-30 00:00:00', '2026-01-29', 'Fictional complaint 24: suspected digital scam and unauthorized payment.', '8710.00', 'Urgent', 'Rejected', NULL, '0', 'ta', NULL, '2026-01-30 00:00:00', NULL),
('25', '25', '25', 'RPT-2026-00025', 'Email', '2026-01-31 01:00:00', '2026-01-30', 'Fictional complaint 25: suspected digital scam and unauthorized payment.', '9031.25', 'Low', 'Submitted', '2026-01-31 03:00:00', '0', 'en', NULL, '2026-01-31 01:00:00', NULL),
('26', '26', '26', 'RPT-2026-00026', 'Portal', '2026-02-01 02:00:00', '2026-01-31', 'Fictional complaint 26: suspected digital scam and unauthorized payment.', '9352.50', 'Medium', 'Verified', '2026-02-01 04:00:00', '0', 'hi', NULL, '2026-02-01 02:00:00', NULL),
('27', '27', NULL, 'RPT-2026-00027', 'Helpline', '2026-02-02 03:00:00', '2026-02-01', 'Fictional complaint 27: suspected digital scam and unauthorized payment.', '9673.75', 'High', 'Converted', NULL, '0', 'te', NULL, '2026-02-02 03:00:00', NULL),
('28', '28', '28', 'RPT-2026-00028', 'Police Station', '2026-02-03 04:00:00', '2026-02-02', 'Fictional complaint 28: suspected digital scam and unauthorized payment.', '9995.00', 'Urgent', 'Rejected', '2026-02-03 06:00:00', '0', 'ml', NULL, '2026-02-03 04:00:00', NULL),
('29', '29', '29', 'RPT-2026-00029', 'Mobile App', '2026-02-04 05:00:00', '2026-02-03', 'Fictional complaint 29: suspected digital scam and unauthorized payment.', '10316.25', 'Low', 'Submitted', '2026-02-04 07:00:00', '0', 'ta', NULL, '2026-02-04 05:00:00', NULL),
('30', '30', NULL, 'RPT-2026-00030', 'Email', '2026-02-05 06:00:00', '2026-02-04', 'Fictional complaint 30: suspected digital scam and unauthorized payment.', '10637.50', 'Medium', 'Verified', NULL, '0', 'en', NULL, '2026-02-05 06:00:00', NULL),
('31', '31', '31', 'RPT-2026-00031', 'Portal', '2026-02-06 07:00:00', '2026-02-05', 'Fictional complaint 31: suspected digital scam and unauthorized payment.', '10958.75', 'High', 'Converted', '2026-02-06 09:00:00', '0', 'hi', NULL, '2026-02-06 07:00:00', NULL),
('32', '32', '32', 'RPT-2026-00032', 'Helpline', '2026-02-07 00:00:00', '2026-02-06', 'Fictional complaint 32: suspected digital scam and unauthorized payment.', '11280.00', 'Urgent', 'Rejected', '2026-02-07 02:00:00', '0', 'te', NULL, '2026-02-07 00:00:00', NULL),
('33', '33', NULL, 'RPT-2026-00033', 'Police Station', '2026-02-08 01:00:00', '2026-02-07', 'Fictional complaint 33: suspected digital scam and unauthorized payment.', '11601.25', 'Low', 'Submitted', NULL, '0', 'ml', NULL, '2026-02-08 01:00:00', NULL),
('34', '34', '34', 'RPT-2026-00034', 'Mobile App', '2026-02-09 02:00:00', '2026-02-08', 'Fictional complaint 34: suspected digital scam and unauthorized payment.', '11922.50', 'Medium', 'Verified', '2026-02-09 04:00:00', '1', 'ta', NULL, '2026-02-09 02:00:00', NULL),
('35', '35', '35', 'RPT-2026-00035', 'Email', '2026-02-10 03:00:00', '2026-02-09', 'Fictional complaint 35: suspected digital scam and unauthorized payment.', '12243.75', 'High', 'Converted', '2026-02-10 05:00:00', '0', 'en', NULL, '2026-02-10 03:00:00', NULL),
('36', '36', NULL, 'RPT-2026-00036', 'Portal', '2026-02-11 04:00:00', '2026-02-10', 'Fictional complaint 36: suspected digital scam and unauthorized payment.', '12565.00', 'Urgent', 'Rejected', NULL, '0', 'hi', NULL, '2026-02-11 04:00:00', NULL),
('37', '37', '37', 'RPT-2026-00037', 'Helpline', '2026-02-12 05:00:00', '2026-02-11', 'Fictional complaint 37: suspected digital scam and unauthorized payment.', '12886.25', 'Low', 'Submitted', '2026-02-12 07:00:00', '0', 'te', NULL, '2026-02-12 05:00:00', NULL),
('38', '38', '38', 'RPT-2026-00038', 'Police Station', '2026-02-13 06:00:00', '2026-02-12', 'Fictional complaint 38: suspected digital scam and unauthorized payment.', '13207.50', 'Medium', 'Verified', '2026-02-13 08:00:00', '0', 'ml', NULL, '2026-02-13 06:00:00', NULL),
('39', '39', NULL, 'RPT-2026-00039', 'Mobile App', '2026-02-14 07:00:00', '2026-02-13', 'Fictional complaint 39: suspected digital scam and unauthorized payment.', '13528.75', 'High', 'Converted', NULL, '0', 'ta', NULL, '2026-02-14 07:00:00', NULL),
('40', '40', '40', 'RPT-2026-00040', 'Email', '2026-02-15 00:00:00', '2026-02-14', 'Fictional complaint 40: suspected digital scam and unauthorized payment.', '13850.00', 'Urgent', 'Rejected', '2026-02-15 02:00:00', '0', 'en', NULL, '2026-02-15 00:00:00', NULL),
('41', '41', '41', 'RPT-2026-00041', 'Portal', '2026-02-16 01:00:00', '2026-02-15', 'Fictional complaint 41: suspected digital scam and unauthorized payment.', '14171.25', 'Low', 'Submitted', '2026-02-16 03:00:00', '0', 'hi', NULL, '2026-02-16 01:00:00', NULL),
('42', '42', NULL, 'RPT-2026-00042', 'Helpline', '2026-02-17 02:00:00', '2026-02-16', 'Fictional complaint 42: suspected digital scam and unauthorized payment.', '14492.50', 'Medium', 'Verified', NULL, '0', 'te', NULL, '2026-02-17 02:00:00', NULL),
('43', '43', '43', 'RPT-2026-00043', 'Police Station', '2026-02-18 03:00:00', '2026-02-17', 'Fictional complaint 43: suspected digital scam and unauthorized payment.', '14813.75', 'High', 'Converted', '2026-02-18 05:00:00', '0', 'ml', NULL, '2026-02-18 03:00:00', NULL),
('44', '44', '44', 'RPT-2026-00044', 'Mobile App', '2026-02-19 04:00:00', '2026-02-18', 'Fictional complaint 44: suspected digital scam and unauthorized payment.', '15135.00', 'Urgent', 'Rejected', '2026-02-19 06:00:00', '0', 'ta', NULL, '2026-02-19 04:00:00', NULL),
('45', '45', NULL, 'RPT-2026-00045', 'Email', '2026-02-20 05:00:00', '2026-02-19', 'Fictional complaint 45: suspected digital scam and unauthorized payment.', '15456.25', 'Low', 'Submitted', NULL, '0', 'en', NULL, '2026-02-20 05:00:00', NULL),
('46', '46', '46', 'RPT-2026-00046', 'Portal', '2026-02-21 06:00:00', '2026-02-20', 'Fictional complaint 46: suspected digital scam and unauthorized payment.', '15777.50', 'Medium', 'Verified', '2026-02-21 08:00:00', '0', 'hi', NULL, '2026-02-21 06:00:00', NULL),
('47', '47', '47', 'RPT-2026-00047', 'Helpline', '2026-02-22 07:00:00', '2026-02-21', 'Fictional complaint 47: suspected digital scam and unauthorized payment.', '16098.75', 'High', 'Converted', '2026-02-22 09:00:00', '0', 'te', NULL, '2026-02-22 07:00:00', NULL),
('48', '48', NULL, 'RPT-2026-00048', 'Police Station', '2026-02-23 00:00:00', '2026-02-22', 'Fictional complaint 48: suspected digital scam and unauthorized payment.', '16420.00', 'Urgent', 'Rejected', NULL, '0', 'ml', NULL, '2026-02-23 00:00:00', NULL),
('49', '49', '49', 'RPT-2026-00049', 'Mobile App', '2026-02-24 01:00:00', '2026-02-23', 'Fictional complaint 49: suspected digital scam and unauthorized payment.', '16741.25', 'Low', 'Submitted', '2026-02-24 03:00:00', '0', 'ta', NULL, '2026-02-24 01:00:00', NULL),
('50', '50', '50', 'RPT-2026-00050', 'Email', '2026-02-25 02:00:00', '2026-02-24', 'Fictional complaint 50: suspected digital scam and unauthorized payment.', '17062.50', 'Medium', 'Verified', '2026-02-25 04:00:00', '0', 'en', NULL, '2026-02-25 02:00:00', NULL),
('51', '51', NULL, 'RPT-2026-00051', 'Portal', '2026-02-26 03:00:00', '2026-02-25', 'Fictional complaint 51: suspected digital scam and unauthorized payment.', '17383.75', 'High', 'Converted', NULL, '1', 'hi', NULL, '2026-02-26 03:00:00', NULL),
('52', '52', '52', 'RPT-2026-00052', 'Helpline', '2026-02-27 04:00:00', '2026-02-26', 'Fictional complaint 52: suspected digital scam and unauthorized payment.', '17705.00', 'Urgent', 'Rejected', '2026-02-27 06:00:00', '0', 'te', NULL, '2026-02-27 04:00:00', NULL),
('53', '53', '53', 'RPT-2026-00053', 'Police Station', '2026-02-28 05:00:00', '2026-02-27', 'Fictional complaint 53: suspected digital scam and unauthorized payment.', '18026.25', 'Low', 'Submitted', '2026-02-28 07:00:00', '0', 'ml', NULL, '2026-02-28 05:00:00', NULL),
('54', '54', NULL, 'RPT-2026-00054', 'Mobile App', '2026-03-01 06:00:00', '2026-02-28', 'Fictional complaint 54: suspected digital scam and unauthorized payment.', '18347.50', 'Medium', 'Verified', NULL, '0', 'ta', NULL, '2026-03-01 06:00:00', NULL),
('55', '55', '55', 'RPT-2026-00055', 'Email', '2026-03-02 07:00:00', '2026-03-01', 'Fictional complaint 55: suspected digital scam and unauthorized payment.', '18668.75', 'High', 'Converted', '2026-03-02 09:00:00', '0', 'en', NULL, '2026-03-02 07:00:00', NULL),
('56', '56', '56', 'RPT-2026-00056', 'Portal', '2026-03-03 00:00:00', '2026-03-02', 'Fictional complaint 56: suspected digital scam and unauthorized payment.', '18990.00', 'Urgent', 'Rejected', '2026-03-03 02:00:00', '0', 'hi', NULL, '2026-03-03 00:00:00', NULL),
('57', '57', NULL, 'RPT-2026-00057', 'Helpline', '2026-03-04 01:00:00', '2026-03-03', 'Fictional complaint 57: suspected digital scam and unauthorized payment.', '19311.25', 'Low', 'Submitted', NULL, '0', 'te', NULL, '2026-03-04 01:00:00', NULL),
('58', '58', '58', 'RPT-2026-00058', 'Police Station', '2026-03-05 02:00:00', '2026-03-04', 'Fictional complaint 58: suspected digital scam and unauthorized payment.', '19632.50', 'Medium', 'Verified', '2026-03-05 04:00:00', '0', 'ml', NULL, '2026-03-05 02:00:00', NULL),
('59', '59', '59', 'RPT-2026-00059', 'Mobile App', '2026-03-06 03:00:00', '2026-03-05', 'Fictional complaint 59: suspected digital scam and unauthorized payment.', '19953.75', 'High', 'Converted', '2026-03-06 05:00:00', '0', 'ta', NULL, '2026-03-06 03:00:00', NULL),
('60', '60', NULL, 'RPT-2026-00060', 'Email', '2026-03-07 04:00:00', '2026-03-06', 'Fictional complaint 60: suspected digital scam and unauthorized payment.', '20275.00', 'Urgent', 'Rejected', NULL, '0', 'en', NULL, '2026-03-07 04:00:00', NULL),
('61', '61', '61', 'RPT-2026-00061', 'Portal', '2026-03-08 05:00:00', '2026-03-07', 'Fictional complaint 61: suspected digital scam and unauthorized payment.', '20596.25', 'Low', 'Submitted', '2026-03-08 07:00:00', '0', 'hi', NULL, '2026-03-08 05:00:00', NULL),
('62', '62', '62', 'RPT-2026-00062', 'Helpline', '2026-03-09 06:00:00', '2026-03-08', 'Fictional complaint 62: suspected digital scam and unauthorized payment.', '20917.50', 'Medium', 'Verified', '2026-03-09 08:00:00', '0', 'te', NULL, '2026-03-09 06:00:00', NULL),
('63', '63', NULL, 'RPT-2026-00063', 'Police Station', '2026-03-10 07:00:00', '2026-03-09', 'Fictional complaint 63: suspected digital scam and unauthorized payment.', '21238.75', 'High', 'Converted', NULL, '0', 'ml', NULL, '2026-03-10 07:00:00', NULL),
('64', '64', '64', 'RPT-2026-00064', 'Mobile App', '2026-03-11 00:00:00', '2026-03-10', 'Fictional complaint 64: suspected digital scam and unauthorized payment.', '21560.00', 'Urgent', 'Rejected', '2026-03-11 02:00:00', '0', 'ta', NULL, '2026-03-11 00:00:00', NULL),
('65', '65', '65', 'RPT-2026-00065', 'Email', '2026-03-12 01:00:00', '2026-03-11', 'Fictional complaint 65: suspected digital scam and unauthorized payment.', '21881.25', 'Low', 'Submitted', '2026-03-12 03:00:00', '0', 'en', NULL, '2026-03-12 01:00:00', NULL),
('66', '66', NULL, 'RPT-2026-00066', 'Portal', '2026-03-13 02:00:00', '2026-03-12', 'Fictional complaint 66: suspected digital scam and unauthorized payment.', '22202.50', 'Medium', 'Verified', NULL, '0', 'hi', NULL, '2026-03-13 02:00:00', NULL),
('67', '67', '67', 'RPT-2026-00067', 'Helpline', '2026-03-14 03:00:00', '2026-03-13', 'Fictional complaint 67: suspected digital scam and unauthorized payment.', '22523.75', 'High', 'Converted', '2026-03-14 05:00:00', '0', 'te', NULL, '2026-03-14 03:00:00', NULL),
('68', '68', '68', 'RPT-2026-00068', 'Police Station', '2026-03-15 04:00:00', '2026-03-14', 'Fictional complaint 68: suspected digital scam and unauthorized payment.', '22845.00', 'Urgent', 'Rejected', '2026-03-15 06:00:00', '1', 'ml', NULL, '2026-03-15 04:00:00', NULL),
('69', '69', NULL, 'RPT-2026-00069', 'Mobile App', '2026-03-16 05:00:00', '2026-03-15', 'Fictional complaint 69: suspected digital scam and unauthorized payment.', '23166.25', 'Low', 'Submitted', NULL, '0', 'ta', NULL, '2026-03-16 05:00:00', NULL),
('70', '70', '70', 'RPT-2026-00070', 'Email', '2026-03-17 06:00:00', '2026-03-16', 'Fictional complaint 70: suspected digital scam and unauthorized payment.', '23487.50', 'Medium', 'Verified', '2026-03-17 08:00:00', '0', 'en', NULL, '2026-03-17 06:00:00', NULL),
('71', '71', '1', 'RPT-2026-00071', 'Portal', '2026-03-18 07:00:00', '2026-03-17', 'Fictional complaint 71: suspected digital scam and unauthorized payment.', '23808.75', 'High', 'Converted', '2026-03-18 09:00:00', '0', 'hi', NULL, '2026-03-18 07:00:00', NULL),
('72', '72', NULL, 'RPT-2026-00072', 'Helpline', '2026-03-19 00:00:00', '2026-03-18', 'Fictional complaint 72: suspected digital scam and unauthorized payment.', '24130.00', 'Urgent', 'Rejected', NULL, '0', 'te', NULL, '2026-03-19 00:00:00', NULL),
('73', '73', '3', 'RPT-2026-00073', 'Police Station', '2026-03-20 01:00:00', '2026-03-19', 'Fictional complaint 73: suspected digital scam and unauthorized payment.', '24451.25', 'Low', 'Submitted', '2026-03-20 03:00:00', '0', 'ml', NULL, '2026-03-20 01:00:00', NULL),
('74', '74', '4', 'RPT-2026-00074', 'Mobile App', '2026-03-21 02:00:00', '2026-03-20', 'Fictional complaint 74: suspected digital scam and unauthorized payment.', '24772.50', 'Medium', 'Verified', '2026-03-21 04:00:00', '0', 'ta', NULL, '2026-03-21 02:00:00', NULL),
('75', '75', NULL, 'RPT-2026-00075', 'Email', '2026-03-22 03:00:00', '2026-03-21', 'Fictional complaint 75: suspected digital scam and unauthorized payment.', '25093.75', 'High', 'Converted', NULL, '0', 'en', NULL, '2026-03-22 03:00:00', NULL),
('76', '76', '6', 'RPT-2026-00076', 'Portal', '2026-03-23 04:00:00', '2026-03-22', 'Fictional complaint 76: suspected digital scam and unauthorized payment.', '25415.00', 'Urgent', 'Rejected', '2026-03-23 06:00:00', '0', 'hi', NULL, '2026-03-23 04:00:00', NULL),
('77', '77', '7', 'RPT-2026-00077', 'Helpline', '2026-03-24 05:00:00', '2026-03-23', 'Fictional complaint 77: suspected digital scam and unauthorized payment.', '25736.25', 'Low', 'Submitted', '2026-03-24 07:00:00', '0', 'te', NULL, '2026-03-24 05:00:00', NULL),
('78', '78', NULL, 'RPT-2026-00078', 'Police Station', '2026-03-25 06:00:00', '2026-03-24', 'Fictional complaint 78: suspected digital scam and unauthorized payment.', '26057.50', 'Medium', 'Verified', NULL, '0', 'ml', NULL, '2026-03-25 06:00:00', NULL),
('79', '79', '9', 'RPT-2026-00079', 'Mobile App', '2026-03-26 07:00:00', '2026-03-25', 'Fictional complaint 79: suspected digital scam and unauthorized payment.', '26378.75', 'High', 'Converted', '2026-03-26 09:00:00', '0', 'ta', NULL, '2026-03-26 07:00:00', NULL),
('80', '80', '10', 'RPT-2026-00080', 'Email', '2026-03-27 00:00:00', '2026-03-26', 'Fictional complaint 80: suspected digital scam and unauthorized payment.', '26700.00', 'Urgent', 'Rejected', '2026-03-27 02:00:00', '0', 'en', NULL, '2026-03-27 00:00:00', NULL),
('81', '81', NULL, 'RPT-2026-00081', 'Portal', '2026-03-28 01:00:00', '2026-03-27', 'Fictional complaint 81: suspected digital scam and unauthorized payment.', '27021.25', 'Low', 'Submitted', NULL, '0', 'hi', NULL, '2026-03-28 01:00:00', NULL),
('82', '82', '12', 'RPT-2026-00082', 'Helpline', '2026-03-29 02:00:00', '2026-03-28', 'Fictional complaint 82: suspected digital scam and unauthorized payment.', '27342.50', 'Medium', 'Verified', '2026-03-29 04:00:00', '0', 'te', NULL, '2026-03-29 02:00:00', NULL),
('83', '83', '13', 'RPT-2026-00083', 'Police Station', '2026-03-30 03:00:00', '2026-03-29', 'Fictional complaint 83: suspected digital scam and unauthorized payment.', '27663.75', 'High', 'Converted', '2026-03-30 05:00:00', '0', 'ml', NULL, '2026-03-30 03:00:00', NULL),
('84', '84', NULL, 'RPT-2026-00084', 'Mobile App', '2026-03-31 04:00:00', '2026-03-30', 'Fictional complaint 84: suspected digital scam and unauthorized payment.', '27985.00', 'Urgent', 'Rejected', NULL, '0', 'ta', NULL, '2026-03-31 04:00:00', NULL),
('85', '85', '15', 'RPT-2026-00085', 'Email', '2026-04-01 05:00:00', '2026-03-31', 'Fictional complaint 85: suspected digital scam and unauthorized payment.', '28306.25', 'Low', 'Submitted', '2026-04-01 07:00:00', '1', 'en', NULL, '2026-04-01 05:00:00', NULL),
('86', '86', '16', 'RPT-2026-00086', 'Portal', '2026-04-02 06:00:00', '2026-04-01', 'Fictional complaint 86: suspected digital scam and unauthorized payment.', '28627.50', 'Medium', 'Verified', '2026-04-02 08:00:00', '0', 'hi', NULL, '2026-04-02 06:00:00', NULL),
('87', '87', NULL, 'RPT-2026-00087', 'Helpline', '2026-04-03 07:00:00', '2026-04-02', 'Fictional complaint 87: suspected digital scam and unauthorized payment.', '28948.75', 'High', 'Converted', NULL, '0', 'te', NULL, '2026-04-03 07:00:00', NULL),
('88', '88', '18', 'RPT-2026-00088', 'Police Station', '2026-04-04 00:00:00', '2026-04-03', 'Fictional complaint 88: suspected digital scam and unauthorized payment.', '29270.00', 'Urgent', 'Rejected', '2026-04-04 02:00:00', '0', 'ml', NULL, '2026-04-04 00:00:00', NULL),
('89', '89', '19', 'RPT-2026-00089', 'Mobile App', '2026-04-05 01:00:00', '2026-04-04', 'Fictional complaint 89: suspected digital scam and unauthorized payment.', '29591.25', 'Low', 'Submitted', '2026-04-05 03:00:00', '0', 'ta', NULL, '2026-04-05 01:00:00', NULL),
('90', '90', NULL, 'RPT-2026-00090', 'Email', '2026-04-06 02:00:00', '2026-04-05', 'Fictional complaint 90: suspected digital scam and unauthorized payment.', '29912.50', 'Medium', 'Verified', NULL, '0', 'en', NULL, '2026-04-06 02:00:00', NULL),
('91', '91', '21', 'RPT-2026-00091', 'Portal', '2026-04-07 03:00:00', '2026-04-06', 'Fictional complaint 91: suspected digital scam and unauthorized payment.', '30233.75', 'High', 'Converted', '2026-04-07 05:00:00', '0', 'hi', NULL, '2026-04-07 03:00:00', NULL),
('92', '92', '22', 'RPT-2026-00092', 'Helpline', '2026-04-08 04:00:00', '2026-04-07', 'Fictional complaint 92: suspected digital scam and unauthorized payment.', '30555.00', 'Urgent', 'Rejected', '2026-04-08 06:00:00', '0', 'te', NULL, '2026-04-08 04:00:00', NULL),
('93', '93', NULL, 'RPT-2026-00093', 'Police Station', '2026-04-09 05:00:00', '2026-04-08', 'Fictional complaint 93: suspected digital scam and unauthorized payment.', '30876.25', 'Low', 'Submitted', NULL, '0', 'ml', NULL, '2026-04-09 05:00:00', NULL),
('94', '94', '24', 'RPT-2026-00094', 'Mobile App', '2026-04-10 06:00:00', '2026-04-09', 'Fictional complaint 94: suspected digital scam and unauthorized payment.', '31197.50', 'Medium', 'Verified', '2026-04-10 08:00:00', '0', 'ta', NULL, '2026-04-10 06:00:00', NULL),
('95', '95', '25', 'RPT-2026-00095', 'Email', '2026-04-11 07:00:00', '2026-04-10', 'Fictional complaint 95: suspected digital scam and unauthorized payment.', '31518.75', 'High', 'Converted', '2026-04-11 09:00:00', '0', 'en', NULL, '2026-04-11 07:00:00', NULL),
('96', '96', NULL, 'RPT-2026-00096', 'Portal', '2026-04-12 00:00:00', '2026-04-11', 'Fictional complaint 96: suspected digital scam and unauthorized payment.', '31840.00', 'Urgent', 'Rejected', NULL, '0', 'hi', NULL, '2026-04-12 00:00:00', NULL),
('97', '97', '27', 'RPT-2026-00097', 'Helpline', '2026-04-13 01:00:00', '2026-04-12', 'Fictional complaint 97: suspected digital scam and unauthorized payment.', '32161.25', 'Low', 'Submitted', '2026-04-13 03:00:00', '0', 'te', NULL, '2026-04-13 01:00:00', NULL),
('98', '98', '28', 'RPT-2026-00098', 'Police Station', '2026-04-14 02:00:00', '2026-04-13', 'Fictional complaint 98: suspected digital scam and unauthorized payment.', '32482.50', 'Medium', 'Verified', '2026-04-14 04:00:00', '0', 'ml', NULL, '2026-04-14 02:00:00', NULL),
('99', '99', NULL, 'RPT-2026-00099', 'Mobile App', '2026-04-15 03:00:00', '2026-04-14', 'Fictional complaint 99: suspected digital scam and unauthorized payment.', '32803.75', 'High', 'Converted', NULL, '0', 'ta', NULL, '2026-04-15 03:00:00', NULL),
('100', '100', '30', 'RPT-2026-00100', 'Email', '2026-04-16 04:00:00', '2026-04-15', 'Fictional complaint 100: suspected digital scam and unauthorized payment.', '33125.00', 'Urgent', 'Rejected', '2026-04-16 06:00:00', '0', 'en', NULL, '2026-04-16 04:00:00', NULL);



select * from Report


-- 10. Fraud_Case (central table)
create table Fraud_Case
(
 Case_ID             int            primary key,
 Victim_ID           int            not null references Victim(Victim_ID),
 Report_ID           int            null references Report(Report_ID),
 Scam_Type_ID        int            not null references Scam_Type(Scam_Type_ID),
 Location_ID         int            not null references Location(Location_ID),
 Status_ID           int            not null references Case_Status(Status_ID),
 Case_Number         varchar(25)    not null unique,
 Incident_Date       date           not null,
 Registered_On       datetime       not null default getdate(),
 Amount_Lost         decimal(14,2)  not null default 0 check (Amount_Lost >= 0),
 Currency            char(3)        not null default 'INR',
 Description         varchar(2000)  not null,
 Priority            varchar(8)     not null default 'Medium' check (Priority in ('Low','Medium','High','Urgent')),
 Detection_Source    varchar(12)    not null default 'Victim' check (Detection_Source in ('Victim','Bank','Police','AI System','Public Tip')),
 Is_Cross_Border     bit            not null default 0,
 Is_Organized_Crime  bit            not null default 0,
 Closed_On           datetime       null,
 Closure_Remarks     varchar(500)   null,
 Created_At          datetime       not null default getdate(),
 Updated_At          datetime       null, check (Closed_On is null or Closed_On >= Registered_On),
 check (Incident_Date <= cast(Registered_On as date))
)

INSERT INTO Fraud_Case (Case_ID, Victim_ID, Report_ID, Scam_Type_ID, Location_ID, Status_ID, Case_Number, Incident_Date, Registered_On, Amount_Lost, Currency, Description, Priority, Detection_Source, Is_Cross_Border, Is_Organized_Crime, Closed_On, Closure_Remarks, Created_At, Updated_At) VALUES
('1', '1', '1', '1', '2', '2', 'CASE-2026-00001', '2026-01-03', '2026-01-04 01:00:00', '2277.35', 'INR', 'Fictional fraud case 1 involving digital scam intelligence analysis.', 'Low', 'Victim', '0', '0', NULL, NULL, '2026-01-04 01:00:00', NULL),
('2', '2', '2', '2', '3', '3', 'CASE-2026-00002', '2026-01-05', '2026-01-06 02:00:00', '3054.7', 'INR', 'Fictional fraud case 2 involving digital scam intelligence analysis.', 'Medium', 'Bank', '0', '0', NULL, NULL, '2026-01-06 02:00:00', NULL),
('3', '3', '3', '3', '4', '4', 'CASE-2026-00003', '2026-01-07', '2026-01-08 03:00:00', '3832.05', 'INR', 'Fictional fraud case 3 involving digital scam intelligence analysis.', 'High', 'Police', '0', '0', NULL, NULL, '2026-01-08 03:00:00', NULL),
('4', '4', '4', '4', '5', '5', 'CASE-2026-00004', '2026-01-09', '2026-01-10 04:00:00', '4609.4', 'INR', 'Fictional fraud case 4 involving digital scam intelligence analysis.', 'Urgent', 'AI System', '0', '0', NULL, NULL, '2026-01-10 04:00:00', NULL),
('5', '5', '5', '5', '6', '6', 'CASE-2026-00005', '2026-01-11', '2026-01-12 05:00:00', '5386.75', 'INR', 'Fictional fraud case 5 involving digital scam intelligence analysis.', 'Low', 'Public Tip', '0', '0', NULL, NULL, '2026-01-12 05:00:00', NULL),
('6', '6', '6', '6', '7', '7', 'CASE-2026-00006', '2026-01-13', '2026-01-14 06:00:00', '6164.1', 'INR', 'Fictional fraud case 6 involving digital scam intelligence analysis.', 'Medium', 'Victim', '0', '0', NULL, NULL, '2026-01-14 06:00:00', NULL),
('7', '7', '7', '7', '8', '8', 'CASE-2026-00007', '2026-01-15', '2026-01-16 07:00:00', '6941.45', 'INR', 'Fictional fraud case 7 involving digital scam intelligence analysis.', 'High', 'Bank', '0', '0', NULL, NULL, '2026-01-16 07:00:00', NULL),
('8', '8', '8', '8', '9', '9', 'CASE-2026-00008', '2026-01-17', '2026-01-18 08:00:00', '7718.8', 'INR', 'Fictional fraud case 8 involving digital scam intelligence analysis.', 'Urgent', 'Police', '0', '0', NULL, NULL, '2026-01-18 08:00:00', NULL),
('9', '9', '9', '9', '10', '10', 'CASE-2026-00009', '2026-01-19', '2026-01-20 09:00:00', '8496.15', 'INR', 'Fictional fraud case 9 involving digital scam intelligence analysis.', 'Low', 'AI System', '0', '0', NULL, NULL, '2026-01-20 09:00:00', NULL),
('10', '10', '10', '10', '11', '11', 'CASE-2026-00010', '2026-01-21', '2026-01-22 00:00:00', '9273.5', 'INR', 'Fictional fraud case 10 involving digital scam intelligence analysis.', 'Medium', 'Public Tip', '0', '0', NULL, NULL, '2026-01-22 00:00:00', NULL),
('11', '11', '11', '11', '12', '12', 'CASE-2026-00011', '2026-01-23', '2026-01-24 01:00:00', '10050.85', 'INR', 'Fictional fraud case 11 involving digital scam intelligence analysis.', 'High', 'Victim', '0', '0', NULL, NULL, '2026-01-24 01:00:00', NULL),
('12', '12', '12', '12', '13', '13', 'CASE-2026-00012', '2026-01-25', '2026-01-26 02:00:00', '10828.2', 'INR', 'Fictional fraud case 12 involving digital scam intelligence analysis.', 'Urgent', 'Bank', '0', '0', NULL, NULL, '2026-01-26 02:00:00', NULL),
('13', '13', '13', '13', '14', '14', 'CASE-2026-00013', '2026-01-27', '2026-01-28 03:00:00', '11605.55', 'INR', 'Fictional fraud case 13 involving digital scam intelligence analysis.', 'Low', 'Police', '1', '0', NULL, NULL, '2026-01-28 03:00:00', NULL),
('14', '14', '14', '14', '15', '15', 'CASE-2026-00014', '2026-01-29', '2026-01-30 04:00:00', '12382.9', 'INR', 'Fictional fraud case 14 involving digital scam intelligence analysis.', 'Medium', 'AI System', '0', '0', NULL, NULL, '2026-01-30 04:00:00', NULL),
('15', '15', '15', '15', '16', '16', 'CASE-2026-00015', '2026-01-31', '2026-02-01 05:00:00', '13160.25', 'INR', 'Fictional fraud case 15 involving digital scam intelligence analysis.', 'High', 'Public Tip', '0', '0', NULL, NULL, '2026-02-01 05:00:00', NULL),
('16', '16', '16', '16', '17', '17', 'CASE-2026-00016', '2026-02-02', '2026-02-03 06:00:00', '13937.6', 'INR', 'Fictional fraud case 16 involving digital scam intelligence analysis.', 'Urgent', 'Victim', '0', '0', NULL, NULL, '2026-02-03 06:00:00', NULL),
('17', '17', '17', '17', '18', '18', 'CASE-2026-00017', '2026-02-04', '2026-02-05 07:00:00', '14714.95', 'INR', 'Fictional fraud case 17 involving digital scam intelligence analysis.', 'Low', 'Bank', '0', '0', NULL, NULL, '2026-02-05 07:00:00', NULL),
('18', '18', '18', '18', '19', '19', 'CASE-2026-00018', '2026-02-06', '2026-02-07 08:00:00', '15492.3', 'INR', 'Fictional fraud case 18 involving digital scam intelligence analysis.', 'Medium', 'Police', '0', '0', NULL, NULL, '2026-02-07 08:00:00', NULL),
('19', '19', '19', '19', '20', '20', 'CASE-2026-00019', '2026-02-08', '2026-02-09 09:00:00', '16269.65', 'INR', 'Fictional fraud case 19 involving digital scam intelligence analysis.', 'High', 'AI System', '0', '1', NULL, NULL, '2026-02-09 09:00:00', NULL),
('20', '20', '20', '20', '21', '21', 'CASE-2026-00020', '2026-02-10', '2026-02-11 00:00:00', '17047.0', 'INR', 'Fictional fraud case 20 involving digital scam intelligence analysis.', 'Urgent', 'Public Tip', '0', '0', NULL, NULL, '2026-02-11 00:00:00', NULL),
('21', '21', '21', '21', '22', '22', 'CASE-2026-00021', '2026-02-12', '2026-02-13 01:00:00', '17824.35', 'INR', 'Fictional fraud case 21 involving digital scam intelligence analysis.', 'Low', 'Victim', '0', '0', NULL, NULL, '2026-02-13 01:00:00', NULL),
('22', '22', '22', '22', '23', '23', 'CASE-2026-00022', '2026-02-14', '2026-02-15 02:00:00', '18601.7', 'INR', 'Fictional fraud case 22 involving digital scam intelligence analysis.', 'Medium', 'Bank', '0', '0', NULL, NULL, '2026-02-15 02:00:00', NULL),
('23', '23', '23', '23', '24', '24', 'CASE-2026-00023', '2026-02-16', '2026-02-17 03:00:00', '19379.05', 'INR', 'Fictional fraud case 23 involving digital scam intelligence analysis.', 'High', 'Police', '0', '0', NULL, NULL, '2026-02-17 03:00:00', NULL),
('24', '24', '24', '24', '25', '25', 'CASE-2026-00024', '2026-02-18', '2026-02-19 04:00:00', '20156.4', 'INR', 'Fictional fraud case 24 involving digital scam intelligence analysis.', 'Urgent', 'AI System', '0', '0', NULL, NULL, '2026-02-19 04:00:00', NULL),
('25', '25', '25', '25', '26', '26', 'CASE-2026-00025', '2026-02-20', '2026-02-21 05:00:00', '20933.75', 'INR', 'Fictional fraud case 25 involving digital scam intelligence analysis.', 'Low', 'Public Tip', '0', '0', NULL, NULL, '2026-02-21 05:00:00', NULL),
('26', '26', '26', '26', '27', '27', 'CASE-2026-00026', '2026-02-22', '2026-02-23 06:00:00', '21711.1', 'INR', 'Fictional fraud case 26 involving digital scam intelligence analysis.', 'Medium', 'Victim', '1', '0', NULL, NULL, '2026-02-23 06:00:00', NULL),
('27', '27', '27', '27', '28', '28', 'CASE-2026-00027', '2026-02-24', '2026-02-25 07:00:00', '22488.45', 'INR', 'Fictional fraud case 27 involving digital scam intelligence analysis.', 'High', 'Bank', '0', '0', NULL, NULL, '2026-02-25 07:00:00', NULL),
('28', '28', '28', '28', '29', '29', 'CASE-2026-00028', '2026-02-26', '2026-02-27 08:00:00', '23265.8', 'INR', 'Fictional fraud case 28 involving digital scam intelligence analysis.', 'Urgent', 'Police', '0', '0', NULL, NULL, '2026-02-27 08:00:00', NULL),
('29', '29', '29', '29', '30', '30', 'CASE-2026-00029', '2026-02-28', '2026-03-01 09:00:00', '24043.15', 'INR', 'Fictional fraud case 29 involving digital scam intelligence analysis.', 'Low', 'AI System', '0', '0', NULL, NULL, '2026-03-01 09:00:00', NULL),
('30', '30', '30', '30', '31', '31', 'CASE-2026-00030', '2026-03-02', '2026-03-03 00:00:00', '24820.5', 'INR', 'Fictional fraud case 30 involving digital scam intelligence analysis.', 'Medium', 'Public Tip', '0', '0', NULL, NULL, '2026-03-03 00:00:00', NULL),
('31', '31', '31', '31', '32', '32', 'CASE-2026-00031', '2026-03-04', '2026-03-05 01:00:00', '25597.85', 'INR', 'Fictional fraud case 31 involving digital scam intelligence analysis.', 'High', 'Victim', '0', '0', NULL, NULL, '2026-03-05 01:00:00', NULL),
('32', '32', '32', '32', '33', '33', 'CASE-2026-00032', '2026-03-06', '2026-03-07 02:00:00', '26375.2', 'INR', 'Fictional fraud case 32 involving digital scam intelligence analysis.', 'Urgent', 'Bank', '0', '0', NULL, NULL, '2026-03-07 02:00:00', NULL),
('33', '33', '33', '33', '34', '34', 'CASE-2026-00033', '2026-03-08', '2026-03-09 03:00:00', '27152.55', 'INR', 'Fictional fraud case 33 involving digital scam intelligence analysis.', 'Low', 'Police', '0', '0', NULL, NULL, '2026-03-09 03:00:00', NULL),
('34', '34', '34', '34', '35', '35', 'CASE-2026-00034', '2026-03-10', '2026-03-11 04:00:00', '27929.9', 'INR', 'Fictional fraud case 34 involving digital scam intelligence analysis.', 'Medium', 'AI System', '0', '0', NULL, NULL, '2026-03-11 04:00:00', NULL),
('35', '35', '35', '35', '36', '36', 'CASE-2026-00035', '2026-03-12', '2026-03-13 05:00:00', '28707.25', 'INR', 'Fictional fraud case 35 involving digital scam intelligence analysis.', 'High', 'Public Tip', '0', '0', NULL, NULL, '2026-03-13 05:00:00', NULL),
('36', '36', '36', '36', '37', '37', 'CASE-2026-00036', '2026-03-14', '2026-03-15 06:00:00', '29484.6', 'INR', 'Fictional fraud case 36 involving digital scam intelligence analysis.', 'Urgent', 'Victim', '0', '0', NULL, NULL, '2026-03-15 06:00:00', NULL),
('37', '37', '37', '37', '38', '38', 'CASE-2026-00037', '2026-03-16', '2026-03-17 07:00:00', '30261.95', 'INR', 'Fictional fraud case 37 involving digital scam intelligence analysis.', 'Low', 'Bank', '0', '0', NULL, NULL, '2026-03-17 07:00:00', NULL),
('38', '38', '38', '38', '39', '39', 'CASE-2026-00038', '2026-03-18', '2026-03-19 08:00:00', '31039.3', 'INR', 'Fictional fraud case 38 involving digital scam intelligence analysis.', 'Medium', 'Police', '0', '1', NULL, NULL, '2026-03-19 08:00:00', NULL),
('39', '39', '39', '39', '40', '40', 'CASE-2026-00039', '2026-03-20', '2026-03-21 09:00:00', '31816.65', 'INR', 'Fictional fraud case 39 involving digital scam intelligence analysis.', 'High', 'AI System', '1', '0', NULL, NULL, '2026-03-21 09:00:00', NULL),
('40', '40', '40', '40', '41', '41', 'CASE-2026-00040', '2026-03-22', '2026-03-23 00:00:00', '32594.0', 'INR', 'Fictional fraud case 40 involving digital scam intelligence analysis.', 'Urgent', 'Public Tip', '0', '0', NULL, NULL, '2026-03-23 00:00:00', NULL),
('41', '41', '41', '41', '42', '42', 'CASE-2026-00041', '2026-03-24', '2026-03-25 01:00:00', '33371.35', 'INR', 'Fictional fraud case 41 involving digital scam intelligence analysis.', 'Low', 'Victim', '0', '0', NULL, NULL, '2026-03-25 01:00:00', NULL),
('42', '42', '42', '42', '43', '43', 'CASE-2026-00042', '2026-03-26', '2026-03-27 02:00:00', '34148.7', 'INR', 'Fictional fraud case 42 involving digital scam intelligence analysis.', 'Medium', 'Bank', '0', '0', NULL, NULL, '2026-03-27 02:00:00', NULL),
('43', '43', '43', '43', '44', '44', 'CASE-2026-00043', '2026-03-28', '2026-03-29 03:00:00', '34926.05', 'INR', 'Fictional fraud case 43 involving digital scam intelligence analysis.', 'High', 'Police', '0', '0', NULL, NULL, '2026-03-29 03:00:00', NULL),
('44', '44', '44', '44', '45', '45', 'CASE-2026-00044', '2026-03-30', '2026-03-31 04:00:00', '35703.4', 'INR', 'Fictional fraud case 44 involving digital scam intelligence analysis.', 'Urgent', 'AI System', '0', '0', NULL, NULL, '2026-03-31 04:00:00', NULL),
('45', '45', '45', '45', '1', '1', 'CASE-2026-00045', '2026-04-01', '2026-04-02 05:00:00', '36480.75', 'INR', 'Fictional fraud case 45 involving digital scam intelligence analysis.', 'Low', 'Public Tip', '0', '0', NULL, NULL, '2026-04-02 05:00:00', NULL),
('46', '46', '46', '46', '2', '2', 'CASE-2026-00046', '2026-04-03', '2026-04-04 06:00:00', '37258.1', 'INR', 'Fictional fraud case 46 involving digital scam intelligence analysis.', 'Medium', 'Victim', '0', '0', NULL, NULL, '2026-04-04 06:00:00', NULL),
('47', '47', '47', '47', '3', '3', 'CASE-2026-00047', '2026-04-05', '2026-04-06 07:00:00', '38035.45', 'INR', 'Fictional fraud case 47 involving digital scam intelligence analysis.', 'High', 'Bank', '0', '0', NULL, NULL, '2026-04-06 07:00:00', NULL),
('48', '48', '48', '48', '4', '4', 'CASE-2026-00048', '2026-04-07', '2026-04-08 08:00:00', '38812.8', 'INR', 'Fictional fraud case 48 involving digital scam intelligence analysis.', 'Urgent', 'Police', '0', '0', NULL, NULL, '2026-04-08 08:00:00', NULL),
('49', '49', '49', '49', '5', '5', 'CASE-2026-00049', '2026-04-09', '2026-04-10 09:00:00', '39590.15', 'INR', 'Fictional fraud case 49 involving digital scam intelligence analysis.', 'Low', 'AI System', '0', '0', NULL, NULL, '2026-04-10 09:00:00', NULL),
('50', '50', '50', '50', '6', '6', 'CASE-2026-00050', '2026-04-11', '2026-04-12 00:00:00', '40367.5', 'INR', 'Fictional fraud case 50 involving digital scam intelligence analysis.', 'Medium', 'Public Tip', '0', '0', NULL, NULL, '2026-04-12 00:00:00', NULL),
('51', '51', '51', '51', '7', '7', 'CASE-2026-00051', '2026-04-13', '2026-04-14 01:00:00', '41144.85', 'INR', 'Fictional fraud case 51 involving digital scam intelligence analysis.', 'High', 'Victim', '0', '0', NULL, NULL, '2026-04-14 01:00:00', NULL),
('52', '52', '52', '52', '8', '8', 'CASE-2026-00052', '2026-04-15', '2026-04-16 02:00:00', '41922.2', 'INR', 'Fictional fraud case 52 involving digital scam intelligence analysis.', 'Urgent', 'Bank', '1', '0', NULL, NULL, '2026-04-16 02:00:00', NULL),
('53', '53', '53', '53', '9', '9', 'CASE-2026-00053', '2026-04-17', '2026-04-18 03:00:00', '42699.55', 'INR', 'Fictional fraud case 53 involving digital scam intelligence analysis.', 'Low', 'Police', '0', '0', NULL, NULL, '2026-04-18 03:00:00', NULL),
('54', '54', '54', '54', '10', '10', 'CASE-2026-00054', '2026-04-19', '2026-04-20 04:00:00', '43476.9', 'INR', 'Fictional fraud case 54 involving digital scam intelligence analysis.', 'Medium', 'AI System', '0', '0', NULL, NULL, '2026-04-20 04:00:00', NULL),
('55', '55', '55', '55', '11', '11', 'CASE-2026-00055', '2026-04-21', '2026-04-22 05:00:00', '44254.25', 'INR', 'Fictional fraud case 55 involving digital scam intelligence analysis.', 'High', 'Public Tip', '0', '0', NULL, NULL, '2026-04-22 05:00:00', NULL),
('56', '56', '56', '56', '12', '12', 'CASE-2026-00056', '2026-04-23', '2026-04-24 06:00:00', '45031.6', 'INR', 'Fictional fraud case 56 involving digital scam intelligence analysis.', 'Urgent', 'Victim', '0', '0', NULL, NULL, '2026-04-24 06:00:00', NULL),
('57', '57', '57', '57', '13', '13', 'CASE-2026-00057', '2026-04-25', '2026-04-26 07:00:00', '45808.95', 'INR', 'Fictional fraud case 57 involving digital scam intelligence analysis.', 'Low', 'Bank', '0', '1', NULL, NULL, '2026-04-26 07:00:00', NULL),
('58', '58', '58', '58', '14', '14', 'CASE-2026-00058', '2026-04-27', '2026-04-28 08:00:00', '46586.3', 'INR', 'Fictional fraud case 58 involving digital scam intelligence analysis.', 'Medium', 'Police', '0', '0', NULL, NULL, '2026-04-28 08:00:00', NULL),
('59', '59', '59', '59', '15', '15', 'CASE-2026-00059', '2026-04-29', '2026-04-30 09:00:00', '47363.65', 'INR', 'Fictional fraud case 59 involving digital scam intelligence analysis.', 'High', 'AI System', '0', '0', NULL, NULL, '2026-04-30 09:00:00', NULL),
('60', '60', '60', '60', '16', '16', 'CASE-2026-00060', '2026-05-01', '2026-05-02 00:00:00', '48141.0', 'INR', 'Fictional fraud case 60 involving digital scam intelligence analysis.', 'Urgent', 'Public Tip', '0', '0', NULL, NULL, '2026-05-02 00:00:00', NULL),
('61', '61', '61', '61', '17', '17', 'CASE-2026-00061', '2026-05-03', '2026-05-04 01:00:00', '48918.35', 'INR', 'Fictional fraud case 61 involving digital scam intelligence analysis.', 'Low', 'Victim', '0', '0', NULL, NULL, '2026-05-04 01:00:00', NULL),
('62', '62', '62', '62', '18', '18', 'CASE-2026-00062', '2026-05-05', '2026-05-06 02:00:00', '49695.7', 'INR', 'Fictional fraud case 62 involving digital scam intelligence analysis.', 'Medium', 'Bank', '0', '0', NULL, NULL, '2026-05-06 02:00:00', NULL),
('63', '63', '63', '63', '19', '19', 'CASE-2026-00063', '2026-05-07', '2026-05-08 03:00:00', '50473.05', 'INR', 'Fictional fraud case 63 involving digital scam intelligence analysis.', 'High', 'Police', '0', '0', NULL, NULL, '2026-05-08 03:00:00', NULL),
('64', '64', '64', '64', '20', '20', 'CASE-2026-00064', '2026-05-09', '2026-05-10 04:00:00', '51250.4', 'INR', 'Fictional fraud case 64 involving digital scam intelligence analysis.', 'Urgent', 'AI System', '0', '0', NULL, NULL, '2026-05-10 04:00:00', NULL),
('65', '65', '65', '65', '21', '21', 'CASE-2026-00065', '2026-05-11', '2026-05-12 05:00:00', '52027.75', 'INR', 'Fictional fraud case 65 involving digital scam intelligence analysis.', 'Low', 'Public Tip', '1', '0', NULL, NULL, '2026-05-12 05:00:00', NULL),
('66', '66', '66', '66', '22', '22', 'CASE-2026-00066', '2026-05-13', '2026-05-14 06:00:00', '52805.1', 'INR', 'Fictional fraud case 66 involving digital scam intelligence analysis.', 'Medium', 'Victim', '0', '0', NULL, NULL, '2026-05-14 06:00:00', NULL),
('67', '67', '67', '67', '23', '23', 'CASE-2026-00067', '2026-05-15', '2026-05-16 07:00:00', '53582.45', 'INR', 'Fictional fraud case 67 involving digital scam intelligence analysis.', 'High', 'Bank', '0', '0', NULL, NULL, '2026-05-16 07:00:00', NULL),
('68', '68', '68', '68', '24', '24', 'CASE-2026-00068', '2026-05-17', '2026-05-18 08:00:00', '54359.8', 'INR', 'Fictional fraud case 68 involving digital scam intelligence analysis.', 'Urgent', 'Police', '0', '0', NULL, NULL, '2026-05-18 08:00:00', NULL),
('69', '69', '69', '69', '25', '25', 'CASE-2026-00069', '2026-05-19', '2026-05-20 09:00:00', '55137.15', 'INR', 'Fictional fraud case 69 involving digital scam intelligence analysis.', 'Low', 'AI System', '0', '0', NULL, NULL, '2026-05-20 09:00:00', NULL),
('70', '70', '70', '70', '26', '26', 'CASE-2026-00070', '2026-05-21', '2026-05-22 00:00:00', '55914.5', 'INR', 'Fictional fraud case 70 involving digital scam intelligence analysis.', 'Medium', 'Public Tip', '0', '0', NULL, NULL, '2026-05-22 00:00:00', NULL),
('71', '71', '71', '71', '27', '27', 'CASE-2026-00071', '2026-05-23', '2026-05-24 01:00:00', '56691.85', 'INR', 'Fictional fraud case 71 involving digital scam intelligence analysis.', 'High', 'Victim', '0', '0', NULL, NULL, '2026-05-24 01:00:00', NULL),
('72', '72', '72', '72', '28', '28', 'CASE-2026-00072', '2026-05-25', '2026-05-26 02:00:00', '57469.2', 'INR', 'Fictional fraud case 72 involving digital scam intelligence analysis.', 'Urgent', 'Bank', '0', '0', NULL, NULL, '2026-05-26 02:00:00', NULL),
('73', '73', '73', '73', '29', '29', 'CASE-2026-00073', '2026-05-27', '2026-05-28 03:00:00', '58246.55', 'INR', 'Fictional fraud case 73 involving digital scam intelligence analysis.', 'Low', 'Police', '0', '0', NULL, NULL, '2026-05-28 03:00:00', NULL),
('74', '74', '74', '74', '30', '30', 'CASE-2026-00074', '2026-05-29', '2026-05-30 04:00:00', '59023.9', 'INR', 'Fictional fraud case 74 involving digital scam intelligence analysis.', 'Medium', 'AI System', '0', '0', NULL, NULL, '2026-05-30 04:00:00', NULL),
('75', '75', '75', '75', '31', '31', 'CASE-2026-00075', '2026-05-31', '2026-06-01 05:00:00', '59801.25', 'INR', 'Fictional fraud case 75 involving digital scam intelligence analysis.', 'High', 'Public Tip', '0', '0', NULL, NULL, '2026-06-01 05:00:00', NULL),
('76', '76', '76', '76', '32', '32', 'CASE-2026-00076', '2026-06-02', '2026-06-03 06:00:00', '60578.6', 'INR', 'Fictional fraud case 76 involving digital scam intelligence analysis.', 'Urgent', 'Victim', '0', '1', NULL, NULL, '2026-06-03 06:00:00', NULL),
('77', '77', '77', '77', '33', '33', 'CASE-2026-00077', '2026-06-04', '2026-06-05 07:00:00', '61355.95', 'INR', 'Fictional fraud case 77 involving digital scam intelligence analysis.', 'Low', 'Bank', '0', '0', NULL, NULL, '2026-06-05 07:00:00', NULL),
('78', '78', '78', '78', '34', '34', 'CASE-2026-00078', '2026-06-06', '2026-06-07 08:00:00', '62133.3', 'INR', 'Fictional fraud case 78 involving digital scam intelligence analysis.', 'Medium', 'Police', '1', '0', NULL, NULL, '2026-06-07 08:00:00', NULL),
('79', '79', '79', '79', '35', '35', 'CASE-2026-00079', '2026-06-08', '2026-06-09 09:00:00', '62910.65', 'INR', 'Fictional fraud case 79 involving digital scam intelligence analysis.', 'High', 'AI System', '0', '0', NULL, NULL, '2026-06-09 09:00:00', NULL),
('80', '80', '80', '80', '36', '36', 'CASE-2026-00080', '2026-06-10', '2026-06-11 00:00:00', '63688.0', 'INR', 'Fictional fraud case 80 involving digital scam intelligence analysis.', 'Urgent', 'Public Tip', '0', '0', NULL, NULL, '2026-06-11 00:00:00', NULL),
('81', '81', '81', '1', '37', '37', 'CASE-2026-00081', '2026-06-12', '2026-06-13 01:00:00', '64465.35', 'INR', 'Fictional fraud case 81 involving digital scam intelligence analysis.', 'Low', 'Victim', '0', '0', NULL, NULL, '2026-06-13 01:00:00', NULL),
('82', '82', '82', '2', '38', '38', 'CASE-2026-00082', '2026-06-14', '2026-06-15 02:00:00', '65242.7', 'INR', 'Fictional fraud case 82 involving digital scam intelligence analysis.', 'Medium', 'Bank', '0', '0', NULL, NULL, '2026-06-15 02:00:00', NULL),
('83', '83', '83', '3', '39', '39', 'CASE-2026-00083', '2026-06-16', '2026-06-17 03:00:00', '66020.05', 'INR', 'Fictional fraud case 83 involving digital scam intelligence analysis.', 'High', 'Police', '0', '0', NULL, NULL, '2026-06-17 03:00:00', NULL),
('84', '84', '84', '4', '40', '40', 'CASE-2026-00084', '2026-06-18', '2026-06-19 04:00:00', '66797.4', 'INR', 'Fictional fraud case 84 involving digital scam intelligence analysis.', 'Urgent', 'AI System', '0', '0', NULL, NULL, '2026-06-19 04:00:00', NULL),
('85', '85', '85', '5', '41', '41', 'CASE-2026-00085', '2026-06-20', '2026-06-21 05:00:00', '67574.75', 'INR', 'Fictional fraud case 85 involving digital scam intelligence analysis.', 'Low', 'Public Tip', '0', '0', NULL, NULL, '2026-06-21 05:00:00', NULL),
('86', '86', '86', '6', '42', '42', 'CASE-2026-00086', '2026-06-22', '2026-06-23 06:00:00', '68352.1', 'INR', 'Fictional fraud case 86 involving digital scam intelligence analysis.', 'Medium', 'Victim', '0', '0', NULL, NULL, '2026-06-23 06:00:00', NULL),
('87', '87', '87', '7', '43', '43', 'CASE-2026-00087', '2026-06-24', '2026-06-25 07:00:00', '69129.45', 'INR', 'Fictional fraud case 87 involving digital scam intelligence analysis.', 'High', 'Bank', '0', '0', NULL, NULL, '2026-06-25 07:00:00', NULL),
('88', '88', '88', '8', '44', '44', 'CASE-2026-00088', '2026-06-26', '2026-06-27 08:00:00', '69906.8', 'INR', 'Fictional fraud case 88 involving digital scam intelligence analysis.', 'Urgent', 'Police', '0', '0', NULL, NULL, '2026-06-27 08:00:00', NULL),
('89', '89', '89', '9', '45', '45', 'CASE-2026-00089', '2026-06-28', '2026-06-29 09:00:00', '70684.15', 'INR', 'Fictional fraud case 89 involving digital scam intelligence analysis.', 'Low', 'AI System', '0', '0', NULL, NULL, '2026-06-29 09:00:00', NULL),
('90', '90', '90', '10', '1', '1', 'CASE-2026-00090', '2026-01-01', '2026-01-02 00:00:00', '71461.5', 'INR', 'Fictional fraud case 90 involving digital scam intelligence analysis.', 'Medium', 'Public Tip', '0', '0', NULL, NULL, '2026-01-02 00:00:00', NULL),
('91', '91', '91', '11', '2', '2', 'CASE-2026-00091', '2026-01-03', '2026-01-04 01:00:00', '72238.85', 'INR', 'Fictional fraud case 91 involving digital scam intelligence analysis.', 'High', 'Victim', '1', '0', NULL, NULL, '2026-01-04 01:00:00', NULL),
('92', '92', '92', '12', '3', '3', 'CASE-2026-00092', '2026-01-05', '2026-01-06 02:00:00', '73016.2', 'INR', 'Fictional fraud case 92 involving digital scam intelligence analysis.', 'Urgent', 'Bank', '0', '0', NULL, NULL, '2026-01-06 02:00:00', NULL),
('93', '93', '93', '13', '4', '4', 'CASE-2026-00093', '2026-01-07', '2026-01-08 03:00:00', '73793.55', 'INR', 'Fictional fraud case 93 involving digital scam intelligence analysis.', 'Low', 'Police', '0', '0', NULL, NULL, '2026-01-08 03:00:00', NULL),
('94', '94', '94', '14', '5', '5', 'CASE-2026-00094', '2026-01-09', '2026-01-10 04:00:00', '74570.9', 'INR', 'Fictional fraud case 94 involving digital scam intelligence analysis.', 'Medium', 'AI System', '0', '0', NULL, NULL, '2026-01-10 04:00:00', NULL),
('95', '95', '95', '15', '6', '6', 'CASE-2026-00095', '2026-01-11', '2026-01-12 05:00:00', '75348.25', 'INR', 'Fictional fraud case 95 involving digital scam intelligence analysis.', 'High', 'Public Tip', '0', '1', NULL, NULL, '2026-01-12 05:00:00', NULL),
('96', '96', '96', '16', '7', '7', 'CASE-2026-00096', '2026-01-13', '2026-01-14 06:00:00', '76125.6', 'INR', 'Fictional fraud case 96 involving digital scam intelligence analysis.', 'Urgent', 'Victim', '0', '0', NULL, NULL, '2026-01-14 06:00:00', NULL),
('97', '97', '97', '17', '8', '8', 'CASE-2026-00097', '2026-01-15', '2026-01-16 07:00:00', '76902.95', 'INR', 'Fictional fraud case 97 involving digital scam intelligence analysis.', 'Low', 'Bank', '0', '0', NULL, NULL, '2026-01-16 07:00:00', NULL),
('98', '98', '98', '18', '9', '9', 'CASE-2026-00098', '2026-01-17', '2026-01-18 08:00:00', '77680.3', 'INR', 'Fictional fraud case 98 involving digital scam intelligence analysis.', 'Medium', 'Police', '0', '0', NULL, NULL, '2026-01-18 08:00:00', NULL),
('99', '99', '99', '19', '10', '10', 'CASE-2026-00099', '2026-01-19', '2026-01-20 09:00:00', '78457.65', 'INR', 'Fictional fraud case 99 involving digital scam intelligence analysis.', 'High', 'AI System', '0', '0', NULL, NULL, '2026-01-20 09:00:00', NULL),
('100', '100', '100', '20', '11', '11', 'CASE-2026-00100', '2026-01-21', '2026-01-22 00:00:00', '79235.0', 'INR', 'Fictional fraud case 100 involving digital scam intelligence analysis.', 'Urgent', 'Public Tip', '0', '0', NULL, NULL, '2026-01-22 00:00:00', NULL);


select * from Fraud_Case

-- 11. Scam_Indicator
create table Scam_Indicator
(
 Indicator_ID       int           primary key,
 Indicator_Type_ID  int           not null references Indicator_Type(Indicator_Type_ID),
 Verified_By        int           null references Officer(Officer_ID),
 Indicator_Value    varchar(250)  not null,
 Description        varchar(300)  null,
 Source             varchar(12)   not null default 'Victim' check (Source in ('Victim','Bank','Police','Telecom','Public Tip','AI System')),
 Risk_Weight        tinyint       not null default 5 check (Risk_Weight between 1 and 10),
 Is_Suspicious      bit           not null default 1,
 Is_Blacklisted     bit           not null default 0,
 Blacklisted_On     datetime      null,
 First_Seen_At      datetime      not null default getdate(),
 Last_Seen_At       datetime      not null default getdate(),
 Verified_At        datetime      null,
 Notes              varchar(300)  null,
 Created_At         datetime      not null default getdate(),
 unique (Indicator_Type_ID, Indicator_Value),
 check (Last_Seen_At >= First_Seen_At),
 check (Is_Blacklisted = 0 or Blacklisted_On is not null)
)

INSERT INTO Scam_Indicator (Indicator_ID, Indicator_Type_ID, Verified_By, Indicator_Value, Description, Source, Risk_Weight, Is_Suspicious, Is_Blacklisted, Blacklisted_On, First_Seen_At, Last_Seen_At, Verified_At, Notes, Created_At) VALUES
('1', '1', NULL, 'indicator-1-0001', 'Fictional indicator value 1 used for case correlation.', 'Victim', '2', '1', '0', NULL, '2026-01-02 00:00:00', '2026-01-03 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('2', '2', NULL, 'indicator-2-0002', 'Fictional indicator value 2 used for case correlation.', 'Bank', '3', '1', '0', NULL, '2026-01-03 00:00:00', '2026-01-05 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('3', '3', NULL, 'indicator-3-0003', 'Fictional indicator value 3 used for case correlation.', 'Police', '4', '1', '0', NULL, '2026-01-04 00:00:00', '2026-01-07 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('4', '4', '4', 'indicator-4-0004', 'Fictional indicator value 4 used for case correlation.', 'Telecom', '5', '1', '0', NULL, '2026-01-05 00:00:00', '2026-01-09 00:00:00', '2026-01-09 00:00:00', NULL, '2026-01-01 09:00:00'),
('5', '5', NULL, 'indicator-5-0005', 'Fictional indicator value 5 used for case correlation.', 'Public Tip', '6', '1', '0', NULL, '2026-01-06 00:00:00', '2026-01-11 00:00:00', NULL, 'Analyst notes.', '2026-01-01 09:00:00'),
('6', '6', NULL, 'indicator-6-0006', 'Fictional indicator value 6 used for case correlation.', 'AI System', '7', '1', '0', NULL, '2026-01-07 00:00:00', '2026-01-13 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('7', '7', NULL, 'indicator-7-0007', 'Fictional indicator value 7 used for case correlation.', 'Victim', '8', '1', '0', NULL, '2026-01-08 00:00:00', '2026-01-15 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('8', '8', '8', 'indicator-8-0008', 'Fictional indicator value 8 used for case correlation.', 'Bank', '9', '1', '0', NULL, '2026-01-09 00:00:00', '2026-01-17 00:00:00', '2026-01-17 00:00:00', NULL, '2026-01-01 09:00:00'),
('9', '9', NULL, 'indicator-9-0009', 'Fictional indicator value 9 used for case correlation.', 'Police', '10', '1', '0', NULL, '2026-01-10 00:00:00', '2026-01-19 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('10', '10', NULL, 'indicator-10-0010', 'Fictional indicator value 10 used for case correlation.', 'Telecom', '1', '1', '0', NULL, '2026-01-11 00:00:00', '2026-01-21 00:00:00', NULL, 'Analyst notes.', '2026-01-01 09:00:00'),
('11', '11', NULL, 'indicator-11-0011', 'Fictional indicator value 11 used for case correlation.', 'Public Tip', '2', '1', '1', '2026-01-23 00:00:00', '2026-01-12 00:00:00', '2026-01-23 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('12', '12', '12', 'indicator-12-0012', 'Fictional indicator value 12 used for case correlation.', 'AI System', '3', '1', '0', NULL, '2026-01-13 00:00:00', '2026-01-25 00:00:00', '2026-01-25 00:00:00', NULL, '2026-01-01 09:00:00'),
('13', '13', NULL, 'indicator-13-0013', 'Fictional indicator value 13 used for case correlation.', 'Victim', '4', '1', '0', NULL, '2026-01-14 00:00:00', '2026-01-27 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('14', '14', NULL, 'indicator-14-0014', 'Fictional indicator value 14 used for case correlation.', 'Bank', '5', '1', '0', NULL, '2026-01-15 00:00:00', '2026-01-29 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('15', '15', NULL, 'indicator-15-0015', 'Fictional indicator value 15 used for case correlation.', 'Police', '6', '1', '0', NULL, '2026-01-16 00:00:00', '2026-01-31 00:00:00', NULL, 'Analyst notes.', '2026-01-01 09:00:00'),
('16', '16', '16', 'indicator-16-0016', 'Fictional indicator value 16 used for case correlation.', 'Telecom', '7', '1', '0', NULL, '2026-01-17 00:00:00', '2026-02-02 00:00:00', '2026-02-02 00:00:00', NULL, '2026-01-01 09:00:00'),
('17', '17', NULL, 'indicator-17-0017', 'Fictional indicator value 17 used for case correlation.', 'Public Tip', '8', '1', '0', NULL, '2026-01-18 00:00:00', '2026-02-04 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('18', '18', NULL, 'indicator-18-0018', 'Fictional indicator value 18 used for case correlation.', 'AI System', '9', '1', '0', NULL, '2026-01-19 00:00:00', '2026-02-06 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('19', '19', NULL, 'indicator-19-0019', 'Fictional indicator value 19 used for case correlation.', 'Victim', '10', '1', '0', NULL, '2026-01-20 00:00:00', '2026-02-08 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('20', '20', '20', 'indicator-20-0020', 'Fictional indicator value 20 used for case correlation.', 'Bank', '1', '1', '0', NULL, '2026-01-21 00:00:00', '2026-01-21 00:00:00', '2026-01-21 00:00:00', 'Analyst notes.', '2026-01-01 09:00:00'),
('21', '21', NULL, 'indicator-21-0021', 'Fictional indicator value 21 used for case correlation.', 'Police', '2', '1', '0', NULL, '2026-01-22 00:00:00', '2026-01-23 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('22', '22', NULL, 'indicator-22-0022', 'Fictional indicator value 22 used for case correlation.', 'Telecom', '3', '1', '1', '2026-01-25 00:00:00', '2026-01-23 00:00:00', '2026-01-25 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('23', '23', NULL, 'indicator-23-0023', 'Fictional indicator value 23 used for case correlation.', 'Public Tip', '4', '1', '0', NULL, '2026-01-24 00:00:00', '2026-01-27 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('24', '24', '24', 'indicator-24-0024', 'Fictional indicator value 24 used for case correlation.', 'AI System', '5', '1', '0', NULL, '2026-01-25 00:00:00', '2026-01-29 00:00:00', '2026-01-29 00:00:00', NULL, '2026-01-01 09:00:00'),
('25', '25', NULL, 'indicator-25-0025', 'Fictional indicator value 25 used for case correlation.', 'Victim', '6', '1', '0', NULL, '2026-01-26 00:00:00', '2026-01-31 00:00:00', NULL, 'Analyst notes.', '2026-01-01 09:00:00'),
('26', '26', NULL, 'indicator-26-0026', 'Fictional indicator value 26 used for case correlation.', 'Bank', '7', '1', '0', NULL, '2026-01-27 00:00:00', '2026-02-02 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('27', '27', NULL, 'indicator-27-0027', 'Fictional indicator value 27 used for case correlation.', 'Police', '8', '1', '0', NULL, '2026-01-28 00:00:00', '2026-02-04 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('28', '28', '28', 'indicator-28-0028', 'Fictional indicator value 28 used for case correlation.', 'Telecom', '9', '1', '0', NULL, '2026-01-29 00:00:00', '2026-02-06 00:00:00', '2026-02-06 00:00:00', NULL, '2026-01-01 09:00:00'),
('29', '29', NULL, 'indicator-29-0029', 'Fictional indicator value 29 used for case correlation.', 'Public Tip', '10', '1', '0', NULL, '2026-01-30 00:00:00', '2026-02-08 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('30', '30', NULL, 'indicator-30-0030', 'Fictional indicator value 30 used for case correlation.', 'AI System', '1', '1', '0', NULL, '2026-01-31 00:00:00', '2026-02-10 00:00:00', NULL, 'Analyst notes.', '2026-01-01 09:00:00'),
('31', '31', NULL, 'indicator-31-0031', 'Fictional indicator value 31 used for case correlation.', 'Victim', '2', '1', '0', NULL, '2026-02-01 00:00:00', '2026-02-12 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('32', '32', '32', 'indicator-32-0032', 'Fictional indicator value 32 used for case correlation.', 'Bank', '3', '1', '0', NULL, '2026-02-02 00:00:00', '2026-02-14 00:00:00', '2026-02-14 00:00:00', NULL, '2026-01-01 09:00:00'),
('33', '33', NULL, 'indicator-33-0033', 'Fictional indicator value 33 used for case correlation.', 'Police', '4', '1', '1', '2026-02-16 00:00:00', '2026-02-03 00:00:00', '2026-02-16 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('34', '34', NULL, 'indicator-34-0034', 'Fictional indicator value 34 used for case correlation.', 'Telecom', '5', '1', '0', NULL, '2026-02-04 00:00:00', '2026-02-18 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('35', '35', NULL, 'indicator-35-0035', 'Fictional indicator value 35 used for case correlation.', 'Public Tip', '6', '1', '0', NULL, '2026-02-05 00:00:00', '2026-02-20 00:00:00', NULL, 'Analyst notes.', '2026-01-01 09:00:00'),
('36', '36', '36', 'indicator-36-0036', 'Fictional indicator value 36 used for case correlation.', 'AI System', '7', '1', '0', NULL, '2026-02-06 00:00:00', '2026-02-22 00:00:00', '2026-02-22 00:00:00', NULL, '2026-01-01 09:00:00'),
('37', '37', NULL, 'indicator-37-0037', 'Fictional indicator value 37 used for case correlation.', 'Victim', '8', '1', '0', NULL, '2026-02-07 00:00:00', '2026-02-24 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('38', '38', NULL, 'indicator-38-0038', 'Fictional indicator value 38 used for case correlation.', 'Bank', '9', '1', '0', NULL, '2026-02-08 00:00:00', '2026-02-26 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('39', '39', NULL, 'indicator-39-0039', 'Fictional indicator value 39 used for case correlation.', 'Police', '10', '1', '0', NULL, '2026-02-09 00:00:00', '2026-02-28 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('40', '40', '40', 'indicator-40-0040', 'Fictional indicator value 40 used for case correlation.', 'Telecom', '1', '1', '0', NULL, '2026-02-10 00:00:00', '2026-02-10 00:00:00', '2026-02-10 00:00:00', 'Analyst notes.', '2026-01-01 09:00:00'),
('41', '41', NULL, 'indicator-41-0041', 'Fictional indicator value 41 used for case correlation.', 'Public Tip', '2', '1', '0', NULL, '2026-02-11 00:00:00', '2026-02-12 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('42', '42', NULL, 'indicator-42-0042', 'Fictional indicator value 42 used for case correlation.', 'AI System', '3', '1', '0', NULL, '2026-02-12 00:00:00', '2026-02-14 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('43', '43', NULL, 'indicator-43-0043', 'Fictional indicator value 43 used for case correlation.', 'Victim', '4', '1', '0', NULL, '2026-02-13 00:00:00', '2026-02-16 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('44', '44', '44', 'indicator-44-0044', 'Fictional indicator value 44 used for case correlation.', 'Bank', '5', '1', '1', '2026-02-18 00:00:00', '2026-02-14 00:00:00', '2026-02-18 00:00:00', '2026-02-18 00:00:00', NULL, '2026-01-01 09:00:00'),
('45', '45', NULL, 'indicator-45-0045', 'Fictional indicator value 45 used for case correlation.', 'Police', '6', '1', '0', NULL, '2026-02-15 00:00:00', '2026-02-20 00:00:00', NULL, 'Analyst notes.', '2026-01-01 09:00:00'),
('46', '46', NULL, 'indicator-46-0046', 'Fictional indicator value 46 used for case correlation.', 'Telecom', '7', '1', '0', NULL, '2026-02-16 00:00:00', '2026-02-22 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('47', '47', NULL, 'indicator-47-0047', 'Fictional indicator value 47 used for case correlation.', 'Public Tip', '8', '1', '0', NULL, '2026-02-17 00:00:00', '2026-02-24 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('48', '48', '48', 'indicator-48-0048', 'Fictional indicator value 48 used for case correlation.', 'AI System', '9', '1', '0', NULL, '2026-02-18 00:00:00', '2026-02-26 00:00:00', '2026-02-26 00:00:00', NULL, '2026-01-01 09:00:00'),
('49', '49', NULL, 'indicator-49-0049', 'Fictional indicator value 49 used for case correlation.', 'Victim', '10', '1', '0', NULL, '2026-02-19 00:00:00', '2026-02-28 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('50', '50', NULL, 'indicator-50-0050', 'Fictional indicator value 50 used for case correlation.', 'Bank', '1', '1', '0', NULL, '2026-02-20 00:00:00', '2026-03-02 00:00:00', NULL, 'Analyst notes.', '2026-01-01 09:00:00'),
('51', '51', NULL, 'indicator-51-0051', 'Fictional indicator value 51 used for case correlation.', 'Police', '2', '1', '0', NULL, '2026-02-21 00:00:00', '2026-03-04 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('52', '52', '52', 'indicator-52-0052', 'Fictional indicator value 52 used for case correlation.', 'Telecom', '3', '1', '0', NULL, '2026-02-22 00:00:00', '2026-03-06 00:00:00', '2026-03-06 00:00:00', NULL, '2026-01-01 09:00:00'),
('53', '53', NULL, 'indicator-53-0053', 'Fictional indicator value 53 used for case correlation.', 'Public Tip', '4', '1', '0', NULL, '2026-02-23 00:00:00', '2026-03-08 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('54', '54', NULL, 'indicator-54-0054', 'Fictional indicator value 54 used for case correlation.', 'AI System', '5', '1', '0', NULL, '2026-02-24 00:00:00', '2026-03-10 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('55', '55', NULL, 'indicator-55-0055', 'Fictional indicator value 55 used for case correlation.', 'Victim', '6', '1', '1', '2026-03-12 00:00:00', '2026-02-25 00:00:00', '2026-03-12 00:00:00', NULL, 'Analyst notes.', '2026-01-01 09:00:00'),
('56', '56', '56', 'indicator-56-0056', 'Fictional indicator value 56 used for case correlation.', 'Bank', '7', '1', '0', NULL, '2026-02-26 00:00:00', '2026-03-14 00:00:00', '2026-03-14 00:00:00', NULL, '2026-01-01 09:00:00'),
('57', '57', NULL, 'indicator-57-0057', 'Fictional indicator value 57 used for case correlation.', 'Police', '8', '1', '0', NULL, '2026-02-27 00:00:00', '2026-03-16 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('58', '58', NULL, 'indicator-58-0058', 'Fictional indicator value 58 used for case correlation.', 'Telecom', '9', '1', '0', NULL, '2026-02-28 00:00:00', '2026-03-18 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('59', '59', NULL, 'indicator-59-0059', 'Fictional indicator value 59 used for case correlation.', 'Public Tip', '10', '1', '0', NULL, '2026-03-01 00:00:00', '2026-03-20 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('60', '60', '60', 'indicator-60-0060', 'Fictional indicator value 60 used for case correlation.', 'AI System', '1', '1', '0', NULL, '2026-03-02 00:00:00', '2026-03-02 00:00:00', '2026-03-02 00:00:00', 'Analyst notes.', '2026-01-01 09:00:00'),
('61', '61', NULL, 'indicator-61-0061', 'Fictional indicator value 61 used for case correlation.', 'Victim', '2', '1', '0', NULL, '2026-03-03 00:00:00', '2026-03-04 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('62', '62', NULL, 'indicator-62-0062', 'Fictional indicator value 62 used for case correlation.', 'Bank', '3', '1', '0', NULL, '2026-03-04 00:00:00', '2026-03-06 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('63', '1', NULL, 'indicator-1-0063', 'Fictional indicator value 63 used for case correlation.', 'Police', '4', '1', '0', NULL, '2026-03-05 00:00:00', '2026-03-08 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('64', '2', '64', 'indicator-2-0064', 'Fictional indicator value 64 used for case correlation.', 'Telecom', '5', '1', '0', NULL, '2026-03-06 00:00:00', '2026-03-10 00:00:00', '2026-03-10 00:00:00', NULL, '2026-01-01 09:00:00'),
('65', '3', NULL, 'indicator-3-0065', 'Fictional indicator value 65 used for case correlation.', 'Public Tip', '6', '1', '0', NULL, '2026-03-07 00:00:00', '2026-03-12 00:00:00', NULL, 'Analyst notes.', '2026-01-01 09:00:00'),
('66', '4', NULL, 'indicator-4-0066', 'Fictional indicator value 66 used for case correlation.', 'AI System', '7', '1', '1', '2026-03-14 00:00:00', '2026-03-08 00:00:00', '2026-03-14 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('67', '5', NULL, 'indicator-5-0067', 'Fictional indicator value 67 used for case correlation.', 'Victim', '8', '1', '0', NULL, '2026-03-09 00:00:00', '2026-03-16 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('68', '6', '68', 'indicator-6-0068', 'Fictional indicator value 68 used for case correlation.', 'Bank', '9', '1', '0', NULL, '2026-03-10 00:00:00', '2026-03-18 00:00:00', '2026-03-18 00:00:00', NULL, '2026-01-01 09:00:00'),
('69', '7', NULL, 'indicator-7-0069', 'Fictional indicator value 69 used for case correlation.', 'Police', '10', '1', '0', NULL, '2026-03-11 00:00:00', '2026-03-20 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('70', '8', NULL, 'indicator-8-0070', 'Fictional indicator value 70 used for case correlation.', 'Telecom', '1', '1', '0', NULL, '2026-03-12 00:00:00', '2026-03-22 00:00:00', NULL, 'Analyst notes.', '2026-01-01 09:00:00'),
('71', '9', NULL, 'indicator-9-0071', 'Fictional indicator value 71 used for case correlation.', 'Public Tip', '2', '1', '0', NULL, '2026-03-13 00:00:00', '2026-03-24 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('72', '10', '2', 'indicator-10-0072', 'Fictional indicator value 72 used for case correlation.', 'AI System', '3', '1', '0', NULL, '2026-03-14 00:00:00', '2026-03-26 00:00:00', '2026-03-26 00:00:00', NULL, '2026-01-01 09:00:00'),
('73', '11', NULL, 'indicator-11-0073', 'Fictional indicator value 73 used for case correlation.', 'Victim', '4', '1', '0', NULL, '2026-03-15 00:00:00', '2026-03-28 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('74', '12', NULL, 'indicator-12-0074', 'Fictional indicator value 74 used for case correlation.', 'Bank', '5', '1', '0', NULL, '2026-03-16 00:00:00', '2026-03-30 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('75', '13', NULL, 'indicator-13-0075', 'Fictional indicator value 75 used for case correlation.', 'Police', '6', '1', '0', NULL, '2026-03-17 00:00:00', '2026-04-01 00:00:00', NULL, 'Analyst notes.', '2026-01-01 09:00:00'),
('76', '14', '6', 'indicator-14-0076', 'Fictional indicator value 76 used for case correlation.', 'Telecom', '7', '1', '0', NULL, '2026-03-18 00:00:00', '2026-04-03 00:00:00', '2026-04-03 00:00:00', NULL, '2026-01-01 09:00:00'),
('77', '15', NULL, 'indicator-15-0077', 'Fictional indicator value 77 used for case correlation.', 'Public Tip', '8', '1', '1', '2026-04-05 00:00:00', '2026-03-19 00:00:00', '2026-04-05 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('78', '16', NULL, 'indicator-16-0078', 'Fictional indicator value 78 used for case correlation.', 'AI System', '9', '1', '0', NULL, '2026-03-20 00:00:00', '2026-04-07 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('79', '17', NULL, 'indicator-17-0079', 'Fictional indicator value 79 used for case correlation.', 'Victim', '10', '1', '0', NULL, '2026-03-21 00:00:00', '2026-04-09 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('80', '18', '10', 'indicator-18-0080', 'Fictional indicator value 80 used for case correlation.', 'Bank', '1', '1', '0', NULL, '2026-03-22 00:00:00', '2026-03-22 00:00:00', '2026-03-22 00:00:00', 'Analyst notes.', '2026-01-01 09:00:00'),
('81', '19', NULL, 'indicator-19-0081', 'Fictional indicator value 81 used for case correlation.', 'Police', '2', '1', '0', NULL, '2026-03-23 00:00:00', '2026-03-24 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('82', '20', NULL, 'indicator-20-0082', 'Fictional indicator value 82 used for case correlation.', 'Telecom', '3', '1', '0', NULL, '2026-03-24 00:00:00', '2026-03-26 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('83', '21', NULL, 'indicator-21-0083', 'Fictional indicator value 83 used for case correlation.', 'Public Tip', '4', '1', '0', NULL, '2026-03-25 00:00:00', '2026-03-28 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('84', '22', '14', 'indicator-22-0084', 'Fictional indicator value 84 used for case correlation.', 'AI System', '5', '1', '0', NULL, '2026-03-26 00:00:00', '2026-03-30 00:00:00', '2026-03-30 00:00:00', NULL, '2026-01-01 09:00:00'),
('85', '23', NULL, 'indicator-23-0085', 'Fictional indicator value 85 used for case correlation.', 'Victim', '6', '1', '0', NULL, '2026-03-27 00:00:00', '2026-04-01 00:00:00', NULL, 'Analyst notes.', '2026-01-01 09:00:00'),
('86', '24', NULL, 'indicator-24-0086', 'Fictional indicator value 86 used for case correlation.', 'Bank', '7', '1', '0', NULL, '2026-03-28 00:00:00', '2026-04-03 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('87', '25', NULL, 'indicator-25-0087', 'Fictional indicator value 87 used for case correlation.', 'Police', '8', '1', '0', NULL, '2026-03-29 00:00:00', '2026-04-05 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('88', '26', '18', 'indicator-26-0088', 'Fictional indicator value 88 used for case correlation.', 'Telecom', '9', '1', '1', '2026-04-07 00:00:00', '2026-03-30 00:00:00', '2026-04-07 00:00:00', '2026-04-07 00:00:00', NULL, '2026-01-01 09:00:00'),
('89', '27', NULL, 'indicator-27-0089', 'Fictional indicator value 89 used for case correlation.', 'Public Tip', '10', '1', '0', NULL, '2026-03-31 00:00:00', '2026-04-09 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('90', '28', NULL, 'indicator-28-0090', 'Fictional indicator value 90 used for case correlation.', 'AI System', '1', '1', '0', NULL, '2026-04-01 00:00:00', '2026-04-11 00:00:00', NULL, 'Analyst notes.', '2026-01-01 09:00:00'),
('91', '29', NULL, 'indicator-29-0091', 'Fictional indicator value 91 used for case correlation.', 'Victim', '2', '1', '0', NULL, '2026-04-02 00:00:00', '2026-04-13 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('92', '30', '22', 'indicator-30-0092', 'Fictional indicator value 92 used for case correlation.', 'Bank', '3', '1', '0', NULL, '2026-04-03 00:00:00', '2026-04-15 00:00:00', '2026-04-15 00:00:00', NULL, '2026-01-01 09:00:00'),
('93', '31', NULL, 'indicator-31-0093', 'Fictional indicator value 93 used for case correlation.', 'Police', '4', '1', '0', NULL, '2026-04-04 00:00:00', '2026-04-17 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('94', '32', NULL, 'indicator-32-0094', 'Fictional indicator value 94 used for case correlation.', 'Telecom', '5', '1', '0', NULL, '2026-04-05 00:00:00', '2026-04-19 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('95', '33', NULL, 'indicator-33-0095', 'Fictional indicator value 95 used for case correlation.', 'Public Tip', '6', '1', '0', NULL, '2026-04-06 00:00:00', '2026-04-21 00:00:00', NULL, 'Analyst notes.', '2026-01-01 09:00:00'),
('96', '34', '26', 'indicator-34-0096', 'Fictional indicator value 96 used for case correlation.', 'AI System', '7', '1', '0', NULL, '2026-04-07 00:00:00', '2026-04-23 00:00:00', '2026-04-23 00:00:00', NULL, '2026-01-01 09:00:00'),
('97', '35', NULL, 'indicator-35-0097', 'Fictional indicator value 97 used for case correlation.', 'Victim', '8', '1', '0', NULL, '2026-04-08 00:00:00', '2026-04-25 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('98', '36', NULL, 'indicator-36-0098', 'Fictional indicator value 98 used for case correlation.', 'Bank', '9', '1', '0', NULL, '2026-04-09 00:00:00', '2026-04-27 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('99', '37', NULL, 'indicator-37-0099', 'Fictional indicator value 99 used for case correlation.', 'Police', '10', '1', '1', '2026-04-29 00:00:00', '2026-04-10 00:00:00', '2026-04-29 00:00:00', NULL, NULL, '2026-01-01 09:00:00'),
('100', '38', '30', 'indicator-38-0100', 'Fictional indicator value 100 used for case correlation.', 'Telecom', '1', '1', '0', NULL, '2026-04-11 00:00:00', '2026-04-11 00:00:00', '2026-04-11 00:00:00', 'Analyst notes.', '2026-01-01 09:00:00');

select * from Scam_Indicator

-- 12. Scammer_Profile
create table Scammer_Profile
(
 Scammer_ID             int           primary key,
 Operating_Location_ID  int           null references Location(Location_ID),
 Alias_Name             varchar(80)   not null,
 Real_Name              varchar(100)  null,
 Primary_Phone          varchar(15)   null check (Primary_Phone not like '%[^0-9+]%'),
 Email                  varchar(120)  null check (Email like '%_@_%._%'),
 Social_Handle          varchar(100)  null,
 Profile_URL            varchar(300)  null,
 Gang_Name              varchar(80)   null,
 Modus_Operandi         varchar(500)  null,
 Estimated_Age_Range    varchar(10)   null check (Estimated_Age_Range in ('18-25','26-35','36-50','50+')),
 Known_Languages        varchar(100)  null,
 Threat_Level           varchar(8)    not null default 'Medium' check (Threat_Level in ('Low','Medium','High','Critical')),
 Status                 varchar(12)   not null default 'Unidentified' check (Status in ('Unidentified','Identified','Absconding','Arrested')),
 First_Seen_On          date          null,
 Last_Active_On         date          null,
 Notes                  varchar(500)  null,
 Created_At             datetime      not null default getdate(),
 Updated_At             datetime      null,
 check (Last_Active_On is null or First_Seen_On is null or Last_Active_On >= First_Seen_On)
)

INSERT INTO Scammer_Profile (Scammer_ID, Operating_Location_ID, Alias_Name, Real_Name, Primary_Phone, Email, Social_Handle, Profile_URL, Gang_Name, Modus_Operandi, Estimated_Age_Range, Known_Languages, Threat_Level, Status, First_Seen_On, Last_Active_On, Notes, Created_At, Updated_At) VALUES
('1', '1', 'Alias-001', 'Fictional Scammer 001', '+918000000001', 'scammer001@example.test', '@scamprofile001', 'https://example.org/profile/1', 'Group-2', 'Uses impersonation and deceptive payment requests.', '18-25', 'Hindi', 'Low', 'Unidentified', '2025-01-02', '2025-02-02', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('2', '2', 'Alias-002', 'Fictional Scammer 002', NULL, 'scammer002@example.test', NULL, 'https://example.org/profile/2', 'Group-3', 'Uses impersonation and deceptive payment requests.', '26-35', 'Telugu', 'Medium', 'Identified', '2025-01-03', '2025-02-04', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('3', '3', 'Alias-003', NULL, '+918000000003', NULL, '@scamprofile003', 'https://example.org/profile/3', 'Group-4', 'Uses impersonation and deceptive payment requests.', '36-50', 'English', 'High', 'Absconding', '2025-01-04', '2025-02-06', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('4', '4', 'Alias-004', 'Fictional Scammer 004', NULL, 'scammer004@example.test', NULL, 'https://example.org/profile/4', NULL, 'Uses impersonation and deceptive payment requests.', '50+', 'Hindi', 'Critical', 'Arrested', '2025-01-05', '2025-02-08', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('5', '5', 'Alias-005', 'Fictional Scammer 005', '+918000000005', 'scammer005@example.test', '@scamprofile005', 'https://example.org/profile/5', 'Group-6', 'Uses impersonation and deceptive payment requests.', '18-25', 'Telugu', 'Low', 'Unidentified', '2025-01-06', '2025-02-10', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('6', '6', 'Alias-006', NULL, NULL, NULL, NULL, 'https://example.org/profile/6', 'Group-7', 'Uses impersonation and deceptive payment requests.', '26-35', 'English', 'Medium', 'Identified', '2025-01-07', '2025-02-12', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('7', '7', 'Alias-007', 'Fictional Scammer 007', '+918000000007', 'scammer007@example.test', '@scamprofile007', 'https://example.org/profile/7', 'Group-8', 'Uses impersonation and deceptive payment requests.', '36-50', 'Hindi', 'High', 'Absconding', '2025-01-08', '2025-02-14', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('8', '8', 'Alias-008', 'Fictional Scammer 008', NULL, 'scammer008@example.test', NULL, 'https://example.org/profile/8', NULL, 'Uses impersonation and deceptive payment requests.', '50+', 'Telugu', 'Critical', 'Arrested', '2025-01-09', '2025-02-16', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('9', '9', 'Alias-009', NULL, '+918000000009', NULL, '@scamprofile009', 'https://example.org/profile/9', 'Group-10', 'Uses impersonation and deceptive payment requests.', '18-25', 'English', 'Low', 'Unidentified', '2025-01-10', '2025-02-18', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('10', '10', 'Alias-010', 'Fictional Scammer 010', NULL, 'scammer010@example.test', NULL, 'https://example.org/profile/10', 'Group-11', 'Uses impersonation and deceptive payment requests.', '26-35', 'Hindi', 'Medium', 'Identified', '2025-01-11', '2025-02-20', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('11', '11', 'Alias-011', 'Fictional Scammer 011', '+918000000011', 'scammer011@example.test', '@scamprofile011', 'https://example.org/profile/11', 'Group-12', 'Uses impersonation and deceptive payment requests.', '36-50', 'Telugu', 'High', 'Absconding', '2025-01-12', '2025-02-22', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('12', '12', 'Alias-012', NULL, NULL, NULL, NULL, 'https://example.org/profile/12', NULL, 'Uses impersonation and deceptive payment requests.', '50+', 'English', 'Critical', 'Arrested', '2025-01-13', '2025-02-24', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('13', '13', 'Alias-013', 'Fictional Scammer 013', '+918000000013', 'scammer013@example.test', '@scamprofile013', 'https://example.org/profile/13', 'Group-2', 'Uses impersonation and deceptive payment requests.', '18-25', 'Hindi', 'Low', 'Unidentified', '2025-01-14', '2025-02-26', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('14', '14', 'Alias-014', 'Fictional Scammer 014', NULL, 'scammer014@example.test', NULL, 'https://example.org/profile/14', 'Group-3', 'Uses impersonation and deceptive payment requests.', '26-35', 'Telugu', 'Medium', 'Identified', '2025-01-15', '2025-02-28', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('15', '15', 'Alias-015', NULL, '+918000000015', NULL, '@scamprofile015', 'https://example.org/profile/15', 'Group-4', 'Uses impersonation and deceptive payment requests.', '36-50', 'English', 'High', 'Absconding', '2025-01-16', '2025-03-02', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('16', '16', 'Alias-016', 'Fictional Scammer 016', NULL, 'scammer016@example.test', NULL, 'https://example.org/profile/16', NULL, 'Uses impersonation and deceptive payment requests.', '50+', 'Hindi', 'Critical', 'Arrested', '2025-01-17', '2025-03-04', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('17', '17', 'Alias-017', 'Fictional Scammer 017', '+918000000017', 'scammer017@example.test', '@scamprofile017', 'https://example.org/profile/17', 'Group-6', 'Uses impersonation and deceptive payment requests.', '18-25', 'Telugu', 'Low', 'Unidentified', '2025-01-18', '2025-03-06', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('18', '18', 'Alias-018', NULL, NULL, NULL, NULL, 'https://example.org/profile/18', 'Group-7', 'Uses impersonation and deceptive payment requests.', '26-35', 'English', 'Medium', 'Identified', '2025-01-19', '2025-03-08', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('19', '19', 'Alias-019', 'Fictional Scammer 019', '+918000000019', 'scammer019@example.test', '@scamprofile019', 'https://example.org/profile/19', 'Group-8', 'Uses impersonation and deceptive payment requests.', '36-50', 'Hindi', 'High', 'Absconding', '2025-01-20', '2025-03-10', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('20', '20', 'Alias-020', 'Fictional Scammer 020', NULL, 'scammer020@example.test', NULL, 'https://example.org/profile/20', NULL, 'Uses impersonation and deceptive payment requests.', '50+', 'Telugu', 'Critical', 'Arrested', '2025-01-21', '2025-03-12', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('21', '21', 'Alias-021', NULL, '+918000000021', NULL, '@scamprofile021', 'https://example.org/profile/21', 'Group-10', 'Uses impersonation and deceptive payment requests.', '18-25', 'English', 'Low', 'Unidentified', '2025-01-22', '2025-03-14', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('22', '22', 'Alias-022', 'Fictional Scammer 022', NULL, 'scammer022@example.test', NULL, 'https://example.org/profile/22', 'Group-11', 'Uses impersonation and deceptive payment requests.', '26-35', 'Hindi', 'Medium', 'Identified', '2025-01-23', '2025-03-16', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('23', '23', 'Alias-023', 'Fictional Scammer 023', '+918000000023', 'scammer023@example.test', '@scamprofile023', 'https://example.org/profile/23', 'Group-12', 'Uses impersonation and deceptive payment requests.', '36-50', 'Telugu', 'High', 'Absconding', '2025-01-24', '2025-03-18', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('24', '24', 'Alias-024', NULL, NULL, NULL, NULL, 'https://example.org/profile/24', NULL, 'Uses impersonation and deceptive payment requests.', '50+', 'English', 'Critical', 'Arrested', '2025-01-25', '2025-03-20', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('25', '25', 'Alias-025', 'Fictional Scammer 025', '+918000000025', 'scammer025@example.test', '@scamprofile025', 'https://example.org/profile/25', 'Group-2', 'Uses impersonation and deceptive payment requests.', '18-25', 'Hindi', 'Low', 'Unidentified', '2025-01-26', '2025-03-22', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('26', '26', 'Alias-026', 'Fictional Scammer 026', NULL, 'scammer026@example.test', NULL, 'https://example.org/profile/26', 'Group-3', 'Uses impersonation and deceptive payment requests.', '26-35', 'Telugu', 'Medium', 'Identified', '2025-01-27', '2025-03-24', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('27', '27', 'Alias-027', NULL, '+918000000027', NULL, '@scamprofile027', 'https://example.org/profile/27', 'Group-4', 'Uses impersonation and deceptive payment requests.', '36-50', 'English', 'High', 'Absconding', '2025-01-28', '2025-03-26', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('28', '28', 'Alias-028', 'Fictional Scammer 028', NULL, 'scammer028@example.test', NULL, 'https://example.org/profile/28', NULL, 'Uses impersonation and deceptive payment requests.', '50+', 'Hindi', 'Critical', 'Arrested', '2025-01-29', '2025-03-28', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('29', '29', 'Alias-029', 'Fictional Scammer 029', '+918000000029', 'scammer029@example.test', '@scamprofile029', 'https://example.org/profile/29', 'Group-6', 'Uses impersonation and deceptive payment requests.', '18-25', 'Telugu', 'Low', 'Unidentified', '2025-01-30', '2025-03-30', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('30', '30', 'Alias-030', NULL, NULL, NULL, NULL, 'https://example.org/profile/30', 'Group-7', 'Uses impersonation and deceptive payment requests.', '26-35', 'English', 'Medium', 'Identified', '2025-01-31', '2025-04-01', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('31', '31', 'Alias-031', 'Fictional Scammer 031', '+918000000031', 'scammer031@example.test', '@scamprofile031', 'https://example.org/profile/31', 'Group-8', 'Uses impersonation and deceptive payment requests.', '36-50', 'Hindi', 'High', 'Absconding', '2025-02-01', '2025-04-03', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('32', '32', 'Alias-032', 'Fictional Scammer 032', NULL, 'scammer032@example.test', NULL, 'https://example.org/profile/32', NULL, 'Uses impersonation and deceptive payment requests.', '50+', 'Telugu', 'Critical', 'Arrested', '2025-02-02', '2025-04-05', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('33', '33', 'Alias-033', NULL, '+918000000033', NULL, '@scamprofile033', 'https://example.org/profile/33', 'Group-10', 'Uses impersonation and deceptive payment requests.', '18-25', 'English', 'Low', 'Unidentified', '2025-02-03', '2025-04-07', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('34', '34', 'Alias-034', 'Fictional Scammer 034', NULL, 'scammer034@example.test', NULL, 'https://example.org/profile/34', 'Group-11', 'Uses impersonation and deceptive payment requests.', '26-35', 'Hindi', 'Medium', 'Identified', '2025-02-04', '2025-04-09', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('35', '35', 'Alias-035', 'Fictional Scammer 035', '+918000000035', 'scammer035@example.test', '@scamprofile035', 'https://example.org/profile/35', 'Group-12', 'Uses impersonation and deceptive payment requests.', '36-50', 'Telugu', 'High', 'Absconding', '2025-02-05', '2025-04-11', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('36', '36', 'Alias-036', NULL, NULL, NULL, NULL, 'https://example.org/profile/36', NULL, 'Uses impersonation and deceptive payment requests.', '50+', 'English', 'Critical', 'Arrested', '2025-02-06', '2025-04-13', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('37', '37', 'Alias-037', 'Fictional Scammer 037', '+918000000037', 'scammer037@example.test', '@scamprofile037', 'https://example.org/profile/37', 'Group-2', 'Uses impersonation and deceptive payment requests.', '18-25', 'Hindi', 'Low', 'Unidentified', '2025-02-07', '2025-04-15', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('38', '38', 'Alias-038', 'Fictional Scammer 038', NULL, 'scammer038@example.test', NULL, 'https://example.org/profile/38', 'Group-3', 'Uses impersonation and deceptive payment requests.', '26-35', 'Telugu', 'Medium', 'Identified', '2025-02-08', '2025-04-17', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('39', '39', 'Alias-039', NULL, '+918000000039', NULL, '@scamprofile039', 'https://example.org/profile/39', 'Group-4', 'Uses impersonation and deceptive payment requests.', '36-50', 'English', 'High', 'Absconding', '2025-02-09', '2025-04-19', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('40', '40', 'Alias-040', 'Fictional Scammer 040', NULL, 'scammer040@example.test', NULL, 'https://example.org/profile/40', NULL, 'Uses impersonation and deceptive payment requests.', '50+', 'Hindi', 'Critical', 'Arrested', '2025-02-10', '2025-04-21', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('41', '41', 'Alias-041', 'Fictional Scammer 041', '+918000000041', 'scammer041@example.test', '@scamprofile041', 'https://example.org/profile/41', 'Group-6', 'Uses impersonation and deceptive payment requests.', '18-25', 'Telugu', 'Low', 'Unidentified', '2025-02-11', '2025-04-23', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('42', '42', 'Alias-042', NULL, NULL, NULL, NULL, 'https://example.org/profile/42', 'Group-7', 'Uses impersonation and deceptive payment requests.', '26-35', 'English', 'Medium', 'Identified', '2025-02-12', '2025-04-25', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('43', '43', 'Alias-043', 'Fictional Scammer 043', '+918000000043', 'scammer043@example.test', '@scamprofile043', 'https://example.org/profile/43', 'Group-8', 'Uses impersonation and deceptive payment requests.', '36-50', 'Hindi', 'High', 'Absconding', '2025-02-13', '2025-04-27', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('44', '44', 'Alias-044', 'Fictional Scammer 044', NULL, 'scammer044@example.test', NULL, 'https://example.org/profile/44', NULL, 'Uses impersonation and deceptive payment requests.', '50+', 'Telugu', 'Critical', 'Arrested', '2025-02-14', '2025-04-29', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('45', '45', 'Alias-045', NULL, '+918000000045', NULL, '@scamprofile045', 'https://example.org/profile/45', 'Group-10', 'Uses impersonation and deceptive payment requests.', '18-25', 'English', 'Low', 'Unidentified', '2025-02-15', '2025-05-01', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('46', '46', 'Alias-046', 'Fictional Scammer 046', NULL, 'scammer046@example.test', NULL, 'https://example.org/profile/46', 'Group-11', 'Uses impersonation and deceptive payment requests.', '26-35', 'Hindi', 'Medium', 'Identified', '2025-02-16', '2025-05-03', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('47', '47', 'Alias-047', 'Fictional Scammer 047', '+918000000047', 'scammer047@example.test', '@scamprofile047', 'https://example.org/profile/47', 'Group-12', 'Uses impersonation and deceptive payment requests.', '36-50', 'Telugu', 'High', 'Absconding', '2025-02-17', '2025-05-05', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('48', '48', 'Alias-048', NULL, NULL, NULL, NULL, 'https://example.org/profile/48', NULL, 'Uses impersonation and deceptive payment requests.', '50+', 'English', 'Critical', 'Arrested', '2025-02-18', '2025-05-07', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('49', '49', 'Alias-049', 'Fictional Scammer 049', '+918000000049', 'scammer049@example.test', '@scamprofile049', 'https://example.org/profile/49', 'Group-2', 'Uses impersonation and deceptive payment requests.', '18-25', 'Hindi', 'Low', 'Unidentified', '2025-02-19', '2025-05-09', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('50', '50', 'Alias-050', 'Fictional Scammer 050', NULL, 'scammer050@example.test', NULL, 'https://example.org/profile/50', 'Group-3', 'Uses impersonation and deceptive payment requests.', '26-35', 'Telugu', 'Medium', 'Identified', '2025-02-20', '2025-05-11', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('51', '51', 'Alias-051', NULL, '+918000000051', NULL, '@scamprofile051', 'https://example.org/profile/51', 'Group-4', 'Uses impersonation and deceptive payment requests.', '36-50', 'English', 'High', 'Absconding', '2025-02-21', '2025-05-13', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('52', '52', 'Alias-052', 'Fictional Scammer 052', NULL, 'scammer052@example.test', NULL, 'https://example.org/profile/52', NULL, 'Uses impersonation and deceptive payment requests.', '50+', 'Hindi', 'Critical', 'Arrested', '2025-02-22', '2025-05-15', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('53', '53', 'Alias-053', 'Fictional Scammer 053', '+918000000053', 'scammer053@example.test', '@scamprofile053', 'https://example.org/profile/53', 'Group-6', 'Uses impersonation and deceptive payment requests.', '18-25', 'Telugu', 'Low', 'Unidentified', '2025-02-23', '2025-05-17', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('54', '54', 'Alias-054', NULL, NULL, NULL, NULL, 'https://example.org/profile/54', 'Group-7', 'Uses impersonation and deceptive payment requests.', '26-35', 'English', 'Medium', 'Identified', '2025-02-24', '2025-05-19', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('55', '55', 'Alias-055', 'Fictional Scammer 055', '+918000000055', 'scammer055@example.test', '@scamprofile055', 'https://example.org/profile/55', 'Group-8', 'Uses impersonation and deceptive payment requests.', '36-50', 'Hindi', 'High', 'Absconding', '2025-02-25', '2025-05-21', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('56', '56', 'Alias-056', 'Fictional Scammer 056', NULL, 'scammer056@example.test', NULL, 'https://example.org/profile/56', NULL, 'Uses impersonation and deceptive payment requests.', '50+', 'Telugu', 'Critical', 'Arrested', '2025-02-26', '2025-05-23', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('57', '57', 'Alias-057', NULL, '+918000000057', NULL, '@scamprofile057', 'https://example.org/profile/57', 'Group-10', 'Uses impersonation and deceptive payment requests.', '18-25', 'English', 'Low', 'Unidentified', '2025-02-27', '2025-05-25', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('58', '58', 'Alias-058', 'Fictional Scammer 058', NULL, 'scammer058@example.test', NULL, 'https://example.org/profile/58', 'Group-11', 'Uses impersonation and deceptive payment requests.', '26-35', 'Hindi', 'Medium', 'Identified', '2025-02-28', '2025-05-27', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('59', '59', 'Alias-059', 'Fictional Scammer 059', '+918000000059', 'scammer059@example.test', '@scamprofile059', 'https://example.org/profile/59', 'Group-12', 'Uses impersonation and deceptive payment requests.', '36-50', 'Telugu', 'High', 'Absconding', '2025-03-01', '2025-05-29', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('60', '60', 'Alias-060', NULL, NULL, NULL, NULL, 'https://example.org/profile/60', NULL, 'Uses impersonation and deceptive payment requests.', '50+', 'English', 'Critical', 'Arrested', '2025-03-02', '2025-05-31', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('61', '61', 'Alias-061', 'Fictional Scammer 061', '+918000000061', 'scammer061@example.test', '@scamprofile061', 'https://example.org/profile/61', 'Group-2', 'Uses impersonation and deceptive payment requests.', '18-25', 'Hindi', 'Low', 'Unidentified', '2025-03-03', '2025-06-02', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('62', '62', 'Alias-062', 'Fictional Scammer 062', NULL, 'scammer062@example.test', NULL, 'https://example.org/profile/62', 'Group-3', 'Uses impersonation and deceptive payment requests.', '26-35', 'Telugu', 'Medium', 'Identified', '2025-03-04', '2025-06-04', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('63', '63', 'Alias-063', NULL, '+918000000063', NULL, '@scamprofile063', 'https://example.org/profile/63', 'Group-4', 'Uses impersonation and deceptive payment requests.', '36-50', 'English', 'High', 'Absconding', '2025-03-05', '2025-06-06', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('64', '64', 'Alias-064', 'Fictional Scammer 064', NULL, 'scammer064@example.test', NULL, 'https://example.org/profile/64', NULL, 'Uses impersonation and deceptive payment requests.', '50+', 'Hindi', 'Critical', 'Arrested', '2025-03-06', '2025-06-08', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('65', '65', 'Alias-065', 'Fictional Scammer 065', '+918000000065', 'scammer065@example.test', '@scamprofile065', 'https://example.org/profile/65', 'Group-6', 'Uses impersonation and deceptive payment requests.', '18-25', 'Telugu', 'Low', 'Unidentified', '2025-03-07', '2025-06-10', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('66', '66', 'Alias-066', NULL, NULL, NULL, NULL, 'https://example.org/profile/66', 'Group-7', 'Uses impersonation and deceptive payment requests.', '26-35', 'English', 'Medium', 'Identified', '2025-03-08', '2025-06-12', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('67', '67', 'Alias-067', 'Fictional Scammer 067', '+918000000067', 'scammer067@example.test', '@scamprofile067', 'https://example.org/profile/67', 'Group-8', 'Uses impersonation and deceptive payment requests.', '36-50', 'Hindi', 'High', 'Absconding', '2025-03-09', '2025-06-14', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('68', '68', 'Alias-068', 'Fictional Scammer 068', NULL, 'scammer068@example.test', NULL, 'https://example.org/profile/68', NULL, 'Uses impersonation and deceptive payment requests.', '50+', 'Telugu', 'Critical', 'Arrested', '2025-03-10', '2025-06-16', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('69', '69', 'Alias-069', NULL, '+918000000069', NULL, '@scamprofile069', 'https://example.org/profile/69', 'Group-10', 'Uses impersonation and deceptive payment requests.', '18-25', 'English', 'Low', 'Unidentified', '2025-03-11', '2025-06-18', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('70', '70', 'Alias-070', 'Fictional Scammer 070', NULL, 'scammer070@example.test', NULL, 'https://example.org/profile/70', 'Group-11', 'Uses impersonation and deceptive payment requests.', '26-35', 'Hindi', 'Medium', 'Identified', '2025-03-12', '2025-06-20', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('71', '71', 'Alias-071', 'Fictional Scammer 071', '+918000000071', 'scammer071@example.test', '@scamprofile071', 'https://example.org/profile/71', 'Group-12', 'Uses impersonation and deceptive payment requests.', '36-50', 'Telugu', 'High', 'Absconding', '2025-03-13', '2025-06-22', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('72', '72', 'Alias-072', NULL, NULL, NULL, NULL, 'https://example.org/profile/72', NULL, 'Uses impersonation and deceptive payment requests.', '50+', 'English', 'Critical', 'Arrested', '2025-03-14', '2025-06-24', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('73', '73', 'Alias-073', 'Fictional Scammer 073', '+918000000073', 'scammer073@example.test', '@scamprofile073', 'https://example.org/profile/73', 'Group-2', 'Uses impersonation and deceptive payment requests.', '18-25', 'Hindi', 'Low', 'Unidentified', '2025-03-15', '2025-06-26', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('74', '74', 'Alias-074', 'Fictional Scammer 074', NULL, 'scammer074@example.test', NULL, 'https://example.org/profile/74', 'Group-3', 'Uses impersonation and deceptive payment requests.', '26-35', 'Telugu', 'Medium', 'Identified', '2025-03-16', '2025-06-28', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL),
('75', '75', 'Alias-075', NULL, '+918000000075', NULL, '@scamprofile075', 'https://example.org/profile/75', 'Group-4', 'Uses impersonation and deceptive payment requests.', '36-50', 'English', 'High', 'Absconding', '2025-03-17', '2025-06-30', 'Fictional intelligence profile.', '2026-01-01 09:00:00', NULL);

select * from Scammer_Profile


-- 13. Suspect_Account
create table Suspect_Account
(
 Account_ID           int           primary key,
 Scammer_ID           int           null references Scammer_Profile(Scammer_ID),
 Payment_Method_ID    int           not null references Payment_Method(Payment_Method_ID),
 Frozen_By            int           null references Officer(Officer_ID),
 Account_Type         varchar(10)   not null check (Account_Type in ('Savings','Current','Wallet','Card','Crypto')),
 Account_Holder_Name  varchar(100)  not null,
 Account_Number       varchar(30)   null,
 UPI_ID               varchar(60)   null,
 Bank_Name            varchar(80)   null,
 IFSC_Code            char(11)      null check (IFSC_Code like '[A-Z][A-Z][A-Z][A-Z]0______'),
 Account_Status       varchar(12)   not null default 'Active' check (Account_Status in ('Active','Frozen','Closed','Under Review')),
 Is_Mule_Account      bit           not null default 0,
 Risk_Level           varchar(8)    not null default 'Medium' check (Risk_Level in ('Low','Medium','High','Critical')),
 Frozen_On            datetime      null,
 Reported_Date        date          not null default getdate(),
 Notes                varchar(300)  null,
 Created_At           datetime      not null default getdate(),
 check (Account_Number is not null or UPI_ID is not null),
 check (Account_Status <> 'Frozen' or Frozen_On is not null)
)

-- unique only when value exists (a normal UNIQUE allows just one NULL)
create unique index UX_Acc_Number on Suspect_Account(Bank_Name, Account_Number) where Account_Number is not null
create unique index UX_Acc_UPI    on Suspect_Account(UPI_ID) where UPI_ID is not null



INSERT INTO Suspect_Account (Account_ID, Scammer_ID, Payment_Method_ID, Frozen_By, Account_Type, Account_Holder_Name, Account_Number, UPI_ID, Bank_Name, IFSC_Code, Account_Status, Is_Mule_Account, Risk_Level, Frozen_On, Reported_Date, Notes, Created_At) VALUES
('1', '1', '1', NULL, 'Savings', 'Account Holder 001', '100000000001', NULL, 'National Bank', 'ABCD0000001', 'Active', '0', 'Low', NULL, '2026-01-02', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('2', '2', '2', NULL, 'Current', 'Account Holder 002', '100000000002', NULL, 'Private Bank', 'ABCD0000002', 'Frozen', '0', 'Medium', '2026-05-03 10:00:00', '2026-01-03', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('3', '3', '3', NULL, 'Wallet', 'Account Holder 003', NULL, 'receiver003@upi', NULL, NULL, 'Closed', '0', 'High', NULL, '2026-01-04', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('4', '4', '4', NULL, 'Card', 'Account Holder 004', '100000000004', NULL, 'State Bank', 'ABCD0000004', 'Under Review', '0', 'Critical', NULL, '2026-01-05', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('5', '5', '5', '5', 'Crypto', 'Account Holder 005', NULL, 'crypto005@wallet', NULL, NULL, 'Active', '0', 'Low', NULL, '2026-01-06', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('6', '6', '6', NULL, 'Savings', 'Account Holder 006', '100000000006', NULL, 'Private Bank', 'ABCD0000006', 'Frozen', '1', 'Medium', '2026-05-07 10:00:00', '2026-01-07', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('7', '7', '7', NULL, 'Current', 'Account Holder 007', '100000000007', NULL, 'Digital Bank', 'ABCD0000007', 'Closed', '0', 'High', NULL, '2026-01-08', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('8', '8', '8', NULL, 'Wallet', 'Account Holder 008', NULL, 'receiver008@upi', NULL, NULL, 'Under Review', '0', 'Critical', NULL, '2026-01-09', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('9', '9', '9', NULL, 'Card', 'Account Holder 009', '100000000009', NULL, 'National Bank', 'ABCD0000009', 'Active', '0', 'Low', NULL, '2026-01-10', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('10', '10', '10', '10', 'Crypto', 'Account Holder 010', NULL, 'crypto010@wallet', NULL, NULL, 'Frozen', '0', 'Medium', '2026-05-11 10:00:00', '2026-01-11', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('11', '11', '11', NULL, 'Savings', 'Account Holder 011', '100000000011', NULL, 'Digital Bank', 'ABCD0000011', 'Closed', '0', 'High', NULL, '2026-01-12', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('12', '12', '12', NULL, 'Current', 'Account Holder 012', '100000000012', NULL, 'State Bank', 'ABCD0000012', 'Under Review', '1', 'Critical', NULL, '2026-01-13', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('13', '13', '13', NULL, 'Wallet', 'Account Holder 013', NULL, 'receiver013@upi', NULL, NULL, 'Active', '0', 'Low', NULL, '2026-01-14', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('14', '14', '14', NULL, 'Card', 'Account Holder 014', '100000000014', NULL, 'Private Bank', 'ABCD0000014', 'Frozen', '0', 'Medium', '2026-05-15 10:00:00', '2026-01-15', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('15', '15', '15', '15', 'Crypto', 'Account Holder 015', NULL, 'crypto015@wallet', NULL, NULL, 'Closed', '0', 'High', NULL, '2026-01-16', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('16', '16', '16', NULL, 'Savings', 'Account Holder 016', '100000000016', NULL, 'State Bank', 'ABCD0000016', 'Under Review', '0', 'Critical', NULL, '2026-01-17', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('17', '17', '17', NULL, 'Current', 'Account Holder 017', '100000000017', NULL, 'National Bank', 'ABCD0000017', 'Active', '0', 'Low', NULL, '2026-01-18', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('18', '18', '18', NULL, 'Wallet', 'Account Holder 018', NULL, 'receiver018@upi', NULL, NULL, 'Frozen', '1', 'Medium', '2026-05-19 10:00:00', '2026-01-19', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('19', '19', '19', NULL, 'Card', 'Account Holder 019', '100000000019', NULL, 'Digital Bank', 'ABCD0000019', 'Closed', '0', 'High', NULL, '2026-01-20', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('20', '20', '20', '20', 'Crypto', 'Account Holder 020', NULL, 'crypto020@wallet', NULL, NULL, 'Under Review', '0', 'Critical', NULL, '2026-01-21', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('21', '21', '21', NULL, 'Savings', 'Account Holder 021', '100000000021', NULL, 'National Bank', 'ABCD0000021', 'Active', '0', 'Low', NULL, '2026-01-22', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('22', '22', '22', NULL, 'Current', 'Account Holder 022', '100000000022', NULL, 'Private Bank', 'ABCD0000022', 'Frozen', '0', 'Medium', '2026-05-23 10:00:00', '2026-01-23', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('23', '23', '23', NULL, 'Wallet', 'Account Holder 023', NULL, 'receiver023@upi', NULL, NULL, 'Closed', '0', 'High', NULL, '2026-01-24', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('24', '24', '24', NULL, 'Card', 'Account Holder 024', '100000000024', NULL, 'State Bank', 'ABCD0000024', 'Under Review', '1', 'Critical', NULL, '2026-01-25', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('25', '25', '25', '25', 'Crypto', 'Account Holder 025', NULL, 'crypto025@wallet', NULL, NULL, 'Active', '0', 'Low', NULL, '2026-01-26', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('26', '26', '26', NULL, 'Savings', 'Account Holder 026', '100000000026', NULL, 'Private Bank', 'ABCD0000026', 'Frozen', '0', 'Medium', '2026-05-27 10:00:00', '2026-01-27', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('27', '27', '27', NULL, 'Current', 'Account Holder 027', '100000000027', NULL, 'Digital Bank', 'ABCD0000027', 'Closed', '0', 'High', NULL, '2026-01-28', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('28', '28', '28', NULL, 'Wallet', 'Account Holder 028', NULL, 'receiver028@upi', NULL, NULL, 'Under Review', '0', 'Critical', NULL, '2026-01-29', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('29', '29', '29', NULL, 'Card', 'Account Holder 029', '100000000029', NULL, 'National Bank', 'ABCD0000029', 'Active', '0', 'Low', NULL, '2026-01-30', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('30', '30', '30', '30', 'Crypto', 'Account Holder 030', NULL, 'crypto030@wallet', NULL, NULL, 'Frozen', '1', 'Medium', '2026-05-31 10:00:00', '2026-01-31', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('31', '31', '31', NULL, 'Savings', 'Account Holder 031', '100000000031', NULL, 'Digital Bank', 'ABCD0000031', 'Closed', '0', 'High', NULL, '2026-02-01', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('32', '32', '32', NULL, 'Current', 'Account Holder 032', '100000000032', NULL, 'State Bank', 'ABCD0000032', 'Under Review', '0', 'Critical', NULL, '2026-02-02', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('33', '33', '33', NULL, 'Wallet', 'Account Holder 033', NULL, 'receiver033@upi', NULL, NULL, 'Active', '0', 'Low', NULL, '2026-02-03', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('34', '34', '34', NULL, 'Card', 'Account Holder 034', '100000000034', NULL, 'Private Bank', 'ABCD0000034', 'Frozen', '0', 'Medium', '2026-06-04 10:00:00', '2026-02-04', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('35', '35', '35', '35', 'Crypto', 'Account Holder 035', NULL, 'crypto035@wallet', NULL, NULL, 'Closed', '0', 'High', NULL, '2026-02-05', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('36', '36', '36', NULL, 'Savings', 'Account Holder 036', '100000000036', NULL, 'State Bank', 'ABCD0000036', 'Under Review', '1', 'Critical', NULL, '2026-02-06', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('37', '37', '37', NULL, 'Current', 'Account Holder 037', '100000000037', NULL, 'National Bank', 'ABCD0000037', 'Active', '0', 'Low', NULL, '2026-02-07', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('38', '38', '38', NULL, 'Wallet', 'Account Holder 038', NULL, 'receiver038@upi', NULL, NULL, 'Frozen', '0', 'Medium', '2026-06-08 10:00:00', '2026-02-08', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('39', '39', '39', NULL, 'Card', 'Account Holder 039', '100000000039', NULL, 'Digital Bank', 'ABCD0000039', 'Closed', '0', 'High', NULL, '2026-02-09', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('40', '40', '40', '40', 'Crypto', 'Account Holder 040', NULL, 'crypto040@wallet', NULL, NULL, 'Under Review', '0', 'Critical', NULL, '2026-02-10', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('41', '41', '41', NULL, 'Savings', 'Account Holder 041', '100000000041', NULL, 'National Bank', 'ABCD0000041', 'Active', '0', 'Low', NULL, '2026-02-11', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('42', '42', '42', NULL, 'Current', 'Account Holder 042', '100000000042', NULL, 'Private Bank', 'ABCD0000042', 'Frozen', '1', 'Medium', '2026-06-12 10:00:00', '2026-02-12', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('43', '43', '43', NULL, 'Wallet', 'Account Holder 043', NULL, 'receiver043@upi', NULL, NULL, 'Closed', '0', 'High', NULL, '2026-02-13', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('44', '44', '44', NULL, 'Card', 'Account Holder 044', '100000000044', NULL, 'State Bank', 'ABCD0000044', 'Under Review', '0', 'Critical', NULL, '2026-02-14', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('45', '45', '45', '45', 'Crypto', 'Account Holder 045', NULL, 'crypto045@wallet', NULL, NULL, 'Active', '0', 'Low', NULL, '2026-02-15', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('46', '46', '46', NULL, 'Savings', 'Account Holder 046', '100000000046', NULL, 'Private Bank', 'ABCD0000046', 'Frozen', '0', 'Medium', '2026-06-16 10:00:00', '2026-02-16', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('47', '47', '47', NULL, 'Current', 'Account Holder 047', '100000000047', NULL, 'Digital Bank', 'ABCD0000047', 'Closed', '0', 'High', NULL, '2026-02-17', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('48', '48', '48', NULL, 'Wallet', 'Account Holder 048', NULL, 'receiver048@upi', NULL, NULL, 'Under Review', '1', 'Critical', NULL, '2026-02-18', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('49', '49', '49', NULL, 'Card', 'Account Holder 049', '100000000049', NULL, 'National Bank', 'ABCD0000049', 'Active', '0', 'Low', NULL, '2026-02-19', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('50', '50', '50', '50', 'Crypto', 'Account Holder 050', NULL, 'crypto050@wallet', NULL, NULL, 'Frozen', '0', 'Medium', '2026-06-20 10:00:00', '2026-02-20', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('51', '51', '51', NULL, 'Savings', 'Account Holder 051', '100000000051', NULL, 'Digital Bank', 'ABCD0000051', 'Closed', '0', 'High', NULL, '2026-02-21', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('52', '52', '52', NULL, 'Current', 'Account Holder 052', '100000000052', NULL, 'State Bank', 'ABCD0000052', 'Under Review', '0', 'Critical', NULL, '2026-02-22', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('53', '53', '53', NULL, 'Wallet', 'Account Holder 053', NULL, 'receiver053@upi', NULL, NULL, 'Active', '0', 'Low', NULL, '2026-02-23', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('54', '54', '54', NULL, 'Card', 'Account Holder 054', '100000000054', NULL, 'Private Bank', 'ABCD0000054', 'Frozen', '1', 'Medium', '2026-06-24 10:00:00', '2026-02-24', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('55', '55', '55', '55', 'Crypto', 'Account Holder 055', NULL, 'crypto055@wallet', NULL, NULL, 'Closed', '0', 'High', NULL, '2026-02-25', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('56', '56', '56', NULL, 'Savings', 'Account Holder 056', '100000000056', NULL, 'State Bank', 'ABCD0000056', 'Under Review', '0', 'Critical', NULL, '2026-02-26', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('57', '57', '57', NULL, 'Current', 'Account Holder 057', '100000000057', NULL, 'National Bank', 'ABCD0000057', 'Active', '0', 'Low', NULL, '2026-02-27', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('58', '58', '58', NULL, 'Wallet', 'Account Holder 058', NULL, 'receiver058@upi', NULL, NULL, 'Frozen', '0', 'Medium', '2026-06-28 10:00:00', '2026-02-28', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('59', '59', '59', NULL, 'Card', 'Account Holder 059', '100000000059', NULL, 'Digital Bank', 'ABCD0000059', 'Closed', '0', 'High', NULL, '2026-03-01', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('60', '60', '60', '60', 'Crypto', 'Account Holder 060', NULL, 'crypto060@wallet', NULL, NULL, 'Under Review', '1', 'Critical', NULL, '2026-03-02', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('61', '61', '61', NULL, 'Savings', 'Account Holder 061', '100000000061', NULL, 'National Bank', 'ABCD0000061', 'Active', '0', 'Low', NULL, '2026-03-03', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('62', '62', '62', NULL, 'Current', 'Account Holder 062', '100000000062', NULL, 'Private Bank', 'ABCD0000062', 'Frozen', '0', 'Medium', '2026-07-02 10:00:00', '2026-03-04', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('63', '63', '63', NULL, 'Wallet', 'Account Holder 063', NULL, 'receiver063@upi', NULL, NULL, 'Closed', '0', 'High', NULL, '2026-03-05', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('64', '64', '64', NULL, 'Card', 'Account Holder 064', '100000000064', NULL, 'State Bank', 'ABCD0000064', 'Under Review', '0', 'Critical', NULL, '2026-03-06', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('65', '65', '65', '65', 'Crypto', 'Account Holder 065', NULL, 'crypto065@wallet', NULL, NULL, 'Active', '0', 'Low', NULL, '2026-03-07', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('66', '66', '1', NULL, 'Savings', 'Account Holder 066', '100000000066', NULL, 'Private Bank', 'ABCD0000066', 'Frozen', '1', 'Medium', '2026-07-06 10:00:00', '2026-03-08', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('67', '67', '2', NULL, 'Current', 'Account Holder 067', '100000000067', NULL, 'Digital Bank', 'ABCD0000067', 'Closed', '0', 'High', NULL, '2026-03-09', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('68', '68', '3', NULL, 'Wallet', 'Account Holder 068', NULL, 'receiver068@upi', NULL, NULL, 'Under Review', '0', 'Critical', NULL, '2026-03-10', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('69', '69', '4', NULL, 'Card', 'Account Holder 069', '100000000069', NULL, 'National Bank', 'ABCD0000069', 'Active', '0', 'Low', NULL, '2026-03-11', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('70', '70', '5', '70', 'Crypto', 'Account Holder 070', NULL, 'crypto070@wallet', NULL, NULL, 'Frozen', '0', 'Medium', '2026-07-10 10:00:00', '2026-03-12', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('71', '71', '6', NULL, 'Savings', 'Account Holder 071', '100000000071', NULL, 'Digital Bank', 'ABCD0000071', 'Closed', '0', 'High', NULL, '2026-03-13', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('72', '72', '7', NULL, 'Current', 'Account Holder 072', '100000000072', NULL, 'State Bank', 'ABCD0000072', 'Under Review', '1', 'Critical', NULL, '2026-03-14', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('73', '73', '8', NULL, 'Wallet', 'Account Holder 073', NULL, 'receiver073@upi', NULL, NULL, 'Active', '0', 'Low', NULL, '2026-03-15', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('74', '74', '9', NULL, 'Card', 'Account Holder 074', '100000000074', NULL, 'Private Bank', 'ABCD0000074', 'Frozen', '0', 'Medium', '2026-07-14 10:00:00', '2026-03-16', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('75', '75', '10', '5', 'Crypto', 'Account Holder 075', NULL, 'crypto075@wallet', NULL, NULL, 'Closed', '0', 'High', NULL, '2026-03-17', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('76', '1', '11', NULL, 'Savings', 'Account Holder 076', '100000000076', NULL, 'State Bank', 'ABCD0000076', 'Under Review', '0', 'Critical', NULL, '2026-03-18', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('77', '2', '12', NULL, 'Current', 'Account Holder 077', '100000000077', NULL, 'National Bank', 'ABCD0000077', 'Active', '0', 'Low', NULL, '2026-03-19', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('78', '3', '13', NULL, 'Wallet', 'Account Holder 078', NULL, 'receiver078@upi', NULL, NULL, 'Frozen', '1', 'Medium', '2026-07-18 10:00:00', '2026-03-20', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('79', '4', '14', NULL, 'Card', 'Account Holder 079', '100000000079', NULL, 'Digital Bank', 'ABCD0000079', 'Closed', '0', 'High', NULL, '2026-03-21', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('80', '5', '15', '10', 'Crypto', 'Account Holder 080', NULL, 'crypto080@wallet', NULL, NULL, 'Under Review', '0', 'Critical', NULL, '2026-03-22', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('81', '6', '16', NULL, 'Savings', 'Account Holder 081', '100000000081', NULL, 'National Bank', 'ABCD0000081', 'Active', '0', 'Low', NULL, '2026-03-23', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('82', '7', '17', NULL, 'Current', 'Account Holder 082', '100000000082', NULL, 'Private Bank', 'ABCD0000082', 'Frozen', '0', 'Medium', '2026-07-22 10:00:00', '2026-03-24', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('83', '8', '18', NULL, 'Wallet', 'Account Holder 083', NULL, 'receiver083@upi', NULL, NULL, 'Closed', '0', 'High', NULL, '2026-03-25', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('84', '9', '19', NULL, 'Card', 'Account Holder 084', '100000000084', NULL, 'State Bank', 'ABCD0000084', 'Under Review', '1', 'Critical', NULL, '2026-03-26', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('85', '10', '20', '15', 'Crypto', 'Account Holder 085', NULL, 'crypto085@wallet', NULL, NULL, 'Active', '0', 'Low', NULL, '2026-03-27', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('86', '11', '21', NULL, 'Savings', 'Account Holder 086', '100000000086', NULL, 'Private Bank', 'ABCD0000086', 'Frozen', '0', 'Medium', '2026-07-26 10:00:00', '2026-03-28', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('87', '12', '22', NULL, 'Current', 'Account Holder 087', '100000000087', NULL, 'Digital Bank', 'ABCD0000087', 'Closed', '0', 'High', NULL, '2026-03-29', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('88', '13', '23', NULL, 'Wallet', 'Account Holder 088', NULL, 'receiver088@upi', NULL, NULL, 'Under Review', '0', 'Critical', NULL, '2026-03-30', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('89', '14', '24', NULL, 'Card', 'Account Holder 089', '100000000089', NULL, 'National Bank', 'ABCD0000089', 'Active', '0', 'Low', NULL, '2026-03-31', 'Fictional suspect account.', '2026-01-01 09:00:00'),
('90', '15', '25', '20', 'Crypto', 'Account Holder 090', NULL, 'crypto090@wallet', NULL, NULL, 'Frozen', '1', 'Medium', '2026-07-30 10:00:00', '2026-04-01', 'Fictional suspect account.', '2026-01-01 09:00:00');

select * from Suspect_Account


-- 14. Case_Scam_Method (junction)
create table Case_Scam_Method
(
 Case_ID            int           not null references Fraud_Case(Case_ID),
 Method_ID          int           not null references Scam_Method(Method_ID),
 Identified_By      int           null references Officer(Officer_ID),
 Is_Primary_Method  bit           not null default 0,
 Confidence_Pct     decimal(5,2)  not null default 100 check (Confidence_Pct between 0 and 100),
 Notes              varchar(300)  null,
 Identified_At      datetime      not null default getdate(),
 primary key (Case_ID, Method_ID)
)

INSERT INTO Case_Scam_Method (Case_ID, Method_ID, Identified_By, Is_Primary_Method, Confidence_Pct, Notes, Identified_At) VALUES
('1', '1', '1', '0', '71', 'Method identified during investigation.', '2026-03-02 00:00:00'),
('2', '2', '2', '0', '72', 'Method identified during investigation.', '2026-03-03 00:00:00'),
('3', '3', '3', '0', '73', 'Method identified during investigation.', '2026-03-04 00:00:00'),
('4', '4', '4', '0', '74', 'Method identified during investigation.', '2026-03-05 00:00:00'),
('5', '5', '5', '1', '75', 'Method identified during investigation.', '2026-03-06 00:00:00'),
('6', '6', '6', '0', '76', 'Method identified during investigation.', '2026-03-07 00:00:00'),
('7', '7', '7', '0', '77', 'Method identified during investigation.', '2026-03-08 00:00:00'),
('8', '8', '8', '0', '78', 'Method identified during investigation.', '2026-03-09 00:00:00'),
('9', '9', '9', '0', '79', 'Method identified during investigation.', '2026-03-10 00:00:00'),
('10', '10', '10', '1', '80', 'Method identified during investigation.', '2026-03-11 00:00:00'),
('11', '11', '11', '0', '81', 'Method identified during investigation.', '2026-03-12 00:00:00'),
('12', '12', '12', '0', '82', 'Method identified during investigation.', '2026-03-13 00:00:00'),
('13', '13', '13', '0', '83', 'Method identified during investigation.', '2026-03-14 00:00:00'),
('14', '14', '14', '0', '84', 'Method identified during investigation.', '2026-03-15 00:00:00'),
('15', '15', '15', '1', '85', 'Method identified during investigation.', '2026-03-16 00:00:00'),
('16', '16', '16', '0', '86', 'Method identified during investigation.', '2026-03-17 00:00:00'),
('17', '17', '17', '0', '87', 'Method identified during investigation.', '2026-03-18 00:00:00'),
('18', '18', '18', '0', '88', 'Method identified during investigation.', '2026-03-19 00:00:00'),
('19', '19', '19', '0', '89', 'Method identified during investigation.', '2026-03-20 00:00:00'),
('20', '20', '20', '1', '90', 'Method identified during investigation.', '2026-03-21 00:00:00'),
('21', '21', '21', '0', '91', 'Method identified during investigation.', '2026-03-22 00:00:00'),
('22', '22', '22', '0', '92', 'Method identified during investigation.', '2026-03-23 00:00:00'),
('23', '23', '23', '0', '93', 'Method identified during investigation.', '2026-03-24 00:00:00'),
('24', '24', '24', '0', '94', 'Method identified during investigation.', '2026-03-25 00:00:00'),
('25', '25', '25', '1', '95', 'Method identified during investigation.', '2026-03-26 00:00:00'),
('26', '26', '26', '0', '96', 'Method identified during investigation.', '2026-03-27 00:00:00'),
('27', '27', '27', '0', '97', 'Method identified during investigation.', '2026-03-28 00:00:00'),
('28', '28', '28', '0', '98', 'Method identified during investigation.', '2026-03-29 00:00:00'),
('29', '29', '29', '0', '99', 'Method identified during investigation.', '2026-03-30 00:00:00'),
('30', '30', '30', '1', '100', 'Method identified during investigation.', '2026-03-31 00:00:00'),
('31', '31', '31', '0', '70', 'Method identified during investigation.', '2026-04-01 00:00:00'),
('32', '32', '32', '0', '71', 'Method identified during investigation.', '2026-04-02 00:00:00'),
('33', '33', '33', '0', '72', 'Method identified during investigation.', '2026-04-03 00:00:00'),
('34', '34', '34', '0', '73', 'Method identified during investigation.', '2026-04-04 00:00:00'),
('35', '35', '35', '1', '74', 'Method identified during investigation.', '2026-04-05 00:00:00'),
('36', '36', '36', '0', '75', 'Method identified during investigation.', '2026-04-06 00:00:00'),
('37', '37', '37', '0', '76', 'Method identified during investigation.', '2026-04-07 00:00:00'),
('38', '38', '38', '0', '77', 'Method identified during investigation.', '2026-04-08 00:00:00'),
('39', '39', '39', '0', '78', 'Method identified during investigation.', '2026-04-09 00:00:00'),
('40', '40', '40', '1', '79', 'Method identified during investigation.', '2026-04-10 00:00:00'),
('41', '41', '41', '0', '80', 'Method identified during investigation.', '2026-04-11 00:00:00'),
('42', '42', '42', '0', '81', 'Method identified during investigation.', '2026-04-12 00:00:00'),
('43', '43', '43', '0', '82', 'Method identified during investigation.', '2026-04-13 00:00:00'),
('44', '44', '44', '0', '83', 'Method identified during investigation.', '2026-04-14 00:00:00'),
('45', '45', '45', '1', '84', 'Method identified during investigation.', '2026-04-15 00:00:00'),
('46', '46', '46', '0', '85', 'Method identified during investigation.', '2026-04-16 00:00:00'),
('47', '47', '47', '0', '86', 'Method identified during investigation.', '2026-04-17 00:00:00'),
('48', '48', '48', '0', '87', 'Method identified during investigation.', '2026-04-18 00:00:00'),
('49', '49', '49', '0', '88', 'Method identified during investigation.', '2026-04-19 00:00:00'),
('50', '50', '50', '1', '89', 'Method identified during investigation.', '2026-04-20 00:00:00'),
('51', '51', '51', '0', '90', 'Method identified during investigation.', '2026-04-21 00:00:00'),
('52', '52', '52', '0', '91', 'Method identified during investigation.', '2026-04-22 00:00:00'),
('53', '53', '53', '0', '92', 'Method identified during investigation.', '2026-04-23 00:00:00'),
('54', '54', '54', '0', '93', 'Method identified during investigation.', '2026-04-24 00:00:00'),
('55', '55', '55', '1', '94', 'Method identified during investigation.', '2026-04-25 00:00:00'),
('56', '56', '56', '0', '95', 'Method identified during investigation.', '2026-04-26 00:00:00'),
('57', '57', '57', '0', '96', 'Method identified during investigation.', '2026-04-27 00:00:00'),
('58', '58', '58', '0', '97', 'Method identified during investigation.', '2026-04-28 00:00:00'),
('59', '59', '59', '0', '98', 'Method identified during investigation.', '2026-04-29 00:00:00'),
('60', '60', '60', '1', '99', 'Method identified during investigation.', '2026-04-30 00:00:00'),
('61', '61', '61', '0', '100', 'Method identified during investigation.', '2026-05-01 00:00:00'),
('62', '62', '62', '0', '70', 'Method identified during investigation.', '2026-05-02 00:00:00'),
('63', '63', '63', '0', '71', 'Method identified during investigation.', '2026-05-03 00:00:00'),
('64', '64', '64', '0', '72', 'Method identified during investigation.', '2026-05-04 00:00:00'),
('65', '65', '65', '1', '73', 'Method identified during investigation.', '2026-05-05 00:00:00'),
('66', '66', '66', '0', '74', 'Method identified during investigation.', '2026-05-06 00:00:00'),
('67', '67', '67', '0', '75', 'Method identified during investigation.', '2026-05-07 00:00:00'),
('68', '68', '68', '0', '76', 'Method identified during investigation.', '2026-05-08 00:00:00'),
('69', '69', '69', '0', '77', 'Method identified during investigation.', '2026-05-09 00:00:00'),
('70', '70', '70', '1', '78', 'Method identified during investigation.', '2026-05-10 00:00:00'),
('71', '71', '1', '0', '79', 'Method identified during investigation.', '2026-05-11 00:00:00'),
('72', '72', '2', '0', '80', 'Method identified during investigation.', '2026-05-12 00:00:00'),
('73', '73', '3', '0', '81', 'Method identified during investigation.', '2026-05-13 00:00:00'),
('74', '74', '4', '0', '82', 'Method identified during investigation.', '2026-05-14 00:00:00'),
('75', '75', '5', '1', '83', 'Method identified during investigation.', '2026-05-15 00:00:00'),
('76', '1', '6', '0', '84', 'Method identified during investigation.', '2026-05-16 00:00:00'),
('77', '2', '7', '0', '85', 'Method identified during investigation.', '2026-05-17 00:00:00'),
('78', '3', '8', '0', '86', 'Method identified during investigation.', '2026-05-18 00:00:00'),
('79', '4', '9', '0', '87', 'Method identified during investigation.', '2026-05-19 00:00:00'),
('80', '5', '10', '1', '88', 'Method identified during investigation.', '2026-05-20 00:00:00'),
('81', '6', '11', '0', '89', 'Method identified during investigation.', '2026-05-21 00:00:00'),
('82', '7', '12', '0', '90', 'Method identified during investigation.', '2026-05-22 00:00:00'),
('83', '8', '13', '0', '91', 'Method identified during investigation.', '2026-05-23 00:00:00'),
('84', '9', '14', '0', '92', 'Method identified during investigation.', '2026-05-24 00:00:00'),
('85', '10', '15', '1', '93', 'Method identified during investigation.', '2026-05-25 00:00:00'),
('86', '11', '16', '0', '94', 'Method identified during investigation.', '2026-05-26 00:00:00'),
('87', '12', '17', '0', '95', 'Method identified during investigation.', '2026-05-27 00:00:00'),
('88', '13', '18', '0', '96', 'Method identified during investigation.', '2026-05-28 00:00:00'),
('89', '14', '19', '0', '97', 'Method identified during investigation.', '2026-05-29 00:00:00'),
('90', '15', '20', '1', '98', 'Method identified during investigation.', '2026-05-30 00:00:00'),
('91', '16', '21', '0', '99', 'Method identified during investigation.', '2026-05-31 00:00:00'),
('92', '17', '22', '0', '100', 'Method identified during investigation.', '2026-06-01 00:00:00'),
('93', '18', '23', '0', '70', 'Method identified during investigation.', '2026-06-02 00:00:00'),
('94', '19', '24', '0', '71', 'Method identified during investigation.', '2026-06-03 00:00:00'),
('95', '20', '25', '1', '72', 'Method identified during investigation.', '2026-06-04 00:00:00'),
('96', '21', '26', '0', '73', 'Method identified during investigation.', '2026-06-05 00:00:00'),
('97', '22', '27', '0', '74', 'Method identified during investigation.', '2026-06-06 00:00:00'),
('98', '23', '28', '0', '75', 'Method identified during investigation.', '2026-06-07 00:00:00'),
('99', '24', '29', '0', '76', 'Method identified during investigation.', '2026-06-08 00:00:00'),
('100', '25', '30', '1', '77', 'Method identified during investigation.', '2026-06-09 00:00:00');

select * from Case_Scam_Method


-- 15. Case_Scam_Indicator (junction)
create table Case_Scam_Indicator
(
 Case_ID         int           not null references Fraud_Case(Case_ID),
 Indicator_ID    int           not null references Scam_Indicator(Indicator_ID),
 Added_By        int           null references Officer(Officer_ID),
 Found_In        varchar(15)   not null default 'Statement' check (Found_In in ('Statement','Evidence','Bank Record','Telecom Record','Other')),
 Confidence_Pct  decimal(5,2)  not null default 100 check (Confidence_Pct between 0 and 100),
 Is_Verified     bit           not null default 0,
 Notes           varchar(300)  null,
 Added_At        datetime      not null default getdate(),
 primary key (Case_ID, Indicator_ID)
)


INSERT INTO Case_Scam_Indicator (Case_ID, Indicator_ID, Added_By, Found_In, Confidence_Pct, Is_Verified, Notes, Added_At) VALUES
('1', '1', '1', 'Statement', '61', '0', 'Indicator linked to case evidence.', '2026-03-06 00:00:00'),
('2', '2', '2', 'Evidence', '62', '0', 'Indicator linked to case evidence.', '2026-03-07 00:00:00'),
('3', '3', '3', 'Bank Record', '63', '1', 'Indicator linked to case evidence.', '2026-03-08 00:00:00'),
('4', '4', '4', 'Telecom Record', '64', '0', 'Indicator linked to case evidence.', '2026-03-09 00:00:00'),
('5', '5', '5', 'Other', '65', '0', 'Indicator linked to case evidence.', '2026-03-10 00:00:00'),
('6', '6', '6', 'Statement', '66', '1', 'Indicator linked to case evidence.', '2026-03-11 00:00:00'),
('7', '7', '7', 'Evidence', '67', '0', 'Indicator linked to case evidence.', '2026-03-12 00:00:00'),
('8', '8', '8', 'Bank Record', '68', '0', 'Indicator linked to case evidence.', '2026-03-13 00:00:00'),
('9', '9', '9', 'Telecom Record', '69', '1', 'Indicator linked to case evidence.', '2026-03-14 00:00:00'),
('10', '10', '10', 'Other', '70', '0', 'Indicator linked to case evidence.', '2026-03-15 00:00:00'),
('11', '11', '11', 'Statement', '71', '0', 'Indicator linked to case evidence.', '2026-03-16 00:00:00'),
('12', '12', '12', 'Evidence', '72', '1', 'Indicator linked to case evidence.', '2026-03-17 00:00:00'),
('13', '13', '13', 'Bank Record', '73', '0', 'Indicator linked to case evidence.', '2026-03-18 00:00:00'),
('14', '14', '14', 'Telecom Record', '74', '0', 'Indicator linked to case evidence.', '2026-03-19 00:00:00'),
('15', '15', '15', 'Other', '75', '1', 'Indicator linked to case evidence.', '2026-03-20 00:00:00'),
('16', '16', '16', 'Statement', '76', '0', 'Indicator linked to case evidence.', '2026-03-21 00:00:00'),
('17', '17', '17', 'Evidence', '77', '0', 'Indicator linked to case evidence.', '2026-03-22 00:00:00'),
('18', '18', '18', 'Bank Record', '78', '1', 'Indicator linked to case evidence.', '2026-03-23 00:00:00'),
('19', '19', '19', 'Telecom Record', '79', '0', 'Indicator linked to case evidence.', '2026-03-24 00:00:00'),
('20', '20', '20', 'Other', '80', '0', 'Indicator linked to case evidence.', '2026-03-25 00:00:00'),
('21', '21', '21', 'Statement', '81', '1', 'Indicator linked to case evidence.', '2026-03-26 00:00:00'),
('22', '22', '22', 'Evidence', '82', '0', 'Indicator linked to case evidence.', '2026-03-27 00:00:00'),
('23', '23', '23', 'Bank Record', '83', '0', 'Indicator linked to case evidence.', '2026-03-28 00:00:00'),
('24', '24', '24', 'Telecom Record', '84', '1','Indicator linked to case evidence.','2026-03-29 00:00:00'),
('25', '25', '25', 'Other', '85', '0', 'Indicator linked to case evidence.', '2026-03-30 00:00:00'),
('26', '26', '26', 'Statement', '86', '0', 'Indicator linked to case evidence.', '2026-03-31 00:00:00'),
('27', '27', '27', 'Evidence', '87', '1', 'Indicator linked to case evidence.', '2026-04-01 00:00:00'),
('28', '28', '28', 'Bank Record', '88', '0', 'Indicator linked to case evidence.', '2026-04-02 00:00:00'),
('29', '29', '29', 'Telecom Record', '89', '0', 'Indicator linked to case evidence.', '2026-04-03 00:00:00'),
('30', '30', '30', 'Other', '90', '1', 'Indicator linked to case evidence.', '2026-04-04 00:00:00'),
('31', '31', '31', 'Statement', '91', '0', 'Indicator linked to case evidence.', '2026-04-05 00:00:00'),
('32', '32', '32', 'Evidence', '92', '0', 'Indicator linked to case evidence.', '2026-04-06 00:00:00'),
('33', '33', '33', 'Bank Record', '93', '1', 'Indicator linked to case evidence.', '2026-04-07 00:00:00'),
('34', '34', '34', 'Telecom Record', '94', '0', 'Indicator linked to case evidence.', '2026-04-08 00:00:00'),
('35', '35', '35', 'Other', '95', '0', 'Indicator linked to case evidence.', '2026-04-09 00:00:00'),
('36', '36', '36', 'Statement', '96', '1', 'Indicator linked to case evidence.', '2026-04-10 00:00:00'),
('37', '37', '37', 'Evidence', '97', '0', 'Indicator linked to case evidence.', '2026-04-11 00:00:00'),
('38', '38', '38', 'Bank Record', '98', '0', 'Indicator linked to case evidence.', '2026-04-12 00:00:00'),
('39', '39', '39', 'Telecom Record', '99', '1', 'Indicator linked to case evidence.', '2026-04-13 00:00:00'),
('40', '40', '40', 'Other', '100', '0', 'Indicator linked to case evidence.', '2026-04-14 00:00:00'),
('41', '41', '41', 'Statement', '60', '0', 'Indicator linked to case evidence.', '2026-04-15 00:00:00'),
('42', '42', '42', 'Evidence', '61', '1', 'Indicator linked to case evidence.', '2026-04-16 00:00:00'),
('43', '43', '43', 'Bank Record', '62', '0', 'Indicator linked to case evidence.', '2026-04-17 00:00:00'),
('44', '44', '44', 'Telecom Record', '63', '0', 'Indicator linked to case evidence.', '2026-04-18 00:00:00'),
('45', '45', '45', 'Other', '64', '1', 'Indicator linked to case evidence.', '2026-04-19 00:00:00'),
('46', '46', '46', 'Statement', '65', '0', 'Indicator linked to case evidence.', '2026-04-20 00:00:00'),
('47', '47', '47', 'Evidence', '66', '0', 'Indicator linked to case evidence.', '2026-04-21 00:00:00'),
('48', '48', '48', 'Bank Record', '67', '1', 'Indicator linked to case evidence.', '2026-04-22 00:00:00'),
('49', '49', '49', 'Telecom Record', '68', '0', 'Indicator linked to case evidence.', '2026-04-23 00:00:00'),
('50', '50', '50', 'Other', '69', '0', 'Indicator linked to case evidence.', '2026-04-24 00:00:00'),
('51', '51', '51', 'Statement', '70', '1', 'Indicator linked to case evidence.', '2026-04-25 00:00:00'),
('52', '52', '52', 'Evidence', '71', '0', 'Indicator linked to case evidence.', '2026-04-26 00:00:00'),
('53', '53', '53', 'Bank Record', '72', '0', 'Indicator linked to case evidence.', '2026-04-27 00:00:00'),
('54', '54', '54', 'Telecom Record', '73', '1', 'Indicator linked to case evidence.', '2026-04-28 00:00:00'),
('55', '55', '55', 'Other', '74', '0', 'Indicator linked to case evidence.', '2026-04-29 00:00:00'),
('56', '56', '56', 'Statement', '75', '0', 'Indicator linked to case evidence.', '2026-04-30 00:00:00'),
('57', '57', '57', 'Evidence', '76', '1', 'Indicator linked to case evidence.', '2026-05-01 00:00:00'),
('58', '58', '58', 'Bank Record', '77', '0', 'Indicator linked to case evidence.', '2026-05-02 00:00:00'),
('59', '59', '59', 'Telecom Record', '78', '0', 'Indicator linked to case evidence.', '2026-05-03 00:00:00'),
('60', '60', '60', 'Other', '79', '1', 'Indicator linked to case evidence.', '2026-05-04 00:00:00'),
('61', '61', '61', 'Statement', '80', '0', 'Indicator linked to case evidence.', '2026-05-05 00:00:00'),
('62', '62', '62', 'Evidence', '81', '0', 'Indicator linked to case evidence.', '2026-05-06 00:00:00'),
('63', '63', '63', 'Bank Record', '82', '1', 'Indicator linked to case evidence.', '2026-05-07 00:00:00'),
('64', '64', '64', 'Telecom Record', '83', '0', 'Indicator linked to case evidence.', '2026-05-08 00:00:00'),
('65', '65', '65', 'Other', '84', '0', 'Indicator linked to case evidence.', '2026-05-09 00:00:00'),
('66', '66', '66', 'Statement', '85', '1', 'Indicator linked to case evidence.', '2026-05-10 00:00:00'),
('67', '67', '67', 'Evidence', '86', '0', 'Indicator linked to case evidence.', '2026-05-11 00:00:00'),
('68', '68', '68', 'Bank Record', '87', '0', 'Indicator linked to case evidence.', '2026-05-12 00:00:00'),
('69', '69', '69', 'Telecom Record', '88', '1', 'Indicator linked to case evidence.', '2026-05-13 00:00:00'),
('70', '70', '70', 'Other', '89', '0', 'Indicator linked to case evidence.', '2026-05-14 00:00:00'),
('71', '71', '1', 'Statement', '90', '0', 'Indicator linked to case evidence.', '2026-05-15 00:00:00'),
('72', '72', '2', 'Evidence', '91', '1', 'Indicator linked to case evidence.', '2026-05-16 00:00:00'),
('73', '73', '3', 'Bank Record', '92', '0', 'Indicator linked to case evidence.', '2026-05-17 00:00:00'),
('74', '74', '4', 'Telecom Record', '93', '0', 'Indicator linked to case evidence.', '2026-05-18 00:00:00'),
('75', '75', '5', 'Other', '94', '1', 'Indicator linked to case evidence.', '2026-05-19 00:00:00'),
('76', '76', '6', 'Statement', '95', '0', 'Indicator linked to case evidence.', '2026-05-20 00:00:00'),
('77', '77', '7', 'Evidence', '96', '0', 'Indicator linked to case evidence.', '2026-05-21 00:00:00'),
('78', '78', '8', 'Bank Record', '97', '1', 'Indicator linked to case evidence.', '2026-05-22 00:00:00'),
('79', '79', '9', 'Telecom Record', '98', '0', 'Indicator linked to case evidence.', '2026-05-23 00:00:00'),
('80', '80', '10', 'Other', '99', '0', 'Indicator linked to case evidence.', '2026-05-24 00:00:00'),
('81', '81', '11', 'Statement', '100', '1', 'Indicator linked to case evidence.', '2026-05-25 00:00:00'),
('82', '82', '12', 'Evidence', '60', '0', 'Indicator linked to case evidence.', '2026-05-26 00:00:00'),
('83', '83', '13', 'Bank Record', '61', '0', 'Indicator linked to case evidence.', '2026-05-27 00:00:00'),
('84', '84', '14', 'Telecom Record', '62', '1', 'Indicator linked to case evidence.', '2026-05-28 00:00:00'),
('85', '85', '15', 'Other', '63', '0', 'Indicator linked to case evidence.', '2026-05-29 00:00:00'),
('86', '86', '16', 'Statement', '64', '0', 'Indicator linked to case evidence.', '2026-05-30 00:00:00'),
('87', '87', '17', 'Evidence', '65', '1', 'Indicator linked to case evidence.', '2026-05-31 00:00:00'),
('88', '88', '18', 'Bank Record', '66', '0', 'Indicator linked to case evidence.', '2026-06-01 00:00:00'),
('89', '89', '19', 'Telecom Record', '67', '0', 'Indicator linked to case evidence.', '2026-06-02 00:00:00'),
('90', '90', '20', 'Other', '68', '1', 'Indicator linked to case evidence.', '2026-06-03 00:00:00'),
('91', '91', '21', 'Statement', '69', '0', 'Indicator linked to case evidence.', '2026-06-04 00:00:00'),
('92', '92', '22', 'Evidence', '70', '0', 'Indicator linked to case evidence.', '2026-06-05 00:00:00'),
('93', '93', '23', 'Bank Record', '71', '1', 'Indicator linked to case evidence.', '2026-06-06 00:00:00'),
('94', '94', '24', 'Telecom Record', '72', '0', 'Indicator linked to case evidence.', '2026-06-07 00:00:00'),
('95', '95', '25', 'Other', '73', '0', 'Indicator linked to case evidence.', '2026-06-08 00:00:00'),
('96', '96', '26', 'Statement', '74', '1', 'Indicator linked to case evidence.', '2026-06-09 00:00:00'),
('97', '97', '27', 'Evidence', '75', '0', 'Indicator linked to case evidence.', '2026-06-10 00:00:00'),
('98', '98', '28', 'Bank Record', '76', '0', 'Indicator linked to case evidence.', '2026-06-11 00:00:00'),
('99', '99', '29', 'Telecom Record', '77', '1', 'Indicator linked to case evidence.', '2026-06-12 00:00:00'),
('100', '100', '30', 'Other', '78', '0', 'Indicator linked to case evidence.', '2026-06-13 00:00:00');

select * from Case_Scam_Indicator


-- 16. Case_Suspect_Account (junction)
create table Case_Suspect_Account
(
 Case_ID       int          not null references Fraud_Case(Case_ID),
 Account_ID    int          not null references Suspect_Account(Account_ID),
 Linked_By     int          null references Officer(Officer_ID),
 Role_In_Case  varchar(12)  not null default 'Receiver' check (Role_In_Case in ('Receiver','Intermediate','Final','Cash-Out')),
 Is_Primary    bit          not null default 0,
 Notes         varchar(300) null,
 Linked_On     datetime     not null default getdate(),
 primary key (Case_ID, Account_ID)
)
INSERT INTO Case_Suspect_Account (Case_ID, Account_ID, Linked_By, Role_In_Case, Is_Primary, Notes, Linked_On) VALUES
('1', '1', '1', 'Receiver', '0', 'Account linked during fund-flow analysis.', '2026-03-11 00:00:00'),
('2', '2', '2', 'Intermediate', '0', 'Account linked during fund-flow analysis.', '2026-03-12 00:00:00'),
('3', '3', '3', 'Final', '0', 'Account linked during fund-flow analysis.', '2026-03-13 00:00:00'),
('4', '4', '4', 'Cash-Out', '0', 'Account linked during fund-flow analysis.', '2026-03-14 00:00:00'),
('5', '5', '5', 'Receiver', '0', 'Account linked during fund-flow analysis.', '2026-03-15 00:00:00'),
('6', '6', '6', 'Intermediate', '0', 'Account linked during fund-flow analysis.', '2026-03-16 00:00:00'),
('7', '7', '7', 'Final', '1', 'Account linked during fund-flow analysis.', '2026-03-17 00:00:00'),
('8', '8', '8', 'Cash-Out', '0', 'Account linked during fund-flow analysis.', '2026-03-18 00:00:00'),
('9', '9', '9', 'Receiver', '0', 'Account linked during fund-flow analysis.', '2026-03-19 00:00:00'),
('10', '10', '10', 'Intermediate', '0', 'Account linked during fund-flow analysis.', '2026-03-20 00:00:00'),
('11', '11', '11', 'Final', '0', 'Account linked during fund-flow analysis.', '2026-03-21 00:00:00'),
('12', '12', '12', 'Cash-Out', '0', 'Account linked during fund-flow analysis.', '2026-03-22 00:00:00'),
('13', '13', '13', 'Receiver', '0', 'Account linked during fund-flow analysis.', '2026-03-23 00:00:00'),
('14', '14', '14', 'Intermediate', '1', 'Account linked during fund-flow analysis.', '2026-03-24 00:00:00'),
('15', '15', '15', 'Final', '0', 'Account linked during fund-flow analysis.', '2026-03-25 00:00:00'),
('16', '16', '16', 'Cash-Out', '0', 'Account linked during fund-flow analysis.', '2026-03-26 00:00:00'),
('17', '17', '17', 'Receiver', '0', 'Account linked during fund-flow analysis.', '2026-03-27 00:00:00'),
('18', '18', '18', 'Intermediate', '0', 'Account linked during fund-flow analysis.', '2026-03-28 00:00:00'),
('19', '19', '19', 'Final', '0', 'Account linked during fund-flow analysis.', '2026-03-29 00:00:00'),
('20', '20', '20', 'Cash-Out', '0', 'Account linked during fund-flow analysis.', '2026-03-30 00:00:00'),
('21', '21', '21', 'Receiver', '1', 'Account linked during fund-flow analysis.', '2026-03-31 00:00:00'),
('22', '22', '22', 'Intermediate', '0', 'Account linked during fund-flow analysis.', '2026-04-01 00:00:00'),
('23', '23', '23', 'Final', '0', 'Account linked during fund-flow analysis.', '2026-04-02 00:00:00'),
('24', '24', '24', 'Cash-Out', '0', 'Account linked during fund-flow analysis.', '2026-04-03 00:00:00'),
('25', '25', '25', 'Receiver', '0', 'Account linked during fund-flow analysis.', '2026-04-04 00:00:00'),
('26', '26', '26', 'Intermediate', '0', 'Account linked during fund-flow analysis.', '2026-04-05 00:00:00'),
('27', '27', '27', 'Final', '0', 'Account linked during fund-flow analysis.', '2026-04-06 00:00:00'),
('28', '28', '28', 'Cash-Out', '1', 'Account linked during fund-flow analysis.', '2026-04-07 00:00:00'),
('29', '29', '29', 'Receiver', '0', 'Account linked during fund-flow analysis.', '2026-04-08 00:00:00'),
('30', '30', '30', 'Intermediate', '0', 'Account linked during fund-flow analysis.', '2026-04-09 00:00:00'),
('31', '31', '31', 'Final', '0', 'Account linked during fund-flow analysis.', '2026-04-10 00:00:00'),
('32', '32', '32', 'Cash-Out', '0', 'Account linked during fund-flow analysis.', '2026-04-11 00:00:00'),
('33', '33', '33', 'Receiver', '0', 'Account linked during fund-flow analysis.', '2026-04-12 00:00:00'),
('34', '34', '34', 'Intermediate', '0', 'Account linked during fund-flow analysis.', '2026-04-13 00:00:00'),
('35', '35', '35', 'Final', '1', 'Account linked during fund-flow analysis.', '2026-04-14 00:00:00'),
('36', '36', '36', 'Cash-Out', '0', 'Account linked during fund-flow analysis.', '2026-04-15 00:00:00'),
('37', '37', '37', 'Receiver', '0', 'Account linked during fund-flow analysis.', '2026-04-16 00:00:00'),
('38', '38', '38', 'Intermediate', '0', 'Account linked during fund-flow analysis.', '2026-04-17 00:00:00'),
('39', '39', '39', 'Final', '0', 'Account linked during fund-flow analysis.', '2026-04-18 00:00:00'),
('40', '40', '40', 'Cash-Out', '0', 'Account linked during fund-flow analysis.', '2026-04-19 00:00:00'),
('41', '41', '41', 'Receiver', '0', 'Account linked during fund-flow analysis.', '2026-04-20 00:00:00'),
('42', '42', '42', 'Intermediate', '1', 'Account linked during fund-flow analysis.', '2026-04-21 00:00:00'),
('43', '43', '43', 'Final', '0', 'Account linked during fund-flow analysis.', '2026-04-22 00:00:00'),
('44', '44', '44', 'Cash-Out', '0', 'Account linked during fund-flow analysis.', '2026-04-23 00:00:00'),
('45', '45', '45', 'Receiver', '0', 'Account linked during fund-flow analysis.', '2026-04-24 00:00:00'),
('46', '46', '46', 'Intermediate', '0', 'Account linked during fund-flow analysis.', '2026-04-25 00:00:00'),
('47', '47', '47', 'Final', '0', 'Account linked during fund-flow analysis.', '2026-04-26 00:00:00'),
('48', '48', '48', 'Cash-Out', '0', 'Account linked during fund-flow analysis.', '2026-04-27 00:00:00'),
('49', '49', '49', 'Receiver', '1', 'Account linked during fund-flow analysis.', '2026-04-28 00:00:00'),
('50', '50', '50', 'Intermediate', '0', 'Account linked during fund-flow analysis.', '2026-04-29 00:00:00'),
('51', '51', '51', 'Final', '0', 'Account linked during fund-flow analysis.', '2026-04-30 00:00:00'),
('52', '52', '52', 'Cash-Out', '0', 'Account linked during fund-flow analysis.', '2026-05-01 00:00:00'),
('53', '53', '53', 'Receiver', '0', 'Account linked during fund-flow analysis.', '2026-05-02 00:00:00'),
('54', '54', '54', 'Intermediate', '0', 'Account linked during fund-flow analysis.', '2026-05-03 00:00:00'),
('55', '55', '55', 'Final', '0', 'Account linked during fund-flow analysis.', '2026-05-04 00:00:00'),
('56', '56', '56', 'Cash-Out', '1', 'Account linked during fund-flow analysis.', '2026-05-05 00:00:00'),
('57', '57', '57', 'Receiver', '0', 'Account linked during fund-flow analysis.', '2026-05-06 00:00:00'),
('58', '58', '58', 'Intermediate', '0', 'Account linked during fund-flow analysis.', '2026-05-07 00:00:00'),
('59', '59', '59', 'Final', '0', 'Account linked during fund-flow analysis.', '2026-05-08 00:00:00'),
('60', '60', '60', 'Cash-Out', '0', 'Account linked during fund-flow analysis.', '2026-05-09 00:00:00'),
('61', '61', '61', 'Receiver', '0', 'Account linked during fund-flow analysis.', '2026-05-10 00:00:00'),
('62', '62', '62', 'Intermediate', '0', 'Account linked during fund-flow analysis.', '2026-05-11 00:00:00'),
('63', '63', '63', 'Final', '1', 'Account linked during fund-flow analysis.', '2026-05-12 00:00:00'),
('64', '64', '64', 'Cash-Out', '0', 'Account linked during fund-flow analysis.', '2026-05-13 00:00:00'),
('65', '65', '65', 'Receiver', '0', 'Account linked during fund-flow analysis.', '2026-05-14 00:00:00'),
('66', '66', '66', 'Intermediate', '0', 'Account linked during fund-flow analysis.', '2026-05-15 00:00:00'),
('67', '67', '67', 'Final', '0', 'Account linked during fund-flow analysis.', '2026-05-16 00:00:00'),
('68', '68', '68', 'Cash-Out', '0', 'Account linked during fund-flow analysis.', '2026-05-17 00:00:00'),
('69', '69', '69', 'Receiver', '0', 'Account linked during fund-flow analysis.', '2026-05-18 00:00:00'),
('70', '70', '70', 'Intermediate', '1', 'Account linked during fund-flow analysis.', '2026-05-19 00:00:00'),
('71', '71', '1', 'Final', '0', 'Account linked during fund-flow analysis.', '2026-05-20 00:00:00'),
('72', '72', '2', 'Cash-Out', '0', 'Account linked during fund-flow analysis.', '2026-05-21 00:00:00'),
('73', '73', '3', 'Receiver', '0', 'Account linked during fund-flow analysis.', '2026-05-22 00:00:00'),
('74', '74', '4', 'Intermediate', '0', 'Account linked during fund-flow analysis.', '2026-05-23 00:00:00'),
('75', '75', '5', 'Final', '0', 'Account linked during fund-flow analysis.', '2026-05-24 00:00:00'),
('76', '76', '6', 'Cash-Out', '0', 'Account linked during fund-flow analysis.', '2026-05-25 00:00:00'),
('77', '77', '7', 'Receiver', '1', 'Account linked during fund-flow analysis.', '2026-05-26 00:00:00'),
('78', '78', '8', 'Intermediate', '0', 'Account linked during fund-flow analysis.', '2026-05-27 00:00:00'),
('79', '79', '9', 'Final', '0', 'Account linked during fund-flow analysis.', '2026-05-28 00:00:00'),
('80', '80', '10', 'Cash-Out', '0', 'Account linked during fund-flow analysis.', '2026-05-29 00:00:00'),
('81', '81', '11', 'Receiver', '0', 'Account linked during fund-flow analysis.', '2026-05-30 00:00:00'),
('82', '82', '12', 'Intermediate', '0', 'Account linked during fund-flow analysis.', '2026-05-31 00:00:00'),
('83', '83', '13', 'Final', '0', 'Account linked during fund-flow analysis.', '2026-06-01 00:00:00'),
('84', '84', '14', 'Cash-Out', '1', 'Account linked during fund-flow analysis.', '2026-06-02 00:00:00'),
('85', '85', '15', 'Receiver', '0', 'Account linked during fund-flow analysis.', '2026-06-03 00:00:00'),
('86', '86', '16', 'Intermediate', '0', 'Account linked during fund-flow analysis.', '2026-06-04 00:00:00'),
('87', '87', '17', 'Final', '0', 'Account linked during fund-flow analysis.', '2026-06-05 00:00:00'),
('88', '88', '18', 'Cash-Out', '0', 'Account linked during fund-flow analysis.', '2026-06-06 00:00:00'),
('89', '89', '19', 'Receiver', '0', 'Account linked during fund-flow analysis.', '2026-06-07 00:00:00'),
('90', '90', '20', 'Intermediate', '0', 'Account linked during fund-flow analysis.', '2026-06-08 00:00:00');

select * from Case_Suspect_Account


-- 17. Scammer_Indicator (junction)
create table Scammer_Indicator
(
 Scammer_ID         int           not null references Scammer_Profile(Scammer_ID),
 Indicator_ID       int           not null references Scam_Indicator(Indicator_ID),
 Linked_By          int           null references Officer(Officer_ID),
 Relationship_Type  varchar(10)   not null default 'Used' check (Relationship_Type in ('Owner','Used','Suspected')),
 Confidence_Pct     decimal(5,2)  not null default 50 check (Confidence_Pct between 0 and 100),
 Is_Verified        bit           not null default 0,
 Evidence_Note      varchar(300)  null,
 Linked_On          datetime      not null default getdate(),
 primary key (Scammer_ID, Indicator_ID)
)

INSERT INTO Scammer_Indicator (Scammer_ID, Indicator_ID, Linked_By, Relationship_Type, Confidence_Pct, Is_Verified, Evidence_Note, Linked_On) VALUES
('1', '1', '1', 'Owner', '51', '0', 'Fictional evidence correlation.', '2026-04-02 00:00:00'),
('2', '2', '2', 'Used', '52', '0', 'Fictional evidence correlation.', '2026-04-03 00:00:00'),
('3', '3', '3', 'Suspected', '53', '0', 'Fictional evidence correlation.', '2026-04-04 00:00:00'),
('4', '4', '4', 'Owner', '54', '1', 'Fictional evidence correlation.', '2026-04-05 00:00:00'),
('5', '5', '5', 'Used', '55', '0', 'Fictional evidence correlation.', '2026-04-06 00:00:00'),
('6', '6', '6', 'Suspected', '56', '0', 'Fictional evidence correlation.', '2026-04-07 00:00:00'),
('7', '7', '7', 'Owner', '57', '0', 'Fictional evidence correlation.', '2026-04-08 00:00:00'),
('8', '8', '8', 'Used', '58', '1', 'Fictional evidence correlation.', '2026-04-09 00:00:00'),
('9', '9', '9', 'Suspected', '59', '0', 'Fictional evidence correlation.', '2026-04-10 00:00:00'),
('10', '10', '10', 'Owner', '60', '0', 'Fictional evidence correlation.', '2026-04-11 00:00:00'),
('11', '11', '11', 'Used', '61', '0', 'Fictional evidence correlation.', '2026-04-12 00:00:00'),
('12', '12', '12', 'Suspected', '62', '1', 'Fictional evidence correlation.', '2026-04-13 00:00:00'),
('13', '13', '13', 'Owner', '63', '0', 'Fictional evidence correlation.', '2026-04-14 00:00:00'),
('14', '14', '14', 'Used', '64', '0', 'Fictional evidence correlation.', '2026-04-15 00:00:00'),
('15', '15', '15', 'Suspected', '65', '0', 'Fictional evidence correlation.', '2026-04-16 00:00:00'),
('16', '16', '16', 'Owner', '66', '1', 'Fictional evidence correlation.', '2026-04-17 00:00:00'),
('17', '17', '17', 'Used', '67', '0', 'Fictional evidence correlation.', '2026-04-18 00:00:00'),
('18', '18', '18', 'Suspected', '68', '0', 'Fictional evidence correlation.', '2026-04-19 00:00:00'),
('19', '19', '19', 'Owner', '69', '0', 'Fictional evidence correlation.', '2026-04-20 00:00:00'),
('20', '20', '20', 'Used', '70', '1', 'Fictional evidence correlation.', '2026-04-21 00:00:00'),
('21', '21', '21', 'Suspected', '71', '0', 'Fictional evidence correlation.', '2026-04-22 00:00:00'),
('22', '22', '22', 'Owner', '72', '0', 'Fictional evidence correlation.', '2026-04-23 00:00:00'),
('23', '23', '23', 'Used', '73', '0', 'Fictional evidence correlation.', '2026-04-24 00:00:00'),
('24', '24', '24', 'Suspected', '74', '1', 'Fictional evidence correlation.', '2026-04-25 00:00:00'),
('25', '25', '25', 'Owner', '75', '0', 'Fictional evidence correlation.', '2026-04-26 00:00:00'),
('26', '26', '26', 'Used', '76', '0', 'Fictional evidence correlation.', '2026-04-27 00:00:00'),
('27', '27', '27', 'Suspected', '77', '0', 'Fictional evidence correlation.', '2026-04-28 00:00:00'),
('28', '28', '28', 'Owner', '78', '1', 'Fictional evidence correlation.', '2026-04-29 00:00:00'),
('29', '29', '29', 'Used', '79', '0', 'Fictional evidence correlation.', '2026-04-30 00:00:00'),
('30', '30', '30', 'Suspected', '80', '0', 'Fictional evidence correlation.', '2026-05-01 00:00:00'),
('31', '31', '31', 'Owner', '81', '0', 'Fictional evidence correlation.', '2026-05-02 00:00:00'),
('32', '32', '32', 'Used', '82', '1', 'Fictional evidence correlation.', '2026-05-03 00:00:00'),
('33', '33', '33', 'Suspected', '83', '0', 'Fictional evidence correlation.', '2026-05-04 00:00:00'),
('34', '34', '34', 'Owner', '84', '0', 'Fictional evidence correlation.', '2026-05-05 00:00:00'),
('35', '35', '35', 'Used', '85', '0', 'Fictional evidence correlation.', '2026-05-06 00:00:00'),
('36', '36', '36', 'Suspected', '86', '1', 'Fictional evidence correlation.', '2026-05-07 00:00:00'),
('37', '37', '37', 'Owner', '87', '0', 'Fictional evidence correlation.', '2026-05-08 00:00:00'),
('38', '38', '38', 'Used', '88', '0', 'Fictional evidence correlation.', '2026-05-09 00:00:00'),
('39', '39', '39', 'Suspected', '89', '0', 'Fictional evidence correlation.', '2026-05-10 00:00:00'),
('40', '40', '40', 'Owner', '90', '1', 'Fictional evidence correlation.', '2026-05-11 00:00:00'),
('41', '41', '41', 'Used', '91', '0', 'Fictional evidence correlation.', '2026-05-12 00:00:00'),
('42', '42', '42', 'Suspected', '92', '0', 'Fictional evidence correlation.', '2026-05-13 00:00:00'),
('43', '43', '43', 'Owner', '93', '0', 'Fictional evidence correlation.', '2026-05-14 00:00:00'),
('44', '44', '44', 'Used', '94', '1', 'Fictional evidence correlation.', '2026-05-15 00:00:00'),
('45', '45', '45', 'Suspected', '95', '0', 'Fictional evidence correlation.', '2026-05-16 00:00:00'),
('46', '46', '46', 'Owner', '96', '0', 'Fictional evidence correlation.', '2026-05-17 00:00:00'),
('47', '47', '47', 'Used', '97', '0', 'Fictional evidence correlation.', '2026-05-18 00:00:00'),
('48', '48', '48', 'Suspected', '98', '1', 'Fictional evidence correlation.', '2026-05-19 00:00:00'),
('49', '49', '49', 'Owner', '99', '0', 'Fictional evidence correlation.', '2026-05-20 00:00:00'),
('50', '50', '50', 'Used', '100', '0', 'Fictional evidence correlation.', '2026-05-21 00:00:00'),
('51', '51', '51', 'Suspected', '50', '0', 'Fictional evidence correlation.', '2026-05-22 00:00:00'),
('52', '52', '52', 'Owner', '51', '1', 'Fictional evidence correlation.', '2026-05-23 00:00:00'),
('53', '53', '53', 'Used', '52', '0', 'Fictional evidence correlation.', '2026-05-24 00:00:00'),
('54', '54', '54', 'Suspected', '53', '0', 'Fictional evidence correlation.', '2026-05-25 00:00:00'),
('55', '55', '55', 'Owner', '54', '0', 'Fictional evidence correlation.', '2026-05-26 00:00:00'),
('56', '56', '56', 'Used', '55', '1', 'Fictional evidence correlation.', '2026-05-27 00:00:00'),
('57', '57', '57', 'Suspected', '56', '0', 'Fictional evidence correlation.', '2026-05-28 00:00:00'),
('58', '58', '58', 'Owner', '57', '0', 'Fictional evidence correlation.', '2026-05-29 00:00:00'),
('59', '59', '59', 'Used', '58', '0', 'Fictional evidence correlation.', '2026-05-30 00:00:00'),
('60', '60', '60', 'Suspected', '59', '1', 'Fictional evidence correlation.', '2026-05-31 00:00:00'),
('61', '61', '61', 'Owner', '60', '0', 'Fictional evidence correlation.', '2026-06-01 00:00:00'),
('62', '62', '62', 'Used', '61', '0', 'Fictional evidence correlation.', '2026-06-02 00:00:00'),
('63', '63', '63', 'Suspected', '62', '0', 'Fictional evidence correlation.', '2026-06-03 00:00:00'),
('64', '64', '64', 'Owner', '63', '1', 'Fictional evidence correlation.', '2026-06-04 00:00:00'),
('65', '65', '65', 'Used', '64', '0', 'Fictional evidence correlation.', '2026-06-05 00:00:00'),
('66', '66', '66', 'Suspected', '65', '0', 'Fictional evidence correlation.', '2026-06-06 00:00:00'),
('67', '67', '67', 'Owner', '66', '0', 'Fictional evidence correlation.', '2026-06-07 00:00:00'),
('68', '68', '68', 'Used', '67', '1', 'Fictional evidence correlation.', '2026-06-08 00:00:00'),
('69', '69', '69', 'Suspected', '68', '0', 'Fictional evidence correlation.', '2026-06-09 00:00:00'),
('70', '70', '70', 'Owner', '69', '0', 'Fictional evidence correlation.', '2026-06-10 00:00:00'),
('71', '71', '1', 'Used', '70', '0', 'Fictional evidence correlation.', '2026-06-11 00:00:00'),
('72', '72', '2', 'Suspected', '71', '1', 'Fictional evidence correlation.', '2026-06-12 00:00:00'),
('73', '73', '3', 'Owner', '72', '0', 'Fictional evidence correlation.', '2026-06-13 00:00:00'),
('74', '74', '4', 'Used', '73', '0', 'Fictional evidence correlation.', '2026-06-14 00:00:00'),
('75', '75', '5', 'Suspected', '74', '0', 'Fictional evidence correlation.', '2026-06-15 00:00:00'),
('1', '76', '6', 'Owner', '75', '1', 'Fictional evidence correlation.', '2026-06-16 00:00:00'),
('2', '77', '7', 'Used', '76', '0', 'Fictional evidence correlation.', '2026-06-17 00:00:00'),
('3', '78', '8', 'Suspected', '77', '0', 'Fictional evidence correlation.', '2026-06-18 00:00:00'),
('4', '79', '9', 'Owner', '78', '0', 'Fictional evidence correlation.', '2026-06-19 00:00:00'),
('5', '80', '10', 'Used', '79', '1', 'Fictional evidence correlation.', '2026-06-20 00:00:00'),
('6', '81', '11', 'Suspected', '80', '0', 'Fictional evidence correlation.', '2026-06-21 00:00:00'),
('7', '82', '12', 'Owner', '81', '0', 'Fictional evidence correlation.', '2026-06-22 00:00:00'),
('8', '83', '13', 'Used', '82', '0', 'Fictional evidence correlation.', '2026-06-23 00:00:00'),
('9', '84', '14', 'Suspected', '83', '1', 'Fictional evidence correlation.', '2026-06-24 00:00:00'),
('10', '85', '15', 'Owner', '84', '0', 'Fictional evidence correlation.', '2026-06-25 00:00:00');

select * from Scammer_Indicator

-- 18. Investigation
create table Investigation
(
 Investigation_ID    int            primary key,
 Case_ID             int            not null references Fraud_Case(Case_ID),
 Officer_ID          int            not null references Officer(Officer_ID),
 Escalated_To        int            null references Officer(Officer_ID),
 Investigation_Type  varchar(15)    not null default 'Financial' check (Investigation_Type in ('Financial','Cyber Forensic','Social Media','Telecom','Field')),
 Start_Date          date           not null default getdate(),
 End_Date            date           null,
 Status              varchar(12)    not null default 'Open' check (Status in ('Open','In Progress','On Hold','Closed')),
 Priority            varchar(8)     not null default 'Medium' check (Priority in ('Low','Medium','High','Urgent')),
 Findings            varchar(2000)  null,
 Remarks             varchar(500)   null,
 Next_Action         varchar(300)   null,
 Next_Action_Date    date           null,
 Court_Reference_No  varchar(40)    null,
 Closure_Reason      varchar(300)   null,
 Created_At          datetime       not null default getdate(),
 Updated_At          datetime       null,
 check (End_Date is null or End_Date >= Start_Date)
)

INSERT INTO Investigation (Investigation_ID, Case_ID, Officer_ID, Escalated_To, Investigation_Type, Start_Date, End_Date, Status, Priority, Findings, Remarks, Next_Action, Next_Action_Date, Court_Reference_No, Closure_Reason, Created_At, Updated_At) VALUES
('1', '1', '1', NULL, 'Financial', '2026-02-02', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-02-09', NULL, NULL, '2026-02-01 09:00:00', NULL),
('2', '2', '2', NULL, 'Cyber Forensic', '2026-02-03', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-02-10', NULL, NULL, '2026-02-01 09:00:00', NULL),
('3', '3', '3', NULL, 'Social Media', '2026-02-04', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-02-11', NULL, NULL, '2026-02-01 09:00:00', NULL),
('4', '4', '4', NULL, 'Telecom', '2026-02-05', '2026-02-14', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-02-12', NULL, 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('5', '5', '5', '6', 'Field', '2026-02-06', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-02-13', NULL, NULL, '2026-02-01 09:00:00', NULL),
('6', '6', '6', NULL, 'Financial', '2026-02-07', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-02-14', 'COURT-00006', NULL, '2026-02-01 09:00:00', NULL),
('7', '7', '7', NULL, 'Cyber Forensic', '2026-02-08', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-02-15', NULL, NULL, '2026-02-01 09:00:00', NULL),
('8', '8', '8', NULL, 'Social Media', '2026-02-09', '2026-02-22', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-02-16', NULL, 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('9', '9', '9', NULL, 'Telecom', '2026-02-10', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-02-17', NULL, NULL, '2026-02-01 09:00:00', NULL),
('10', '10', '10', '11', 'Field', '2026-02-11', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-02-18', NULL, NULL, '2026-02-01 09:00:00', NULL),
('11', '11', '11', NULL, 'Financial', '2026-02-12', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-02-19', NULL, NULL, '2026-02-01 09:00:00', NULL),
('12', '12', '12', NULL, 'Cyber Forensic', '2026-02-13', '2026-03-02', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-02-20', 'COURT-00012', 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('13', '13', '13', NULL, 'Social Media', '2026-02-14', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-02-21', NULL, NULL, '2026-02-01 09:00:00', NULL),
('14', '14', '14', NULL, 'Telecom', '2026-02-15', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-02-22', NULL, NULL, '2026-02-01 09:00:00', NULL),
('15', '15', '15', '16', 'Field', '2026-02-16', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-02-23', NULL, NULL, '2026-02-01 09:00:00', NULL),
('16', '16', '16', NULL, 'Financial', '2026-02-17', '2026-03-10', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-02-24', NULL, 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('17', '17', '17', NULL, 'Cyber Forensic', '2026-02-18', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-02-25', NULL, NULL, '2026-02-01 09:00:00', NULL),
('18', '18', '18', NULL, 'Social Media', '2026-02-19', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-02-26', 'COURT-00018', NULL, '2026-02-01 09:00:00', NULL),
('19', '19', '19', NULL, 'Telecom', '2026-02-20', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-02-27', NULL, NULL, '2026-02-01 09:00:00', NULL),
('20', '20', '20', '21', 'Field', '2026-02-21', '2026-03-18', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-02-28', NULL, 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('21', '21', '21', NULL, 'Financial', '2026-02-22', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-01', NULL, NULL, '2026-02-01 09:00:00', NULL),
('22', '22', '22', NULL, 'Cyber Forensic', '2026-02-23', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-02', NULL, NULL, '2026-02-01 09:00:00', NULL),
('23', '23', '23', NULL, 'Social Media', '2026-02-24', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-03', NULL, NULL, '2026-02-01 09:00:00', NULL),
('24', '24', '24', NULL, 'Telecom', '2026-02-25', '2026-03-26', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-04', 'COURT-00024', 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('25', '25', '25', '26', 'Field', '2026-02-26', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-05', NULL, NULL, '2026-02-01 09:00:00', NULL),
('26', '26', '26', NULL, 'Financial', '2026-02-27', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-06', NULL, NULL, '2026-02-01 09:00:00', NULL),
('27', '27', '27', NULL, 'Cyber Forensic', '2026-02-28', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-07', NULL, NULL, '2026-02-01 09:00:00', NULL),
('28', '28', '28', NULL, 'Social Media', '2026-03-01', '2026-04-03', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-08', NULL, 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('29', '29', '29', NULL, 'Telecom', '2026-03-02', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-09', NULL, NULL, '2026-02-01 09:00:00', NULL),
('30', '30', '30', '31', 'Field', '2026-03-03', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-10', 'COURT-00030', NULL, '2026-02-01 09:00:00', NULL),
('31', '31', '31', NULL, 'Financial', '2026-03-04', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-11', NULL, NULL, '2026-02-01 09:00:00', NULL),
('32', '32', '32', NULL, 'Cyber Forensic', '2026-03-05', '2026-04-11', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-12', NULL, 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('33', '33', '33', NULL, 'Social Media', '2026-03-06', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-13', NULL, NULL, '2026-02-01 09:00:00', NULL),
('34', '34', '34', NULL, 'Telecom', '2026-03-07', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-14', NULL, NULL, '2026-02-01 09:00:00', NULL),
('35', '35', '35', '36', 'Field', '2026-03-08', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-15', NULL, NULL, '2026-02-01 09:00:00', NULL),
('36', '36', '36', NULL, 'Financial', '2026-03-09', '2026-04-19', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-16', 'COURT-00036', 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('37', '37', '37', NULL, 'Cyber Forensic', '2026-03-10', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-17', NULL, NULL, '2026-02-01 09:00:00', NULL),
('38', '38', '38', NULL, 'Social Media', '2026-03-11', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-18', NULL, NULL, '2026-02-01 09:00:00', NULL),
('39', '39', '39', NULL, 'Telecom', '2026-03-12', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-19', NULL, NULL, '2026-02-01 09:00:00', NULL),
('40', '40', '40', '41', 'Field', '2026-03-13', '2026-03-18', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-20', NULL, 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('41', '41', '41', NULL, 'Financial', '2026-03-14', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-21', NULL, NULL, '2026-02-01 09:00:00', NULL),
('42', '42', '42', NULL, 'Cyber Forensic', '2026-03-15', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-22', 'COURT-00042', NULL, '2026-02-01 09:00:00', NULL),
('43', '43', '43', NULL, 'Social Media', '2026-03-16', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-23', NULL, NULL, '2026-02-01 09:00:00', NULL),
('44', '44', '44', NULL, 'Telecom', '2026-03-17', '2026-03-26', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-24', NULL, 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('45', '45', '45', '46', 'Field', '2026-03-18', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-25', NULL, NULL, '2026-02-01 09:00:00', NULL),
('46', '46', '46', NULL, 'Financial', '2026-03-19', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-26', NULL, NULL, '2026-02-01 09:00:00', NULL),
('47', '47', '47', NULL, 'Cyber Forensic', '2026-03-20', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-27', NULL, NULL, '2026-02-01 09:00:00', NULL),
('48', '48', '48', NULL, 'Social Media', '2026-03-21', '2026-04-03', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-28', 'COURT-00048', 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('49', '49', '49', NULL, 'Telecom', '2026-03-22', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-29', NULL, NULL, '2026-02-01 09:00:00', NULL),
('50', '50', '50', '51', 'Field', '2026-03-23', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-30', NULL, NULL, '2026-02-01 09:00:00', NULL),
('51', '51', '51', NULL, 'Financial', '2026-03-24', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-03-31', NULL, NULL, '2026-02-01 09:00:00', NULL),
('52', '52', '52', NULL, 'Cyber Forensic', '2026-03-25', '2026-04-11', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-01', NULL, 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('53', '53', '53', NULL, 'Social Media', '2026-03-26', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-02', NULL, NULL, '2026-02-01 09:00:00', NULL),
('54', '54', '54', NULL, 'Telecom', '2026-03-27', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-03', 'COURT-00054', NULL, '2026-02-01 09:00:00', NULL),
('55', '55', '55', '56', 'Field', '2026-03-28', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-04', NULL, NULL, '2026-02-01 09:00:00', NULL),
('56', '56', '56', NULL, 'Financial', '2026-03-29', '2026-04-19', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-05', NULL, 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('57', '57', '57', NULL, 'Cyber Forensic', '2026-03-30', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-06', NULL, NULL, '2026-02-01 09:00:00', NULL),
('58', '58', '58', NULL, 'Social Media', '2026-03-31', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-07', NULL, NULL, '2026-02-01 09:00:00', NULL),
('59', '59', '59', NULL, 'Telecom', '2026-04-01', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-08', NULL, NULL, '2026-02-01 09:00:00', NULL),
('60', '60', '60', '61', 'Field', '2026-04-02', '2026-04-27', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-09', 'COURT-00060', 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('61', '61', '61', NULL, 'Financial', '2026-04-03', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-10', NULL, NULL, '2026-02-01 09:00:00', NULL),
('62', '62', '62', NULL, 'Cyber Forensic', '2026-04-04', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-11', NULL, NULL, '2026-02-01 09:00:00', NULL),
('63', '63', '63', NULL, 'Social Media', '2026-04-05', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-12', NULL, NULL, '2026-02-01 09:00:00', NULL),
('64', '64', '64', NULL, 'Telecom', '2026-04-06', '2026-05-05', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-13', NULL, 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('65', '65', '65', '66', 'Field', '2026-04-07', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-14', NULL, NULL, '2026-02-01 09:00:00', NULL),
('66', '66', '66', NULL, 'Financial', '2026-04-08', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-15', 'COURT-00066', NULL, '2026-02-01 09:00:00', NULL),
('67', '67', '67', NULL, 'Cyber Forensic', '2026-04-09', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-16', NULL, NULL, '2026-02-01 09:00:00', NULL),
('68', '68', '68', NULL, 'Social Media', '2026-04-10', '2026-05-13', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-17', NULL, 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('69', '69', '69', NULL, 'Telecom', '2026-04-11', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-18', NULL, NULL, '2026-02-01 09:00:00', NULL),
('70', '70', '70', '1', 'Field', '2026-04-12', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-19', NULL, NULL, '2026-02-01 09:00:00', NULL),
('71', '71', '1', NULL, 'Financial', '2026-04-13', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-20', NULL, NULL, '2026-02-01 09:00:00', NULL),
('72', '72', '2', NULL, 'Cyber Forensic', '2026-04-14', '2026-05-21', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-21', 'COURT-00072', 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('73', '73', '3', NULL, 'Social Media', '2026-04-15', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-22', NULL, NULL, '2026-02-01 09:00:00', NULL),
('74', '74', '4', NULL, 'Telecom', '2026-04-16', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-23', NULL, NULL, '2026-02-01 09:00:00', NULL),
('75', '75', '5', '6', 'Field', '2026-04-17', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-24', NULL, NULL, '2026-02-01 09:00:00', NULL),
('76', '76', '6', NULL, 'Financial', '2026-04-18', '2026-05-29', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-25', NULL, 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('77', '77', '7', NULL, 'Cyber Forensic', '2026-04-19', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-26', NULL, NULL, '2026-02-01 09:00:00', NULL),
('78', '78', '8', NULL, 'Social Media', '2026-04-20', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-27', 'COURT-00078', NULL, '2026-02-01 09:00:00', NULL),
('79', '79', '9', NULL, 'Telecom', '2026-04-21', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-28', NULL, NULL, '2026-02-01 09:00:00', NULL),
('80', '80', '10', '11', 'Field', '2026-04-22', '2026-04-27', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-29', NULL, 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('81', '81', '11', NULL, 'Financial', '2026-04-23', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-04-30', NULL, NULL, '2026-02-01 09:00:00', NULL),
('82', '82', '12', NULL, 'Cyber Forensic', '2026-04-24', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-05-01', NULL, NULL, '2026-02-01 09:00:00', NULL),
('83', '83', '13', NULL, 'Social Media', '2026-04-25', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-05-02', NULL, NULL, '2026-02-01 09:00:00', NULL),
('84', '84', '14', NULL, 'Telecom', '2026-04-26', '2026-05-05', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-05-03', 'COURT-00084', 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('85', '85', '15', '16', 'Field', '2026-04-27', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-05-04', NULL, NULL, '2026-02-01 09:00:00', NULL),
('86', '86', '16', NULL, 'Financial', '2026-04-28', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-05-05', NULL, NULL, '2026-02-01 09:00:00', NULL),
('87', '87', '17', NULL, 'Cyber Forensic', '2026-04-29', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-05-06', NULL, NULL, '2026-02-01 09:00:00', NULL),
('88', '88', '18', NULL, 'Social Media', '2026-04-30', '2026-05-13', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-05-07', NULL, 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('89', '89', '19', NULL, 'Telecom', '2026-05-01', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-05-08', NULL, NULL, '2026-02-01 09:00:00', NULL),
('90', '90', '20', '21', 'Field', '2026-05-02', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-05-09', 'COURT-00090', NULL, '2026-02-01 09:00:00', NULL),
('91', '91', '21', NULL, 'Financial', '2026-05-03', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-05-10', NULL, NULL, '2026-02-01 09:00:00', NULL),
('92', '92', '22', NULL, 'Cyber Forensic', '2026-05-04', '2026-05-21', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-05-11', NULL, 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('93', '93', '23', NULL, 'Social Media', '2026-05-05', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-05-12', NULL, NULL, '2026-02-01 09:00:00', NULL),
('94', '94', '24', NULL, 'Telecom', '2026-05-06', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-05-13', NULL, NULL, '2026-02-01 09:00:00', NULL),
('95', '95', '25', '26', 'Field', '2026-05-07', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-05-14', NULL, NULL, '2026-02-01 09:00:00', NULL),
('96', '96', '26', NULL, 'Financial', '2026-05-08', '2026-05-29', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-05-15', 'COURT-00096', 'Investigation completed.', '2026-02-01 09:00:00', NULL),
('97', '97', '27', NULL, 'Cyber Forensic', '2026-05-09', NULL, 'Open', 'Low', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-05-16', NULL, NULL, '2026-02-01 09:00:00', NULL),
('98', '98', '28', NULL, 'Social Media', '2026-05-10', NULL, 'In Progress', 'Medium', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-05-17', NULL, NULL, '2026-02-01 09:00:00', NULL),
('99', '99', '29', NULL, 'Telecom', '2026-05-11', NULL, 'On Hold', 'High', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-05-18', NULL, NULL, '2026-02-01 09:00:00', NULL),
('100', '100', '30', '31', 'Field', '2026-05-12', '2026-06-06', 'Closed', 'Urgent', 'Findings from fictional investigation.', 'Investigation notes.', 'Review linked indicators and transactions.', '2026-05-19', NULL, 'Investigation completed.', '2026-02-01 09:00:00', NULL);


select *  from Investigation

-- 19. Digital_Evidence
create table Digital_Evidence
(
 Evidence_ID      int           primary key,
 Case_ID          int           not null references Fraud_Case(Case_ID),
 Uploaded_By      int           not null references Officer(Officer_ID),
 Verified_By      int           null references Officer(Officer_ID),
 Evidence_Type    varchar(15)   not null check (Evidence_Type in ('Screenshot','Call Recording','SMS','Email','Bank Statement','Chat Log','Document','Other')),
 File_Name        varchar(200)  not null,
 File_Path        varchar(400)  not null,
 File_Extension   varchar(10)   not null,
 File_Size_KB     int           not null check (File_Size_KB > 0),
 File_Hash        char(64)      not null unique,
 Source           varchar(10)   not null default 'Victim' check (Source in ('Victim','Bank','Telecom','Seized','Public')),
 Description      varchar(300)  null,
 Collected_On     date          null,
 Is_Verified      bit           not null default 0,
 Is_Confidential  bit           not null default 1,
 Verified_At      datetime      null,
 Uploaded_At      datetime      not null default getdate()
)

INSERT INTO Digital_Evidence (Evidence_ID, Case_ID, Uploaded_By, Verified_By, Evidence_Type, File_Name, File_Path, File_Extension, File_Size_KB, File_Hash, Source, Description, Collected_On, Is_Verified, Is_Confidential, Verified_At, Uploaded_At) VALUES
('1', '1', '1', NULL, 'Screenshot', 'case_1_evidence_001.png', '/evidence/2026/case_1/case_1_evidence_001.png', 'png', '107', '8c313e632e2047f955451302ee333e1bcf6d023d253466c9c4c27b4600910ba1', 'Victim', 'Fictional digital evidence supporting investigation.', '2026-03-02', '0', '1', NULL, '2026-03-02 09:00:00'),
('2', '2', '2', NULL, 'Call Recording', 'case_2_evidence_002.mp3', '/evidence/2026/case_2/case_2_evidence_002.mp3', 'mp3', '114', '7261091eaf587ae55f5823a73bc470adb67536de76f311bc40041f2673be2150', 'Bank', 'Fictional digital evidence supporting investigation.', '2026-03-03', '0', '1', NULL, '2026-03-03 09:00:00'),
('3', '3', '3', '4', 'SMS', 'case_3_evidence_003.txt', '/evidence/2026/case_3/case_3_evidence_003.txt', 'txt', '121', 'b1efd52eb823423446ff9d707f32d470a6f324e0dc508c0e4f0ed76d0a57f7aa', 'Telecom', 'Fictional digital evidence supporting investigation.', '2026-03-04', '1', '1', '2026-03-04 13:00:00', '2026-03-04 09:00:00'),
('4', '4', '4', NULL, 'Email', 'case_4_evidence_004.eml', '/evidence/2026/case_4/case_4_evidence_004.eml', 'eml', '128', 'a460e21fca873e741057e55b246167b403d664bda4f248dc278663b2378cec6b', 'Seized', 'Fictional digital evidence supporting investigation.', '2026-03-05', '0', '1', NULL, '2026-03-05 09:00:00'),
('5', '5', '5', NULL, 'Bank Statement', 'case_5_evidence_005.pdf', '/evidence/2026/case_5/case_5_evidence_005.pdf', 'pdf', '135', 'd23aa180ff2d6dbacec6d11aa7da29d37ce817df2fe63800dc97463cb1bf2e04', 'Public', 'Fictional digital evidence supporting investigation.', '2026-03-06', '0', '1', NULL, '2026-03-06 09:00:00'),
('6', '6', '6', '7', 'Chat Log', 'case_6_evidence_006.pdf', '/evidence/2026/case_6/case_6_evidence_006.pdf', 'pdf', '142', '0842928a46081fc18a1fad4cb1ea99eae4639481e48d78a46e123decc9b4576e', 'Victim', 'Fictional digital evidence supporting investigation.', '2026-03-07', '1', '1', '2026-03-07 13:00:00', '2026-03-07 09:00:00'),
('7', '7', '7', NULL, 'Document', 'case_7_evidence_007.pdf', '/evidence/2026/case_7/case_7_evidence_007.pdf', 'pdf', '149', '234b56626c48497315d327ed2655f5076135079d218dd6030f80916083f70c8d', 'Bank', 'Fictional digital evidence supporting investigation.', '2026-03-08', '0', '1', NULL, '2026-03-08 09:00:00'),
('8', '8', '8', NULL, 'Other', 'case_8_evidence_008.dat', '/evidence/2026/case_8/case_8_evidence_008.dat', 'dat', '156', 'afc937f4ce830b14a0b145db643795cc76f0f8d50dc5b8618dd8efd22eba7c75', 'Telecom', 'Fictional digital evidence supporting investigation.', '2026-03-09', '0', '1', NULL, '2026-03-09 09:00:00'),
('9', '9', '9', '10', 'Screenshot', 'case_9_evidence_009.png', '/evidence/2026/case_9/case_9_evidence_009.png', 'png', '163', '94c139fecd43c2898781a2a053501b610e0f63f89542dbdf441a693716f5ef44', 'Seized', 'Fictional digital evidence supporting investigation.', '2026-03-10', '1', '1', '2026-03-10 13:00:00', '2026-03-10 09:00:00'),
('10', '10', '10', NULL, 'Call Recording', 'case_10_evidence_010.mp3', '/evidence/2026/case_10/case_10_evidence_010.mp3', 'mp3', '170', '572dd4500b8666b7fb211a1a9580dde9f68296092de7a018bbeb323cf57175df', 'Public', 'Fictional digital evidence supporting investigation.', '2026-03-11', '0', '1', NULL, '2026-03-11 09:00:00'),
('11', '11', '11', NULL, 'SMS', 'case_11_evidence_011.txt', '/evidence/2026/case_11/case_11_evidence_011.txt', 'txt', '177', '43100eac650124ee78ab9f8961ca7cb5f34fb786d85b9342b2806f5cee0d7240', 'Victim', 'Fictional digital evidence supporting investigation.', '2026-03-12', '0', '1', NULL, '2026-03-12 09:00:00'),
('12', '12', '12', '13', 'Email', 'case_12_evidence_012.eml', '/evidence/2026/case_12/case_12_evidence_012.eml', 'eml', '184', '2034c61365ab7db836b81336b5fef1426b527fdc01165f0fe953a598544cc456', 'Bank', 'Fictional digital evidence supporting investigation.', '2026-03-13', '1', '1', '2026-03-13 13:00:00', '2026-03-13 09:00:00'),
('13', '13', '13', NULL, 'Bank Statement', 'case_13_evidence_013.pdf', '/evidence/2026/case_13/case_13_evidence_013.pdf', 'pdf', '191', '94511431aed45e23870421c122ecf5d0a3331b5a230ac418f9dab05b0533f182', 'Telecom', 'Fictional digital evidence supporting investigation.', '2026-03-14', '0', '1', NULL, '2026-03-14 09:00:00'),
('14', '14', '14', NULL, 'Chat Log', 'case_14_evidence_014.pdf', '/evidence/2026/case_14/case_14_evidence_014.pdf', 'pdf', '198', 'a5c853bfabd7eac2c502a126d41cfd0adf32020c5a9d5998229c0efcb23e8779', 'Seized', 'Fictional digital evidence supporting investigation.', '2026-03-15', '0', '1', NULL, '2026-03-15 09:00:00'),
('15', '15', '15', '16', 'Document', 'case_15_evidence_015.pdf', '/evidence/2026/case_15/case_15_evidence_015.pdf', 'pdf', '205', '9930bcd401e10248d826b6756a014ca12678f1dc53242290234ffda061b8d9cf', 'Public', 'Fictional digital evidence supporting investigation.', '2026-03-16', '1', '1', '2026-03-16 13:00:00', '2026-03-16 09:00:00'),
('16', '16', '16', NULL, 'Other', 'case_16_evidence_016.dat', '/evidence/2026/case_16/case_16_evidence_016.dat', 'dat', '212', 'ead1b186f55499330b534b8e49008f7b55e862c4a5f192e870ddefb226fb8ed6', 'Victim', 'Fictional digital evidence supporting investigation.', '2026-03-17', '0', '1', NULL, '2026-03-17 09:00:00'),
('17', '17', '17', NULL, 'Screenshot', 'case_17_evidence_017.png', '/evidence/2026/case_17/case_17_evidence_017.png', 'png', '219', 'ba993e033aed78282ec6ac8cefe34643fe7772e8153ed73266254313767ca6ec', 'Bank', 'Fictional digital evidence supporting investigation.', '2026-03-18', '0', '1', NULL, '2026-03-18 09:00:00'),
('18', '18', '18', '19', 'Call Recording', 'case_18_evidence_018.mp3', '/evidence/2026/case_18/case_18_evidence_018.mp3', 'mp3', '226', 'c72e2495b07647c13c267109e3e1b9ce815e0e710ddfa2cf9d4844090b1b52b2', 'Telecom', 'Fictional digital evidence supporting investigation.', '2026-03-19', '1', '1', '2026-03-19 13:00:00', '2026-03-19 09:00:00'),
('19', '19', '19', NULL, 'SMS', 'case_19_evidence_019.txt', '/evidence/2026/case_19/case_19_evidence_019.txt', 'txt', '233', '80da189cd37cd0c4b5811e64e4dce6601e1a5b15af3db025c54c93955bcedd6a', 'Seized', 'Fictional digital evidence supporting investigation.', '2026-03-20', '0', '1', NULL, '2026-03-20 09:00:00'),
('20', '20', '20', NULL, 'Email', 'case_20_evidence_020.eml', '/evidence/2026/case_20/case_20_evidence_020.eml', 'eml', '240', '5667756b140fe5c3a0489f07a4effcb706c4a666f02ba556ad333310167cedb3', 'Public', 'Fictional digital evidence supporting investigation.', '2026-03-21', '0', '1', NULL, '2026-03-21 09:00:00'),
('21', '21', '21', '22', 'Bank Statement', 'case_21_evidence_021.pdf', '/evidence/2026/case_21/case_21_evidence_021.pdf', 'pdf', '247', '2077ec4955c4d3a4126c2e8bcb5a347477faafdd853b8e66caa7001f720a3ec0', 'Victim', 'Fictional digital evidence supporting investigation.', '2026-03-22', '1', '1', '2026-03-22 13:00:00', '2026-03-22 09:00:00'),
('22', '22', '22', NULL, 'Chat Log', 'case_22_evidence_022.pdf', '/evidence/2026/case_22/case_22_evidence_022.pdf', 'pdf', '254', '25b14e854a73ffc419dd109dff96a551405c28d677b3e068d748f82f233277b6', 'Bank', 'Fictional digital evidence supporting investigation.', '2026-03-23', '0', '1', NULL, '2026-03-23 09:00:00'),
('23', '23', '23', NULL, 'Document', 'case_23_evidence_023.pdf', '/evidence/2026/case_23/case_23_evidence_023.pdf', 'pdf', '261', '5487f5f916e1b1c4aea8c2cea7616db58457633c2d3a6e8715c6e5c60991cfe1', 'Telecom', 'Fictional digital evidence supporting investigation.', '2026-03-24', '0', '1', NULL, '2026-03-24 09:00:00'),
('24', '24', '24', '25', 'Other', 'case_24_evidence_024.dat', '/evidence/2026/case_24/case_24_evidence_024.dat', 'dat', '268', '4f60953081de44b75a76c15505db494b642a61a49934033a83c4c9c62842607c', 'Seized', 'Fictional digital evidence supporting investigation.', '2026-03-25', '1', '1', '2026-03-25 13:00:00', '2026-03-25 09:00:00'),
('25', '25', '25', NULL, 'Screenshot', 'case_25_evidence_025.png', '/evidence/2026/case_25/case_25_evidence_025.png', 'png', '275', 'a7fc6770a097c1e19748df21534ac56ba1a1ee75ad7185a5e41f5f942208bbbd', 'Public', 'Fictional digital evidence supporting investigation.', '2026-03-26', '0', '1', NULL, '2026-03-26 09:00:00'),
('26', '26', '26', NULL, 'Call Recording', 'case_26_evidence_026.mp3', '/evidence/2026/case_26/case_26_evidence_026.mp3', 'mp3', '282', '4a2867ba5b3cc15254b01c1142882f6402f4bfaac1b3a98dca804b5405592f3f', 'Victim', 'Fictional digital evidence supporting investigation.', '2026-03-27', '0', '1', NULL, '2026-03-27 09:00:00'),
('27', '27', '27', '28', 'SMS', 'case_27_evidence_027.txt', '/evidence/2026/case_27/case_27_evidence_027.txt', 'txt', '289', '9f130c618770fa6f02eee6554185a0b2bc24a234417eee5d92ffb0099c35852f', 'Bank', 'Fictional digital evidence supporting investigation.', '2026-03-28', '1', '1', '2026-03-28 13:00:00', '2026-03-28 09:00:00'),
('28', '28', '28', NULL, 'Email', 'case_28_evidence_028.eml', '/evidence/2026/case_28/case_28_evidence_028.eml', 'eml', '296', '6f314311e76cf8aa97de57142790103d470640fc976c20b8fc9b2ae4a189ff55', 'Telecom', 'Fictional digital evidence supporting investigation.', '2026-03-29', '0', '1', NULL, '2026-03-29 09:00:00'),
('29', '29', '29', NULL, 'Bank Statement', 'case_29_evidence_029.pdf', '/evidence/2026/case_29/case_29_evidence_029.pdf', 'pdf', '303', '561825c8b3d3492710d6d6727f49edbfca42722eeb0d847cb94d13b90a226ad8', 'Seized', 'Fictional digital evidence supporting investigation.', '2026-03-30', '0', '1', NULL, '2026-03-30 09:00:00'),
('30', '30', '30', '31', 'Chat Log', 'case_30_evidence_030.pdf', '/evidence/2026/case_30/case_30_evidence_030.pdf', 'pdf', '310', '993a5872b0e1e2ef0cd889cb0feb4b81b595c95a402116a31a391c05657524b6', 'Public', 'Fictional digital evidence supporting investigation.', '2026-03-31', '1', '1', '2026-03-31 13:00:00', '2026-03-31 09:00:00'),
('31', '31', '31', NULL, 'Document', 'case_31_evidence_031.pdf', '/evidence/2026/case_31/case_31_evidence_031.pdf', 'pdf', '317', '3ba9d58f5552b7123368153db1885911ad7ec18884f5523380298c58b02d8cc0', 'Victim', 'Fictional digital evidence supporting investigation.', '2026-04-01', '0', '1', NULL, '2026-04-01 09:00:00'),
('32', '32', '32', NULL, 'Other', 'case_32_evidence_032.dat', '/evidence/2026/case_32/case_32_evidence_032.dat', 'dat', '324', '1a7de9df35faa1c36706441c0d4409f4f7c48222bb9c8a487f1afdc82d1eab10', 'Bank', 'Fictional digital evidence supporting investigation.', '2026-04-02', '0', '1', NULL, '2026-04-02 09:00:00'),
('33', '33', '33', '34', 'Screenshot', 'case_33_evidence_033.png', '/evidence/2026/case_33/case_33_evidence_033.png', 'png', '331', 'e64b60b866883567b6be2b929c8759715ed937dad7cb9d6543dacc24326665b1', 'Telecom', 'Fictional digital evidence supporting investigation.', '2026-04-03', '1', '1', '2026-04-03 13:00:00', '2026-04-03 09:00:00'),
('34', '34', '34', NULL, 'Call Recording', 'case_34_evidence_034.mp3', '/evidence/2026/case_34/case_34_evidence_034.mp3', 'mp3', '338', 'b6109be4185d11edf14871e13f31f67e9e18f1820cbb7787a57018568c611803', 'Seized', 'Fictional digital evidence supporting investigation.', '2026-04-04', '0', '1', NULL, '2026-04-04 09:00:00'),
('35', '35', '35', NULL, 'SMS', 'case_35_evidence_035.txt', '/evidence/2026/case_35/case_35_evidence_035.txt', 'txt', '345', 'c008ae24ff32b0a359b46052fc937d2b2468a40184ccaa76fa88ac6af0abddb9', 'Public', 'Fictional digital evidence supporting investigation.', '2026-04-05', '0', '1', NULL, '2026-04-05 09:00:00'),
('36', '36', '36', '37', 'Email', 'case_36_evidence_036.eml', '/evidence/2026/case_36/case_36_evidence_036.eml', 'eml', '352', '3fd47535ea36643b006bcbdbc8a4160716d05c7a6d5ae022fe503ccaf5e1e2de', 'Victim', 'Fictional digital evidence supporting investigation.', '2026-04-06', '1', '1', '2026-04-06 13:00:00', '2026-04-06 09:00:00'),
('37', '37', '37', NULL, 'Bank Statement', 'case_37_evidence_037.pdf', '/evidence/2026/case_37/case_37_evidence_037.pdf', 'pdf', '359', 'f2d8ad20ab876bfb46726c097848d5bee860985119db85c54110b502461e667f', 'Bank', 'Fictional digital evidence supporting investigation.', '2026-04-07', '0', '1', NULL, '2026-04-07 09:00:00'),
('38', '38', '38', NULL, 'Chat Log', 'case_38_evidence_038.pdf', '/evidence/2026/case_38/case_38_evidence_038.pdf', 'pdf', '366', '80025499860c6e5fba1975b666462ea4f8341c29c6c691cb5645c6c8b3955b7a', 'Telecom', 'Fictional digital evidence supporting investigation.', '2026-04-08', '0', '1', NULL, '2026-04-08 09:00:00'),
('39', '39', '39', '40', 'Document', 'case_39_evidence_039.pdf', '/evidence/2026/case_39/case_39_evidence_039.pdf', 'pdf', '373', '5a6aae0034571ec5a16dcf656614c647cce1af9e689be22408b99008d3e1bca9', 'Seized', 'Fictional digital evidence supporting investigation.', '2026-04-09', '1', '1', '2026-04-09 13:00:00', '2026-04-09 09:00:00'),
('40', '40', '40', NULL, 'Other', 'case_40_evidence_040.dat', '/evidence/2026/case_40/case_40_evidence_040.dat', 'dat', '380', 'f56f39817d7415e397257b6c8eea4b1de9741d76fe5d16b8792dbe391b6563dc', 'Public', 'Fictional digital evidence supporting investigation.', '2026-04-10', '0', '1', NULL, '2026-04-10 09:00:00'),
('41', '41', '41', NULL, 'Screenshot', 'case_41_evidence_041.png', '/evidence/2026/case_41/case_41_evidence_041.png', 'png', '387', '99de1db8dd8983c1591553843b323dacb445c6f4e332e8fc6870f8a3a4f1b2fa', 'Victim', 'Fictional digital evidence supporting investigation.', '2026-04-11', '0', '1', NULL, '2026-04-11 09:00:00'),
('42', '42', '42', '43', 'Call Recording', 'case_42_evidence_042.mp3', '/evidence/2026/case_42/case_42_evidence_042.mp3', 'mp3', '394', 'afa56ae9f1ca50545876bbab523b7925165f9548ebab96e6e8999e8ebbc87f66', 'Bank', 'Fictional digital evidence supporting investigation.', '2026-04-12', '1', '1', '2026-04-12 13:00:00', '2026-04-12 09:00:00'),
('43', '43', '43', NULL, 'SMS', 'case_43_evidence_043.txt', '/evidence/2026/case_43/case_43_evidence_043.txt', 'txt', '401', '7d4b652f60a0c58fddb82c812659313f27690d673415fb91d62b3eb5de16ba66', 'Telecom', 'Fictional digital evidence supporting investigation.', '2026-04-13', '0', '1', NULL, '2026-04-13 09:00:00'),
('44', '44', '44', NULL, 'Email', 'case_44_evidence_044.eml', '/evidence/2026/case_44/case_44_evidence_044.eml', 'eml', '408', '7268829713ee3d93878eb14dacf70b6d00f49ecb3b14f385df1cd24a4d79cf7a', 'Seized', 'Fictional digital evidence supporting investigation.', '2026-04-14', '0', '1', NULL, '2026-04-14 09:00:00'),
('45', '45', '45', '46', 'Bank Statement', 'case_45_evidence_045.pdf', '/evidence/2026/case_45/case_45_evidence_045.pdf', 'pdf', '415', '000ca235f3c04504070279bc28de0afcfcb356b69aba39737930658032b5d6b1', 'Public', 'Fictional digital evidence supporting investigation.', '2026-04-15', '1', '1', '2026-04-15 13:00:00', '2026-04-15 09:00:00'),
('46', '46', '46', NULL, 'Chat Log', 'case_46_evidence_046.pdf', '/evidence/2026/case_46/case_46_evidence_046.pdf', 'pdf', '422', '70ecab28d13934ea4e50cf4a51b0c02f1e8f2fae2d0e7c06f38684d67f66d2be', 'Victim', 'Fictional digital evidence supporting investigation.', '2026-04-16', '0', '1', NULL, '2026-04-16 09:00:00'),
('47', '47', '47', NULL, 'Document', 'case_47_evidence_047.pdf', '/evidence/2026/case_47/case_47_evidence_047.pdf', 'pdf', '429', '322e1db65ce829c2a45c808dfb2e4801bca656dbdd4e5b76ef0f40c3875f04f7', 'Bank', 'Fictional digital evidence supporting investigation.', '2026-04-17', '0', '1', NULL, '2026-04-17 09:00:00'),
('48', '48', '48', '49', 'Other', 'case_48_evidence_048.dat', '/evidence/2026/case_48/case_48_evidence_048.dat', 'dat', '436', '4ad1d96a71b697916cd35d022b82f71f0f9063ef58da21582d65dbdcd122c6da', 'Telecom', 'Fictional digital evidence supporting investigation.', '2026-04-18', '1', '1', '2026-04-18 13:00:00', '2026-04-18 09:00:00'),
('49', '49', '49', NULL, 'Screenshot', 'case_49_evidence_049.png', '/evidence/2026/case_49/case_49_evidence_049.png', 'png', '443', 'df1925dcb6c7dd56dad7488ec35bcea0e97d5dbf19f01f6d72c4953bbcf91bae', 'Seized', 'Fictional digital evidence supporting investigation.', '2026-04-19', '0', '1', NULL, '2026-04-19 09:00:00'),
('50', '50', '50', NULL, 'Call Recording', 'case_50_evidence_050.mp3', '/evidence/2026/case_50/case_50_evidence_050.mp3', 'mp3', '450', 'c76e4fc97b8211795cea2f970461704ed501072df30a726ebe3c23feee5950f0', 'Public', 'Fictional digital evidence supporting investigation.', '2026-04-20', '0', '1', NULL, '2026-04-20 09:00:00'),
('51', '51', '51', '52', 'SMS', 'case_51_evidence_051.txt', '/evidence/2026/case_51/case_51_evidence_051.txt', 'txt', '457', '3190ecdb66a1d157669338fe54625c546c00d268b6aeebc1450a2c27a7870e10', 'Victim', 'Fictional digital evidence supporting investigation.', '2026-04-21', '1', '1', '2026-04-21 13:00:00', '2026-04-21 09:00:00'),
('52', '52', '52', NULL, 'Email', 'case_52_evidence_052.eml', '/evidence/2026/case_52/case_52_evidence_052.eml', 'eml', '464', '0cef9675a591784d4baa1bd6cfc11263083685aa6a9b94fa8f1fa8ee8f66fcd8', 'Bank', 'Fictional digital evidence supporting investigation.', '2026-04-22', '0', '1', NULL, '2026-04-22 09:00:00'),
('53', '53', '53', NULL, 'Bank Statement', 'case_53_evidence_053.pdf', '/evidence/2026/case_53/case_53_evidence_053.pdf', 'pdf', '471', '58e6fe13ffe7ff73388b08de00b07be5d6ff7f04a76aa35f2cbda4daabbd468d', 'Telecom', 'Fictional digital evidence supporting investigation.', '2026-04-23', '0', '1', NULL, '2026-04-23 09:00:00'),
('54', '54', '54', '55', 'Chat Log', 'case_54_evidence_054.pdf', '/evidence/2026/case_54/case_54_evidence_054.pdf', 'pdf', '478', 'be45717622e9be9325f04576b36396f1df66db6a2a15826d9788ca54cb5a5ec6', 'Seized', 'Fictional digital evidence supporting investigation.', '2026-04-24', '1', '1', '2026-04-24 13:00:00', '2026-04-24 09:00:00'),
('55', '55', '55', NULL, 'Document', 'case_55_evidence_055.pdf', '/evidence/2026/case_55/case_55_evidence_055.pdf', 'pdf', '485', 'fcb74494f5f35086bbd0350a2fb17b7b2b2e88abe888c601e72d30722a6a97b1', 'Public', 'Fictional digital evidence supporting investigation.', '2026-04-25', '0', '1', NULL, '2026-04-25 09:00:00'),
('56', '56', '56', NULL, 'Other', 'case_56_evidence_056.dat', '/evidence/2026/case_56/case_56_evidence_056.dat', 'dat', '492', 'efd6871b301bd529de8b42b75ee8cc97f47b80163dba19a837152b13698e13d7', 'Victim', 'Fictional digital evidence supporting investigation.', '2026-04-26', '0', '1', NULL, '2026-04-26 09:00:00'),
('57', '57', '57', '58', 'Screenshot', 'case_57_evidence_057.png', '/evidence/2026/case_57/case_57_evidence_057.png', 'png', '499', '3e4b5dba127346a2a6102f5ec32c082bca5656efb38c1ad95876735ac6a9ff85', 'Bank', 'Fictional digital evidence supporting investigation.', '2026-04-27', '1', '1', '2026-04-27 13:00:00', '2026-04-27 09:00:00'),
('58', '58', '58', NULL, 'Call Recording', 'case_58_evidence_058.mp3', '/evidence/2026/case_58/case_58_evidence_058.mp3', 'mp3', '506', '6cec7da73a1edf51b9e8df9648937482a45af098818b0696e9ad9a0c021fd4a1', 'Telecom', 'Fictional digital evidence supporting investigation.', '2026-04-28', '0', '1', NULL, '2026-04-28 09:00:00'),
('59', '59', '59', NULL, 'SMS', 'case_59_evidence_059.txt', '/evidence/2026/case_59/case_59_evidence_059.txt', 'txt', '513', 'ce162f77137d6f62183f293db58b6fd8c037d87da83b5a79e01019ab86cc5b55', 'Seized', 'Fictional digital evidence supporting investigation.', '2026-04-29', '0', '1', NULL, '2026-04-29 09:00:00'),
('60', '60', '60', '61', 'Email', 'case_60_evidence_060.eml', '/evidence/2026/case_60/case_60_evidence_060.eml', 'eml', '520', '58bf49b2a30367a864ae0c5b81ca56d243805e19f814fa13c1a8f82c63810c3d', 'Public', 'Fictional digital evidence supporting investigation.', '2026-04-30', '1', '1', '2026-04-30 13:00:00', '2026-04-30 09:00:00'),
('61', '61', '61', NULL, 'Bank Statement', 'case_61_evidence_061.pdf', '/evidence/2026/case_61/case_61_evidence_061.pdf', 'pdf', '527', 'e4e16d5de9d8b84ae83bde16d3c224139fcb0bfecf70ce26fb07baa5c0918c0c', 'Victim', 'Fictional digital evidence supporting investigation.', '2026-05-01', '0', '1', NULL, '2026-05-01 09:00:00'),
('62', '62', '62', NULL, 'Chat Log', 'case_62_evidence_062.pdf', '/evidence/2026/case_62/case_62_evidence_062.pdf', 'pdf', '534', '99d95e166c3756f40f7ce291ca26c725161b182d461fa4deb81688b0166132b9', 'Bank', 'Fictional digital evidence supporting investigation.', '2026-05-02', '0', '1', NULL, '2026-05-02 09:00:00'),
('63', '63', '63', '64', 'Document', 'case_63_evidence_063.pdf', '/evidence/2026/case_63/case_63_evidence_063.pdf', 'pdf', '541', '9230a998fca45e5145cae0311e07e6c1455dfd280715101ea6854c5dfee9eb66', 'Telecom', 'Fictional digital evidence supporting investigation.', '2026-05-03', '1', '1', '2026-05-03 13:00:00', '2026-05-03 09:00:00'),
('64', '64', '64', NULL, 'Other', 'case_64_evidence_064.dat', '/evidence/2026/case_64/case_64_evidence_064.dat', 'dat', '548', 'b7762653cdd14cc6b7f359cacf44c8e241a8882aee62cd722cb97cba2cb7c126', 'Seized', 'Fictional digital evidence supporting investigation.', '2026-05-04', '0', '1', NULL, '2026-05-04 09:00:00'),
('65', '65', '65', NULL, 'Screenshot', 'case_65_evidence_065.png', '/evidence/2026/case_65/case_65_evidence_065.png', 'png', '555', '3bfadd0a8ed6687222af799fbe236170fb6b239122542b7dcb73fcae536bab57', 'Public', 'Fictional digital evidence supporting investigation.', '2026-05-05', '0', '1', NULL, '2026-05-05 09:00:00'),
('66', '66', '66', '67', 'Call Recording', 'case_66_evidence_066.mp3', '/evidence/2026/case_66/case_66_evidence_066.mp3', 'mp3', '562', 'fd888c212446562f5414d260079d81a28d212b668d76d35c96125600683fa410', 'Victim', 'Fictional digital evidence supporting investigation.', '2026-05-06', '1', '1', '2026-05-06 13:00:00', '2026-05-06 09:00:00'),
('67', '67', '67', NULL, 'SMS', 'case_67_evidence_067.txt', '/evidence/2026/case_67/case_67_evidence_067.txt', 'txt', '569', 'f0b209ee8fb8a16c420fd0653848d8842972f529ad949f248a320c064e079830', 'Bank', 'Fictional digital evidence supporting investigation.', '2026-05-07', '0', '1', NULL, '2026-05-07 09:00:00'),
('68', '68', '68', NULL, 'Email', 'case_68_evidence_068.eml', '/evidence/2026/case_68/case_68_evidence_068.eml', 'eml', '576', 'd7a59a3f69048359ad748251bdecc1586d528c1c280c0e28ab14ed34a5e3f615', 'Telecom', 'Fictional digital evidence supporting investigation.', '2026-05-08', '0', '1', NULL, '2026-05-08 09:00:00'),
('69', '69', '69', '70', 'Bank Statement', 'case_69_evidence_069.pdf', '/evidence/2026/case_69/case_69_evidence_069.pdf', 'pdf', '583', '7e3c55e5800f9dcf741cab221d0858acbdaf6e1d1e42abdd9d03c1767ca7bb41', 'Seized', 'Fictional digital evidence supporting investigation.', '2026-05-09', '1', '1', '2026-05-09 13:00:00', '2026-05-09 09:00:00'),
('70', '70', '70', NULL, 'Chat Log', 'case_70_evidence_070.pdf', '/evidence/2026/case_70/case_70_evidence_070.pdf', 'pdf', '590', '8f94b9d500e053b9ce6728d982409f627afe9588c80dc6d9af83dbcb9aa7a1b9', 'Public', 'Fictional digital evidence supporting investigation.', '2026-05-10', '0', '1', NULL, '2026-05-10 09:00:00'),
('71', '71', '1', NULL, 'Document', 'case_71_evidence_071.pdf', '/evidence/2026/case_71/case_71_evidence_071.pdf', 'pdf', '597', 'c38e6c894803fe5af92cbee9ee8e95c92057484fbc1697dcc9f82eae7c9411b4', 'Victim', 'Fictional digital evidence supporting investigation.', '2026-05-11', '0', '1', NULL, '2026-05-11 09:00:00'),
('72', '72', '2', '3', 'Other', 'case_72_evidence_072.dat', '/evidence/2026/case_72/case_72_evidence_072.dat', 'dat', '604', '8da688a748254528689a2c21fddb1c53b643510989bb891d485a87ccaa142650', 'Bank', 'Fictional digital evidence supporting investigation.', '2026-05-12', '1', '1', '2026-05-12 13:00:00', '2026-05-12 09:00:00'),
('73', '73', '3', NULL, 'Screenshot', 'case_73_evidence_073.png', '/evidence/2026/case_73/case_73_evidence_073.png', 'png', '611', '0cb2e42c26849557dabda43e9ddbb44b5c62332d749d6a6763281b45d24975ed', 'Telecom', 'Fictional digital evidence supporting investigation.', '2026-05-13', '0', '1', NULL, '2026-05-13 09:00:00'),
('74', '74', '4', NULL, 'Call Recording', 'case_74_evidence_074.mp3', '/evidence/2026/case_74/case_74_evidence_074.mp3', 'mp3', '618', 'bc72566b625512c02824a9da064abb460169c9761b176d54378c882db08c1081', 'Seized', 'Fictional digital evidence supporting investigation.', '2026-05-14', '0', '1', NULL, '2026-05-14 09:00:00'),
('75', '75', '5', '6', 'SMS', 'case_75_evidence_075.txt', '/evidence/2026/case_75/case_75_evidence_075.txt', 'txt', '625', '65d0af909c6bce0a2738bb1d1be2d5fbde8e4cbd02413f1e636407213664eb89', 'Public', 'Fictional digital evidence supporting investigation.', '2026-05-15', '1', '1', '2026-05-15 13:00:00', '2026-05-15 09:00:00'),
('76', '76', '6', NULL, 'Email', 'case_76_evidence_076.eml', '/evidence/2026/case_76/case_76_evidence_076.eml', 'eml', '632', 'b7509dab2dd009c1006612baced02a701f29ad1715a5d767ec9fd2ff4429a64c', 'Victim', 'Fictional digital evidence supporting investigation.', '2026-05-16', '0', '1', NULL, '2026-05-16 09:00:00'),
('77', '77', '7', NULL, 'Bank Statement', 'case_77_evidence_077.pdf', '/evidence/2026/case_77/case_77_evidence_077.pdf', 'pdf', '639', 'bce3aa567ffda675994524a3c95027f4b208b024786a184c936aa2e917ec0587', 'Bank', 'Fictional digital evidence supporting investigation.', '2026-05-17', '0', '1', NULL, '2026-05-17 09:00:00'),
('78', '78', '8', '9', 'Chat Log', 'case_78_evidence_078.pdf', '/evidence/2026/case_78/case_78_evidence_078.pdf', 'pdf', '646', 'e53999e2178fea83f7617e66d33ba99c1fd8ae920a79e8bb50825b3a8a292ac3', 'Telecom', 'Fictional digital evidence supporting investigation.', '2026-05-18', '1', '1', '2026-05-18 13:00:00', '2026-05-18 09:00:00'),
('79', '79', '9', NULL, 'Document', 'case_79_evidence_079.pdf', '/evidence/2026/case_79/case_79_evidence_079.pdf', 'pdf', '653', '30350fec5d93894b1c18d48e772388edb8800e9e519eb8e6cd14188279e0e8e9', 'Seized', 'Fictional digital evidence supporting investigation.', '2026-05-19', '0', '1', NULL, '2026-05-19 09:00:00'),
('80', '80', '10', NULL, 'Other', 'case_80_evidence_080.dat', '/evidence/2026/case_80/case_80_evidence_080.dat', 'dat', '660', 'b3875821b170fe41baaab857aee6044fbaea1b3ada241095b748b5d871ff824a', 'Public', 'Fictional digital evidence supporting investigation.', '2026-05-20', '0', '1', NULL, '2026-05-20 09:00:00'),
('81', '81', '11', '12', 'Screenshot', 'case_81_evidence_081.png', '/evidence/2026/case_81/case_81_evidence_081.png', 'png', '667', '7ae240fd8111b165a367978abb66240b418332b8401858db0a5d005993dc4fe7', 'Victim', 'Fictional digital evidence supporting investigation.', '2026-05-21', '1', '1', '2026-05-21 13:00:00', '2026-05-21 09:00:00'),
('82', '82', '12', NULL, 'Call Recording', 'case_82_evidence_082.mp3', '/evidence/2026/case_82/case_82_evidence_082.mp3', 'mp3', '674', 'b767ad95f56262150dd63c636acf234e02494ada4ff35f2c1640a902f9305c9d', 'Bank', 'Fictional digital evidence supporting investigation.', '2026-05-22', '0', '1', NULL, '2026-05-22 09:00:00'),
('83', '83', '13', NULL, 'SMS', 'case_83_evidence_083.txt', '/evidence/2026/case_83/case_83_evidence_083.txt', 'txt', '681', '6165a0565ccd196c2b6523376ebc05fea1c8490abeeb2e55210c9e7c053fedf6', 'Telecom', 'Fictional digital evidence supporting investigation.', '2026-05-23', '0', '1', NULL, '2026-05-23 09:00:00'),
('84', '84', '14', '15', 'Email', 'case_84_evidence_084.eml', '/evidence/2026/case_84/case_84_evidence_084.eml', 'eml', '688', '23c6abe8bb99b17f54e89544f045a63cde6b31f8804967bccebca5a2cd9ff8bd', 'Seized', 'Fictional digital evidence supporting investigation.', '2026-05-24', '1', '1', '2026-05-24 13:00:00', '2026-05-24 09:00:00'),
('85', '85', '15', NULL, 'Bank Statement', 'case_85_evidence_085.pdf', '/evidence/2026/case_85/case_85_evidence_085.pdf', 'pdf', '695', '00b649e5cead501ce761fd17170651f583152a2a37dfcc273e4c7483d4a41572', 'Public', 'Fictional digital evidence supporting investigation.', '2026-05-25', '0', '1', NULL, '2026-05-25 09:00:00'),
('86', '86', '16', NULL, 'Chat Log', 'case_86_evidence_086.pdf', '/evidence/2026/case_86/case_86_evidence_086.pdf', 'pdf', '702', '0266529e4246e92d795b1b347fcb371c25ec7d8a3e0abf3c2de31649c95695bc', 'Victim', 'Fictional digital evidence supporting investigation.', '2026-05-26', '0', '1', NULL, '2026-05-26 09:00:00'),
('87', '87', '17', '18', 'Document', 'case_87_evidence_087.pdf', '/evidence/2026/case_87/case_87_evidence_087.pdf', 'pdf', '709', '78148bde156b4ffa3498051dbf6deb46e65785bef6fd213316439830a831021e', 'Bank', 'Fictional digital evidence supporting investigation.', '2026-05-27', '1', '1', '2026-05-27 13:00:00', '2026-05-27 09:00:00'),
('88', '88', '18', NULL, 'Other', 'case_88_evidence_088.dat', '/evidence/2026/case_88/case_88_evidence_088.dat', 'dat', '716', '39ce20444017cdeba2bdb9d5f7a79371f39823c5d11d892c8252f4798e328aa2', 'Telecom', 'Fictional digital evidence supporting investigation.', '2026-05-28', '0', '1', NULL, '2026-05-28 09:00:00'),
('89', '89', '19', NULL, 'Screenshot', 'case_89_evidence_089.png', '/evidence/2026/case_89/case_89_evidence_089.png', 'png', '723', 'd1459e777caf00f36f87d7cf2bb15bfec831e9634605cde4acb38512bc4c59b8', 'Seized', 'Fictional digital evidence supporting investigation.', '2026-05-29', '0', '1', NULL, '2026-05-29 09:00:00'),
('90', '90', '20', '21', 'Call Recording', 'case_90_evidence_090.mp3', '/evidence/2026/case_90/case_90_evidence_090.mp3', 'mp3', '730', '0ce835b58c3ee2a1ea866f6acdf7107892357c6080d2644407bdbd69f14f9de9', 'Public', 'Fictional digital evidence supporting investigation.', '2026-05-30', '1', '1', '2026-05-30 13:00:00', '2026-05-30 09:00:00'),
('91', '91', '21', NULL, 'SMS', 'case_91_evidence_091.txt', '/evidence/2026/case_91/case_91_evidence_091.txt', 'txt', '737', '598aae87c20490d5b708a1e56b26c6b3dc4e63b16973f3e75330a709eb85a09e', 'Victim', 'Fictional digital evidence supporting investigation.', '2026-05-31', '0', '1', NULL, '2026-05-31 09:00:00'),
('92', '92', '22', NULL, 'Email', 'case_92_evidence_092.eml', '/evidence/2026/case_92/case_92_evidence_092.eml', 'eml', '744', 'a37b7743406d625ea463c77b521ac19febca7611d67b788d65ef0d6f7794b1cd', 'Bank', 'Fictional digital evidence supporting investigation.', '2026-06-01', '0', '1', NULL, '2026-06-01 09:00:00'),
('93', '93', '23', '24', 'Bank Statement', 'case_93_evidence_093.pdf', '/evidence/2026/case_93/case_93_evidence_093.pdf', 'pdf', '751', 'f92597bd6937b8b7f103c347d31463e18c223f34655fe7810c1b29adeedb25ce', 'Telecom', 'Fictional digital evidence supporting investigation.', '2026-06-02', '1', '1', '2026-06-02 13:00:00', '2026-06-02 09:00:00'),
('94', '94', '24', NULL, 'Chat Log', 'case_94_evidence_094.pdf', '/evidence/2026/case_94/case_94_evidence_094.pdf', 'pdf', '758', '37fcdbe507b534c8ce503f55573902c49df013c26866fd555ae5723aabfe47bc', 'Seized', 'Fictional digital evidence supporting investigation.', '2026-06-03', '0', '1', NULL, '2026-06-03 09:00:00'),
('95', '95', '25', NULL, 'Document', 'case_95_evidence_095.pdf', '/evidence/2026/case_95/case_95_evidence_095.pdf', 'pdf', '765', 'e9bac34ee2be51af4c4b94be3f77aa3328685412b62f81acf929ea9356aff93f', 'Public', 'Fictional digital evidence supporting investigation.', '2026-06-04', '0', '1', NULL, '2026-06-04 09:00:00'),
('96', '96', '26', '27', 'Other', 'case_96_evidence_096.dat', '/evidence/2026/case_96/case_96_evidence_096.dat', 'dat', '772', '5a2efd990d146dfd958f2dbfe9485f31a1dede9aee8d03ea5cc2a1524fcb1b82', 'Victim', 'Fictional digital evidence supporting investigation.', '2026-06-05', '1', '1', '2026-06-05 13:00:00', '2026-06-05 09:00:00'),
('97', '97', '27', NULL, 'Screenshot', 'case_97_evidence_097.png', '/evidence/2026/case_97/case_97_evidence_097.png', 'png', '779', 'e6450692bc1bfc5281434d31afbb9126d3bf75eddcfa2fa1f932033600a81ea2', 'Bank', 'Fictional digital evidence supporting investigation.', '2026-06-06', '0', '1', NULL, '2026-06-06 09:00:00'),
('98', '98', '28', NULL, 'Call Recording', 'case_98_evidence_098.mp3', '/evidence/2026/case_98/case_98_evidence_098.mp3', 'mp3', '786', '8fdd971119f27a0a9989a5e89d49c7f5434a06d015998579ebdd190f58a0a474', 'Telecom', 'Fictional digital evidence supporting investigation.', '2026-06-07', '0', '1', NULL, '2026-06-07 09:00:00'),
('99', '99', '29', '30', 'SMS', 'case_99_evidence_099.txt', '/evidence/2026/case_99/case_99_evidence_099.txt', 'txt', '793', '84582ca68680b1a99113a3bfa22401b05709949a2d8068cead3d8fd2f8c9d3ac', 'Seized', 'Fictional digital evidence supporting investigation.', '2026-06-08', '1', '1', '2026-06-08 13:00:00', '2026-06-08 09:00:00'),
('100', '100', '30', NULL, 'Email', 'case_100_evidence_100.eml', '/evidence/2026/case_100/case_100_evidence_100.eml', 'eml', '800', '088beb48fe39f9a27c08588ec9cdc21405644e657d0157fe525a4bc3badaa041', 'Public', 'Fictional digital evidence supporting investigation.', '2026-06-09', '0', '1', NULL, '2026-06-09 09:00:00');

select * from Digital_Evidence


-- 20. Risk_Score
create table Risk_Score
(
 Risk_ID                      int           primary key,
 Case_ID                      int           not null references Fraud_Case(Case_ID),
 Assessed_By                  int           null references Officer(Officer_ID),
 Score                        decimal(5,2)  not null 
 check (Score between 0 and 100),
 Risk_Level                   varchar(8)    not null 
 check (Risk_Level in ('Low','Medium','High','Critical')),
 Assessment_Type              varchar(6)    not null default 'Auto'
 check (Assessment_Type in ('Auto','Manual')),
 Amount_Factor                decimal(5,2)  not null default 0
 check (Amount_Factor between 0 and 100),
 Repeat_Pattern_Factor        decimal(5,2)  not null default 0 
 check (Repeat_Pattern_Factor between 0 and 100),
 Indicator_Match_Factor       decimal(5,2)  not null default 0 
 check (Indicator_Match_Factor between 0 and 100),
 Victim_Vulnerability_Factor  decimal(5,2)  not null default 0 
 check (Victim_Vulnerability_Factor between 0 and 100),
 Model_Version                varchar(20)   not null default 'v1.0',
 Reason                       varchar(400)  null,
 Is_Current                   bit           not null default 1,
 Assessment_Date              datetime      not null default getdate(),
 Created_At                   datetime      not null default getdate()
)

INSERT INTO Risk_Score (Risk_ID, Case_ID, Assessed_By, Score, Risk_Level, Assessment_Type, Amount_Factor, Repeat_Pattern_Factor, Indicator_Match_Factor, Victim_Vulnerability_Factor, Model_Version, Reason, Is_Current, Assessment_Date, Created_At) VALUES
('1', '1', '1', '28.17', 'Low', 'Auto', '7.04', '5.63', '8.45', '4.23', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-02 09:00:00', '2026-05-01 09:00:00'),
('2', '2', '2', '31.34', 'Low', 'Manual', '7.83', '6.27', '9.4', '4.7', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-03 09:00:00', '2026-05-01 09:00:00'),
('3', '3', '3', '34.51', 'Low', 'Auto', '8.63', '6.9', '10.35', '5.18', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-04 09:00:00', '2026-05-01 09:00:00'),
('4', '4', '4', '37.68', 'Low', 'Manual', '9.42', '7.54', '11.3', '5.65', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-05 09:00:00', '2026-05-01 09:00:00'),
('5', '5', '5', '40.85', 'Medium', 'Auto', '10.21', '8.17', '12.26', '6.13', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-06 09:00:00', '2026-05-01 09:00:00'),
('6', '6', '6', '44.02', 'Medium', 'Manual', '11.01', '8.8', '13.21', '6.6', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-07 09:00:00', '2026-05-01 09:00:00'),
('7', '7', '7', '47.19', 'Medium', 'Auto', '11.8', '9.44', '14.16', '7.08', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-08 09:00:00', '2026-05-01 09:00:00'),
('8', '8', '8', '50.36', 'Medium', 'Manual', '12.59', '10.07', '15.11', '7.55', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-09 09:00:00', '2026-05-01 09:00:00'),
('9', '9', '9', '53.53', 'Medium', 'Auto', '13.38', '10.71', '16.06', '8.03', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-10 09:00:00', '2026-05-01 09:00:00'),
('10', '10', '10', '56.7', 'Medium', 'Manual', '14.18', '11.34', '17.01', '8.51', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-11 09:00:00', '2026-05-01 09:00:00'),
('11', '11', '11', '59.87', 'Medium', 'Auto', '14.97', '11.97', '17.96', '8.98', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-12 09:00:00', '2026-05-01 09:00:00'),
('12', '12', '12', '63.04', 'High', 'Manual', '15.76', '12.61', '18.91', '9.46', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-13 09:00:00', '2026-05-01 09:00:00'),
('13', '13', '13', '66.21', 'High', 'Auto', '16.55', '13.24', '19.86', '9.93', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-14 09:00:00', '2026-05-01 09:00:00'),
('14', '14', '14', '69.38', 'High', 'Manual', '17.34', '13.88', '20.81', '10.41', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-15 09:00:00', '2026-05-01 09:00:00'),
('15', '15', '15', '72.55', 'High', 'Auto', '18.14', '14.51', '21.76', '10.88', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-16 09:00:00', '2026-05-01 09:00:00'),
('16', '16', '16', '75.72', 'High', 'Manual', '18.93', '15.14', '22.72', '11.36', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-17 09:00:00', '2026-05-01 09:00:00'),
('17', '17', '17', '78.89', 'High', 'Auto', '19.72', '15.78', '23.67', '11.83', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-18 09:00:00', '2026-05-01 09:00:00'),
('18', '18', '18', '82.06', 'Critical', 'Manual', '20.52', '16.41', '24.62', '12.31', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-19 09:00:00', '2026-05-01 09:00:00'),
('19', '19', '19', '85.23', 'Critical', 'Auto', '21.31', '17.05', '25.57', '12.78', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-20 09:00:00', '2026-05-01 09:00:00'),
('20', '20', '20', '88.4', 'Critical', 'Manual', '22.1', '17.68', '26.52', '13.26', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-21 09:00:00', '2026-05-01 09:00:00'),
('21', '21', '21', '91.57', 'Critical', 'Auto', '22.89', '18.31', '27.47', '13.74', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-22 09:00:00', '2026-05-01 09:00:00'),
('22', '22', '22', '94.74', 'Critical', 'Manual', '23.68', '18.95', '28.42', '14.21', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-23 09:00:00', '2026-05-01 09:00:00'),
('23', '23', '23', '97.91', 'Critical', 'Auto', '24.48', '19.58', '29.37', '14.69', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-24 09:00:00', '2026-05-01 09:00:00'),
('24', '24', '24', '25.08', 'Low', 'Manual', '6.27', '5.02', '7.52', '3.76', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-25 09:00:00', '2026-05-01 09:00:00'),
('25', '25', '25', '28.25', 'Low', 'Auto', '7.06', '5.65', '8.47', '4.24', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-26 09:00:00', '2026-05-01 09:00:00'),
('26', '26', '26', '31.42', 'Low', 'Manual', '7.86', '6.28', '9.43', '4.71', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-27 09:00:00', '2026-05-01 09:00:00'),
('27', '27', '27', '34.59', 'Low', 'Auto', '8.65', '6.92', '10.38', '5.19', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-28 09:00:00', '2026-05-01 09:00:00'),
('28', '28', '28', '37.76', 'Low', 'Manual', '9.44', '7.55', '11.33', '5.66', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-29 09:00:00', '2026-05-01 09:00:00'),
('29', '29', '29', '40.93', 'Medium', 'Auto', '10.23', '8.19', '12.28', '6.14', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-30 09:00:00', '2026-05-01 09:00:00'),
('30', '30', '30', '44.1', 'Medium', 'Manual', '11.03', '8.82', '13.23', '6.62', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-05-31 09:00:00', '2026-05-01 09:00:00'),
('31', '31', '31', '47.27', 'Medium', 'Auto', '11.82', '9.45', '14.18', '7.09', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-01 09:00:00', '2026-05-01 09:00:00'),
('32', '32', '32', '50.44', 'Medium', 'Manual', '12.61', '10.09', '15.13', '7.57', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-02 09:00:00', '2026-05-01 09:00:00'),
('33', '33', '33', '53.61', 'Medium', 'Auto', '13.4', '10.72', '16.08', '8.04', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-03 09:00:00', '2026-05-01 09:00:00'),
('34', '34', '34', '56.78', 'Medium', 'Manual', '14.2', '11.36', '17.03', '8.52', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-04 09:00:00', '2026-05-01 09:00:00'),
('35', '35', '35', '59.95', 'Medium', 'Auto', '14.99', '11.99', '17.98', '8.99', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-05 09:00:00', '2026-05-01 09:00:00'),
('36', '36', '36', '63.12', 'High', 'Manual', '15.78', '12.62', '18.94', '9.47', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-06 09:00:00', '2026-05-01 09:00:00'),
('37', '37', '37', '66.29', 'High', 'Auto', '16.57', '13.26', '19.89', '9.94', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-07 09:00:00', '2026-05-01 09:00:00'),
('38', '38', '38', '69.46', 'High', 'Manual', '17.36', '13.89', '20.84', '10.42', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-08 09:00:00', '2026-05-01 09:00:00'),
('39', '39', '39', '72.63', 'High', 'Auto', '18.16', '14.53', '21.79', '10.89', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-09 09:00:00', '2026-05-01 09:00:00'),
('40', '40', '40', '75.8', 'High', 'Manual', '18.95', '15.16', '22.74', '11.37', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-10 09:00:00', '2026-05-01 09:00:00'),
('41', '41', '41', '78.97', 'High', 'Auto', '19.74', '15.79', '23.69', '11.85', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-11 09:00:00', '2026-05-01 09:00:00'),
('42', '42', '42', '82.14', 'Critical', 'Manual', '20.54', '16.43', '24.64', '12.32', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-12 09:00:00', '2026-05-01 09:00:00'),
('43', '43', '43', '85.31', 'Critical', 'Auto', '21.33', '17.06', '25.59', '12.8', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-13 09:00:00', '2026-05-01 09:00:00'),
('44', '44', '44', '88.48', 'Critical', 'Manual', '22.12', '17.7', '26.54', '13.27', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-14 09:00:00', '2026-05-01 09:00:00'),
('45', '45', '45', '91.65', 'Critical', 'Auto', '22.91', '18.33', '27.5', '13.75', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-15 09:00:00', '2026-05-01 09:00:00'),
('46', '46', '46', '94.82', 'Critical', 'Manual', '23.7', '18.96', '28.45', '14.22', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-16 09:00:00', '2026-05-01 09:00:00'),
('47', '47', '47', '97.99', 'Critical', 'Auto', '24.5', '19.6', '29.4', '14.7', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-17 09:00:00', '2026-05-01 09:00:00'),
('48', '48', '48', '25.16', 'Low', 'Manual', '6.29', '5.03', '7.55', '3.77', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-18 09:00:00', '2026-05-01 09:00:00'),
('49', '49', '49', '28.33', 'Low', 'Auto', '7.08', '5.67', '8.5', '4.25', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-19 09:00:00', '2026-05-01 09:00:00'),
('50', '50', '50', '31.5', 'Low', 'Manual', '7.88', '6.3', '9.45', '4.72', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-20 09:00:00', '2026-05-01 09:00:00'),
('51', '51', '51', '34.67', 'Low', 'Auto', '8.67', '6.93', '10.4', '5.2', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-21 09:00:00', '2026-05-01 09:00:00'),
('52', '52', '52', '37.84', 'Low', 'Manual', '9.46', '7.57', '11.35', '5.68', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-22 09:00:00', '2026-05-01 09:00:00'),
('53', '53', '53', '41.01', 'Medium', 'Auto', '10.25', '8.2', '12.3', '6.15', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-23 09:00:00', '2026-05-01 09:00:00'),
('54', '54', '54', '44.18', 'Medium', 'Manual', '11.04', '8.84', '13.25', '6.63', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-24 09:00:00', '2026-05-01 09:00:00'),
('55', '55', '55', '47.35', 'Medium', 'Auto', '11.84', '9.47', '14.21', '7.1', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-25 09:00:00', '2026-05-01 09:00:00'),
('56', '56', '56', '50.52', 'Medium', 'Manual', '12.63', '10.1', '15.16', '7.58', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-26 09:00:00', '2026-05-01 09:00:00'),
('57', '57', '57', '53.69', 'Medium', 'Auto', '13.42', '10.74', '16.11', '8.05', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-27 09:00:00', '2026-05-01 09:00:00'),
('58', '58', '58', '56.86', 'Medium', 'Manual', '14.21', '11.37', '17.06', '8.53', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-28 09:00:00', '2026-05-01 09:00:00'),
('59', '59', '59', '60.03', 'High', 'Auto', '15.01', '12.01', '18.01', '9.0', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-29 09:00:00', '2026-05-01 09:00:00'),
('60', '60', '60', '63.2', 'High', 'Manual', '15.8', '12.64', '18.96', '9.48', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-06-30 09:00:00', '2026-05-01 09:00:00'),
('61', '61', '61', '66.37', 'High', 'Auto', '16.59', '13.27', '19.91', '9.96', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-01 09:00:00', '2026-05-01 09:00:00'),
('62', '62', '62', '69.54', 'High', 'Manual', '17.39', '13.91', '20.86', '10.43', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-02 09:00:00', '2026-05-01 09:00:00'),
('63', '63', '63', '72.71', 'High', 'Auto', '18.18', '14.54', '21.81', '10.91', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-03 09:00:00', '2026-05-01 09:00:00'),
('64', '64', '64', '75.88', 'High', 'Manual', '18.97', '15.18', '22.76', '11.38', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-04 09:00:00', '2026-05-01 09:00:00'),
('65', '65', '65', '79.05', 'High', 'Auto', '19.76', '15.81', '23.71', '11.86', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-05 09:00:00', '2026-05-01 09:00:00'),
('66', '66', '66', '82.22', 'Critical', 'Manual', '20.55', '16.44', '24.67', '12.33', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-06 09:00:00', '2026-05-01 09:00:00'),
('67', '67', '67', '85.39', 'Critical', 'Auto', '21.35', '17.08', '25.62', '12.81', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-07 09:00:00', '2026-05-01 09:00:00'),
('68', '68', '68', '88.56', 'Critical', 'Manual', '22.14', '17.71', '26.57', '13.28', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-08 09:00:00', '2026-05-01 09:00:00'),
('69', '69', '69', '91.73', 'Critical', 'Auto', '22.93', '18.35', '27.52', '13.76', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-09 09:00:00', '2026-05-01 09:00:00'),
('70', '70', '70', '94.9', 'Critical', 'Manual', '23.73', '18.98', '28.47', '14.24', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-10 09:00:00', '2026-05-01 09:00:00'),
('71', '71', '1', '98.07', 'Critical', 'Auto', '24.52', '19.61', '29.42', '14.71', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-11 09:00:00', '2026-05-01 09:00:00'),
('72', '72', '2', '25.24', 'Low', 'Manual', '6.31', '5.05', '7.57', '3.79', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-12 09:00:00', '2026-05-01 09:00:00'),
('73', '73', '3', '28.41', 'Low', 'Auto', '7.1', '5.68', '8.52', '4.26', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-13 09:00:00', '2026-05-01 09:00:00'),
('74', '74', '4', '31.58', 'Low', 'Manual', '7.89', '6.32', '9.47', '4.74', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-14 09:00:00', '2026-05-01 09:00:00'),
('75', '75', '5', '34.75', 'Low', 'Auto', '8.69', '6.95', '10.42', '5.21', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-15 09:00:00', '2026-05-01 09:00:00'),
('76', '76', '6', '37.92', 'Low', 'Manual', '9.48', '7.58', '11.38', '5.69', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-16 09:00:00', '2026-05-01 09:00:00'),
('77', '77', '7', '41.09', 'Medium', 'Auto', '10.27', '8.22', '12.33', '6.16', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-17 09:00:00', '2026-05-01 09:00:00'),
('78', '78', '8', '44.26', 'Medium', 'Manual', '11.06', '8.85', '13.28', '6.64', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-18 09:00:00', '2026-05-01 09:00:00'),
('79', '79', '9', '47.43', 'Medium', 'Auto', '11.86', '9.49', '14.23', '7.11', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-19 09:00:00', '2026-05-01 09:00:00'),
('80', '80', '10', '50.6', 'Medium', 'Manual', '12.65', '10.12', '15.18', '7.59', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-20 09:00:00', '2026-05-01 09:00:00'),
('81', '81', '11', '53.77', 'Medium', 'Auto', '13.44', '10.75', '16.13', '8.07', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-21 09:00:00', '2026-05-01 09:00:00'),
('82', '82', '12', '56.94', 'Medium', 'Manual', '14.23', '11.39', '17.08', '8.54', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-22 09:00:00', '2026-05-01 09:00:00'),
('83', '83', '13', '60.11', 'High', 'Auto', '15.03', '12.02', '18.03', '9.02', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-23 09:00:00', '2026-05-01 09:00:00'),
('84', '84', '14', '63.28', 'High', 'Manual', '15.82', '12.66', '18.98', '9.49', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-24 09:00:00', '2026-05-01 09:00:00'),
('85', '85', '15', '66.45', 'High', 'Auto', '16.61', '13.29', '19.93', '9.97', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-25 09:00:00', '2026-05-01 09:00:00'),
('86', '86', '16', '69.62', 'High', 'Manual', '17.41', '13.92', '20.89', '10.44', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-26 09:00:00', '2026-05-01 09:00:00'),
('87', '87', '17', '72.79', 'High', 'Auto', '18.2', '14.56', '21.84', '10.92', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-27 09:00:00', '2026-05-01 09:00:00'),
('88', '88', '18', '75.96', 'High', 'Manual', '18.99', '15.19', '22.79', '11.39', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-28 09:00:00', '2026-05-01 09:00:00'),
('89', '89', '19', '79.13', 'High', 'Auto', '19.78', '15.83', '23.74', '11.87', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-29 09:00:00', '2026-05-01 09:00:00'),
('90', '90', '20', '82.3', 'Critical', 'Manual', '20.57', '16.46', '24.69', '12.34', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-30 09:00:00', '2026-05-01 09:00:00'),
('91', '91', '21', '85.47', 'Critical', 'Auto', '21.37', '17.09', '25.64', '12.82', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-07-31 09:00:00', '2026-05-01 09:00:00'),
('92', '92', '22', '88.64', 'Critical', 'Manual', '22.16', '17.73', '26.59', '13.3', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-08-01 09:00:00', '2026-05-01 09:00:00'),
('93', '93', '23', '91.81', 'Critical', 'Auto', '22.95', '18.36', '27.54', '13.77', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-08-02 09:00:00', '2026-05-01 09:00:00'),
('94', '94', '24', '94.98', 'Critical', 'Manual', '23.75', '19.0', '28.49', '14.25', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-08-03 09:00:00', '2026-05-01 09:00:00'),
('95', '95', '25', '98.15', 'Critical', 'Auto', '24.54', '19.63', '29.45', '14.72', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-08-04 09:00:00', '2026-05-01 09:00:00'),
('96', '96', '26', '25.32', 'Low', 'Manual', '6.33', '5.06', '7.6', '3.8', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-08-05 09:00:00', '2026-05-01 09:00:00'),
('97', '97', '27', '28.49', 'Low', 'Auto', '7.12', '5.7', '8.55', '4.27', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-08-06 09:00:00', '2026-05-01 09:00:00'),
('98', '98', '28', '31.66', 'Low', 'Manual', '7.92', '6.33', '9.5', '4.75', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-08-07 09:00:00', '2026-05-01 09:00:00'),
('99', '99', '29', '34.83', 'Low', 'Auto', '8.71', '6.97', '10.45', '5.22', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-08-08 09:00:00', '2026-05-01 09:00:00'),
('100', '100', '30', '38.0', 'Low', 'Manual', '9.5', '7.6', '11.4', '5.7', 'v1.0', 'Calculated from fictional amount, pattern, indicator and vulnerability factors.', '1', '2026-08-09 09:00:00', '2026-05-01 09:00:00');

select * from Risk_Score

create unique index UX_Risk_Current on Risk_Score(Case_ID) where Is_Current = 1

-- 21. Alert
create table Alert
(
 Alert_ID              int           primary key,
 Case_ID               int           not null references Fraud_Case(Case_ID),
 Related_Indicator_ID  int           null references Scam_Indicator(Indicator_ID),
 Related_Account_ID    int           null references Suspect_Account(Account_ID),
 Assigned_To           int           null references Officer(Officer_ID),
 Alert_Type            varchar(22)   not null check (Alert_Type in ('High Value Fraud','Repeat Account','Pattern Match','Blacklisted Indicator','Linked Case','Victim At Risk')),
 Severity              varchar(8)    not null check (Severity in ('Low','Medium','High','Critical')),
 Title                 varchar(150)  not null,
 Message               varchar(500)  not null,
 Triggered_By          varchar(8)    not null default 'System' check (Triggered_By in ('System','Officer')),
 Status                varchar(14)   not null default 'New' check (Status in ('New','Acknowledged','Resolved','False Positive')),
 Acknowledged_At       datetime      null,
 Resolved_At           datetime      null,
 Resolution_Notes      varchar(300)  null,
 Created_At            datetime      not null default getdate(),
 Updated_At            datetime      null,
 check (Resolved_At is null or Resolved_At >= Created_At)
)

INSERT INTO Alert (Alert_ID, Case_ID, Related_Indicator_ID, Related_Account_ID, Assigned_To, Alert_Type, Severity, Title, Message, Triggered_By, Status, Acknowledged_At, Resolved_At, Resolution_Notes, Created_At, Updated_At) VALUES
('1', '1', '1', NULL, '1', 'High Value Fraud', 'Low', 'High Value Fraud alert for Case 1', 'System detected a high value fraud pattern associated with Case 1.', 'System', 'New', NULL, NULL, NULL, '2026-05-16 10:00:00', NULL),
('2', '2', NULL, NULL, '2', 'Repeat Account', 'Medium', 'Repeat Account alert for Case 2', 'System detected a repeat account pattern associated with Case 2.', 'System', 'Acknowledged', '2026-05-17 12:00:00', NULL, NULL, '2026-05-17 10:00:00', NULL),
('3', '3', '3', '3', '3', 'Pattern Match', 'High', 'Pattern Match alert for Case 3', 'System detected a pattern match pattern associated with Case 3.', 'System', 'Resolved', '2026-05-18 12:00:00', '2026-05-19 10:00:00', 'Reviewed by investigation team.', '2026-05-18 10:00:00', NULL),
('4', '4', NULL, NULL, '4', 'Blacklisted Indicator', 'Critical', 'Blacklisted Indicator alert for Case 4', 'System detected a blacklisted indicator pattern associated with Case 4.', 'Officer', 'False Positive', '2026-05-19 12:00:00', '2026-05-20 10:00:00', 'Reviewed by investigation team.', '2026-05-19 10:00:00', NULL),
('5', '5', '5', NULL, '5', 'Linked Case', 'Low', 'Linked Case alert for Case 5', 'System detected a linked case pattern associated with Case 5.', 'System', 'New', NULL, NULL, NULL, '2026-05-20 10:00:00', NULL),
('6', '6', NULL, '6', '6', 'Victim At Risk', 'Medium', 'Victim At Risk alert for Case 6', 'System detected a victim at risk pattern associated with Case 6.', 'System', 'Acknowledged', '2026-05-21 12:00:00', NULL, NULL, '2026-05-21 10:00:00', NULL),
('7', '7', '7', NULL, '7', 'High Value Fraud', 'High', 'High Value Fraud alert for Case 7', 'System detected a high value fraud pattern associated with Case 7.', 'System', 'Resolved', '2026-05-22 12:00:00', '2026-05-23 10:00:00', 'Reviewed by investigation team.', '2026-05-22 10:00:00', NULL),
('8', '8', NULL, NULL, '8', 'Repeat Account', 'Critical', 'Repeat Account alert for Case 8', 'System detected a repeat account pattern associated with Case 8.', 'Officer', 'False Positive', '2026-05-23 12:00:00', '2026-05-24 10:00:00', 'Reviewed by investigation team.', '2026-05-23 10:00:00', NULL),
('9', '9', '9', '9', '9', 'Pattern Match', 'Low', 'Pattern Match alert for Case 9', 'System detected a pattern match pattern associated with Case 9.', 'System', 'New', NULL, NULL, NULL, '2026-05-24 10:00:00', NULL),
('10', '10', NULL, NULL, '10', 'Blacklisted Indicator', 'Medium', 'Blacklisted Indicator alert for Case 10', 'System detected a blacklisted indicator pattern associated with Case 10.', 'System', 'Acknowledged', '2026-05-25 12:00:00', NULL, NULL, '2026-05-25 10:00:00', NULL),
('11', '11', '11', NULL, '11', 'Linked Case', 'High', 'Linked Case alert for Case 11', 'System detected a linked case pattern associated with Case 11.', 'System', 'Resolved', '2026-05-26 12:00:00', '2026-05-27 10:00:00', 'Reviewed by investigation team.', '2026-05-26 10:00:00', NULL),
('12', '12', NULL, '12', '12', 'Victim At Risk', 'Critical', 'Victim At Risk alert for Case 12', 'System detected a victim at risk pattern associated with Case 12.', 'Officer', 'False Positive', '2026-05-27 12:00:00', '2026-05-28 10:00:00', 'Reviewed by investigation team.', '2026-05-27 10:00:00', NULL),
('13', '13', '13', NULL, '13', 'High Value Fraud', 'Low', 'High Value Fraud alert for Case 13', 'System detected a high value fraud pattern associated with Case 13.', 'System', 'New', NULL, NULL, NULL, '2026-05-28 10:00:00', NULL),
('14', '14', NULL, NULL, '14', 'Repeat Account', 'Medium', 'Repeat Account alert for Case 14', 'System detected a repeat account pattern associated with Case 14.', 'System', 'Acknowledged', '2026-05-29 12:00:00', NULL, NULL, '2026-05-29 10:00:00', NULL),
('15', '15', '15', '15', '15', 'Pattern Match', 'High', 'Pattern Match alert for Case 15', 'System detected a pattern match pattern associated with Case 15.', 'System', 'Resolved', '2026-05-30 12:00:00', '2026-05-31 10:00:00', 'Reviewed by investigation team.', '2026-05-30 10:00:00', NULL),
('16', '16', NULL, NULL, '16', 'Blacklisted Indicator', 'Critical', 'Blacklisted Indicator alert for Case 16', 'System detected a blacklisted indicator pattern associated with Case 16.', 'Officer', 'False Positive', '2026-05-31 12:00:00', '2026-06-01 10:00:00', 'Reviewed by investigation team.', '2026-05-31 10:00:00', NULL),
('17', '17', '17', NULL, '17', 'Linked Case', 'Low', 'Linked Case alert for Case 17', 'System detected a linked case pattern associated with Case 17.', 'System', 'New', NULL, NULL, NULL, '2026-06-01 10:00:00', NULL),
('18', '18', NULL, '18', '18', 'Victim At Risk', 'Medium', 'Victim At Risk alert for Case 18', 'System detected a victim at risk pattern associated with Case 18.', 'System', 'Acknowledged', '2026-06-02 12:00:00', NULL, NULL, '2026-06-02 10:00:00', NULL),
('19', '19', '19', NULL, '19', 'High Value Fraud', 'High', 'High Value Fraud alert for Case 19', 'System detected a high value fraud pattern associated with Case 19.', 'System', 'Resolved', '2026-06-03 12:00:00', '2026-06-04 10:00:00', 'Reviewed by investigation team.', '2026-06-03 10:00:00', NULL),
('20', '20', NULL, NULL, '20', 'Repeat Account', 'Critical', 'Repeat Account alert for Case 20', 'System detected a repeat account pattern associated with Case 20.', 'Officer', 'False Positive', '2026-06-04 12:00:00', '2026-06-05 10:00:00', 'Reviewed by investigation team.', '2026-06-04 10:00:00', NULL),
('21', '21', '21', '21', '21', 'Pattern Match', 'Low', 'Pattern Match alert for Case 21', 'System detected a pattern match pattern associated with Case 21.', 'System', 'New', NULL, NULL, NULL, '2026-06-05 10:00:00', NULL),
('22', '22', NULL, NULL, '22', 'Blacklisted Indicator', 'Medium', 'Blacklisted Indicator alert for Case 22', 'System detected a blacklisted indicator pattern associated with Case 22.', 'System', 'Acknowledged', '2026-06-06 12:00:00', NULL, NULL, '2026-06-06 10:00:00', NULL),
('23', '23', '23', NULL, '23', 'Linked Case', 'High', 'Linked Case alert for Case 23', 'System detected a linked case pattern associated with Case 23.', 'System', 'Resolved', '2026-06-07 12:00:00', '2026-06-08 10:00:00', 'Reviewed by investigation team.', '2026-06-07 10:00:00', NULL),
('24', '24', NULL, '24', '24', 'Victim At Risk', 'Critical', 'Victim At Risk alert for Case 24', 'System detected a victim at risk pattern associated with Case 24.', 'Officer', 'False Positive', '2026-06-08 12:00:00', '2026-06-09 10:00:00', 'Reviewed by investigation team.', '2026-06-08 10:00:00', NULL),
('25', '25', '25', NULL, '25', 'High Value Fraud', 'Low', 'High Value Fraud alert for Case 25', 'System detected a high value fraud pattern associated with Case 25.', 'System', 'New', NULL, NULL, NULL, '2026-06-09 10:00:00', NULL),
('26', '26', NULL, NULL, '26', 'Repeat Account', 'Medium', 'Repeat Account alert for Case 26', 'System detected a repeat account pattern associated with Case 26.', 'System', 'Acknowledged', '2026-06-10 12:00:00', NULL, NULL, '2026-06-10 10:00:00', NULL),
('27', '27', '27', '27', '27', 'Pattern Match', 'High', 'Pattern Match alert for Case 27', 'System detected a pattern match pattern associated with Case 27.', 'System', 'Resolved', '2026-06-11 12:00:00', '2026-06-12 10:00:00', 'Reviewed by investigation team.', '2026-06-11 10:00:00', NULL),
('28', '28', NULL, NULL, '28', 'Blacklisted Indicator', 'Critical', 'Blacklisted Indicator alert for Case 28', 'System detected a blacklisted indicator pattern associated with Case 28.', 'Officer', 'False Positive', '2026-06-12 12:00:00', '2026-06-13 10:00:00', 'Reviewed by investigation team.', '2026-06-12 10:00:00', NULL),
('29', '29', '29', NULL, '29', 'Linked Case', 'Low', 'Linked Case alert for Case 29', 'System detected a linked case pattern associated with Case 29.', 'System', 'New', NULL, NULL, NULL, '2026-06-13 10:00:00', NULL),
('30', '30', NULL, '30', '30', 'Victim At Risk', 'Medium', 'Victim At Risk alert for Case 30', 'System detected a victim at risk pattern associated with Case 30.', 'System', 'Acknowledged', '2026-06-14 12:00:00', NULL, NULL, '2026-06-14 10:00:00', NULL),
('31', '31', '31', NULL, '31', 'High Value Fraud', 'High', 'High Value Fraud alert for Case 31', 'System detected a high value fraud pattern associated with Case 31.', 'System', 'Resolved', '2026-06-15 12:00:00', '2026-06-16 10:00:00', 'Reviewed by investigation team.', '2026-06-15 10:00:00', NULL),
('32', '32', NULL, NULL, '32', 'Repeat Account', 'Critical', 'Repeat Account alert for Case 32', 'System detected a repeat account pattern associated with Case 32.', 'Officer', 'False Positive', '2026-06-16 12:00:00', '2026-06-17 10:00:00', 'Reviewed by investigation team.', '2026-06-16 10:00:00', NULL),
('33', '33', '33', '33', '33', 'Pattern Match', 'Low', 'Pattern Match alert for Case 33', 'System detected a pattern match pattern associated with Case 33.', 'System', 'New', NULL, NULL, NULL, '2026-06-17 10:00:00', NULL),
('34', '34', NULL, NULL, '34', 'Blacklisted Indicator', 'Medium', 'Blacklisted Indicator alert for Case 34', 'System detected a blacklisted indicator pattern associated with Case 34.', 'System', 'Acknowledged', '2026-06-18 12:00:00', NULL, NULL, '2026-06-18 10:00:00', NULL),
('35', '35', '35', NULL, '35', 'Linked Case', 'High', 'Linked Case alert for Case 35', 'System detected a linked case pattern associated with Case 35.', 'System', 'Resolved', '2026-06-19 12:00:00', '2026-06-20 10:00:00', 'Reviewed by investigation team.', '2026-06-19 10:00:00', NULL),
('36', '36', NULL, '36', '36', 'Victim At Risk', 'Critical', 'Victim At Risk alert for Case 36', 'System detected a victim at risk pattern associated with Case 36.', 'Officer', 'False Positive', '2026-06-20 12:00:00', '2026-06-21 10:00:00', 'Reviewed by investigation team.', '2026-06-20 10:00:00', NULL),
('37', '37', '37', NULL, '37', 'High Value Fraud', 'Low', 'High Value Fraud alert for Case 37', 'System detected a high value fraud pattern associated with Case 37.', 'System', 'New', NULL, NULL, NULL, '2026-06-21 10:00:00', NULL),
('38', '38', NULL, NULL, '38', 'Repeat Account', 'Medium', 'Repeat Account alert for Case 38', 'System detected a repeat account pattern associated with Case 38.', 'System', 'Acknowledged', '2026-06-22 12:00:00', NULL, NULL, '2026-06-22 10:00:00', NULL),
('39', '39', '39', '39', '39', 'Pattern Match', 'High', 'Pattern Match alert for Case 39', 'System detected a pattern match pattern associated with Case 39.', 'System', 'Resolved', '2026-06-23 12:00:00', '2026-06-24 10:00:00', 'Reviewed by investigation team.', '2026-06-23 10:00:00', NULL),
('40', '40', NULL, NULL, '40', 'Blacklisted Indicator', 'Critical', 'Blacklisted Indicator alert for Case 40', 'System detected a blacklisted indicator pattern associated with Case 40.', 'Officer', 'False Positive', '2026-06-24 12:00:00', '2026-06-25 10:00:00', 'Reviewed by investigation team.', '2026-06-24 10:00:00', NULL),
('41', '41', '41', NULL, '41', 'Linked Case', 'Low', 'Linked Case alert for Case 41', 'System detected a linked case pattern associated with Case 41.', 'System', 'New', NULL, NULL, NULL, '2026-06-25 10:00:00', NULL),
('42', '42', NULL, '42', '42', 'Victim At Risk', 'Medium', 'Victim At Risk alert for Case 42', 'System detected a victim at risk pattern associated with Case 42.', 'System', 'Acknowledged', '2026-06-26 12:00:00', NULL, NULL, '2026-06-26 10:00:00', NULL),
('43', '43', '43', NULL, '43', 'High Value Fraud', 'High', 'High Value Fraud alert for Case 43', 'System detected a high value fraud pattern associated with Case 43.', 'System', 'Resolved', '2026-06-27 12:00:00', '2026-06-28 10:00:00', 'Reviewed by investigation team.', '2026-06-27 10:00:00', NULL),
('44', '44', NULL, NULL, '44', 'Repeat Account', 'Critical', 'Repeat Account alert for Case 44', 'System detected a repeat account pattern associated with Case 44.', 'Officer', 'False Positive', '2026-06-28 12:00:00', '2026-06-29 10:00:00', 'Reviewed by investigation team.', '2026-06-28 10:00:00', NULL),
('45', '45', '45', '45', '45', 'Pattern Match', 'Low', 'Pattern Match alert for Case 45', 'System detected a pattern match pattern associated with Case 45.', 'System', 'New', NULL, NULL, NULL, '2026-06-29 10:00:00', NULL),
('46', '46', NULL, NULL, '46', 'Blacklisted Indicator', 'Medium', 'Blacklisted Indicator alert for Case 46', 'System detected a blacklisted indicator pattern associated with Case 46.', 'System', 'Acknowledged', '2026-06-30 12:00:00', NULL, NULL, '2026-06-30 10:00:00', NULL),
('47', '47', '47', NULL, '47', 'Linked Case', 'High', 'Linked Case alert for Case 47', 'System detected a linked case pattern associated with Case 47.', 'System', 'Resolved', '2026-07-01 12:00:00', '2026-07-02 10:00:00', 'Reviewed by investigation team.', '2026-07-01 10:00:00', NULL),
('48', '48', NULL, '48', '48', 'Victim At Risk', 'Critical', 'Victim At Risk alert for Case 48', 'System detected a victim at risk pattern associated with Case 48.', 'Officer', 'False Positive', '2026-07-02 12:00:00', '2026-07-03 10:00:00', 'Reviewed by investigation team.', '2026-07-02 10:00:00', NULL),
('49', '49', '49', NULL, '49', 'High Value Fraud', 'Low', 'High Value Fraud alert for Case 49', 'System detected a high value fraud pattern associated with Case 49.', 'System', 'New', NULL, NULL, NULL, '2026-07-03 10:00:00', NULL),
('50', '50', NULL, NULL, '50', 'Repeat Account', 'Medium', 'Repeat Account alert for Case 50', 'System detected a repeat account pattern associated with Case 50.', 'System', 'Acknowledged', '2026-07-04 12:00:00', NULL, NULL, '2026-07-04 10:00:00', NULL),
('51', '51', '51', '51', '51', 'Pattern Match', 'High', 'Pattern Match alert for Case 51', 'System detected a pattern match pattern associated with Case 51.', 'System', 'Resolved', '2026-07-05 12:00:00', '2026-07-06 10:00:00', 'Reviewed by investigation team.', '2026-07-05 10:00:00', NULL),
('52', '52', NULL, NULL, '52', 'Blacklisted Indicator', 'Critical', 'Blacklisted Indicator alert for Case 52', 'System detected a blacklisted indicator pattern associated with Case 52.', 'Officer', 'False Positive', '2026-07-06 12:00:00', '2026-07-07 10:00:00', 'Reviewed by investigation team.', '2026-07-06 10:00:00', NULL),
('53', '53', '53', NULL, '53', 'Linked Case', 'Low', 'Linked Case alert for Case 53', 'System detected a linked case pattern associated with Case 53.', 'System', 'New', NULL, NULL, NULL, '2026-07-07 10:00:00', NULL),
('54', '54', NULL, '54', '54', 'Victim At Risk', 'Medium', 'Victim At Risk alert for Case 54', 'System detected a victim at risk pattern associated with Case 54.', 'System', 'Acknowledged', '2026-07-08 12:00:00', NULL, NULL, '2026-07-08 10:00:00', NULL),
('55', '55', '55', NULL, '55', 'High Value Fraud', 'High', 'High Value Fraud alert for Case 55', 'System detected a high value fraud pattern associated with Case 55.', 'System', 'Resolved', '2026-07-09 12:00:00', '2026-07-10 10:00:00', 'Reviewed by investigation team.', '2026-07-09 10:00:00', NULL),
('56', '56', NULL, NULL, '56', 'Repeat Account', 'Critical', 'Repeat Account alert for Case 56', 'System detected a repeat account pattern associated with Case 56.', 'Officer', 'False Positive', '2026-07-10 12:00:00', '2026-07-11 10:00:00', 'Reviewed by investigation team.', '2026-07-10 10:00:00', NULL),
('57', '57', '57', '57', '57', 'Pattern Match', 'Low', 'Pattern Match alert for Case 57', 'System detected a pattern match pattern associated with Case 57.', 'System', 'New', NULL, NULL, NULL, '2026-07-11 10:00:00', NULL),
('58', '58', NULL, NULL, '58', 'Blacklisted Indicator', 'Medium', 'Blacklisted Indicator alert for Case 58', 'System detected a blacklisted indicator pattern associated with Case 58.', 'System', 'Acknowledged', '2026-07-12 12:00:00', NULL, NULL, '2026-07-12 10:00:00', NULL),
('59', '59', '59', NULL, '59', 'Linked Case', 'High', 'Linked Case alert for Case 59', 'System detected a linked case pattern associated with Case 59.', 'System', 'Resolved', '2026-07-13 12:00:00', '2026-07-14 10:00:00', 'Reviewed by investigation team.', '2026-07-13 10:00:00', NULL),
('60', '60', NULL, '60', '60', 'Victim At Risk', 'Critical', 'Victim At Risk alert for Case 60', 'System detected a victim at risk pattern associated with Case 60.', 'Officer', 'False Positive', '2026-07-14 12:00:00', '2026-07-15 10:00:00', 'Reviewed by investigation team.', '2026-07-14 10:00:00', NULL),
('61', '61', '61', NULL, '61', 'High Value Fraud', 'Low', 'High Value Fraud alert for Case 61', 'System detected a high value fraud pattern associated with Case 61.', 'System', 'New', NULL, NULL, NULL, '2026-07-15 10:00:00', NULL),
('62', '62', NULL, NULL, '62', 'Repeat Account', 'Medium', 'Repeat Account alert for Case 62', 'System detected a repeat account pattern associated with Case 62.', 'System', 'Acknowledged', '2026-07-16 12:00:00', NULL, NULL, '2026-07-16 10:00:00', NULL),
('63', '63', '63', '63', '63', 'Pattern Match', 'High', 'Pattern Match alert for Case 63', 'System detected a pattern match pattern associated with Case 63.', 'System', 'Resolved', '2026-07-17 12:00:00', '2026-07-18 10:00:00', 'Reviewed by investigation team.', '2026-07-17 10:00:00', NULL),
('64', '64', NULL, NULL, '64', 'Blacklisted Indicator', 'Critical', 'Blacklisted Indicator alert for Case 64', 'System detected a blacklisted indicator pattern associated with Case 64.', 'Officer', 'False Positive', '2026-07-18 12:00:00', '2026-07-19 10:00:00', 'Reviewed by investigation team.', '2026-07-18 10:00:00', NULL),
('65', '65', '65', NULL, '65', 'Linked Case', 'Low', 'Linked Case alert for Case 65', 'System detected a linked case pattern associated with Case 65.', 'System', 'New', NULL, NULL, NULL, '2026-07-19 10:00:00', NULL),
('66', '66', NULL, '66', '66', 'Victim At Risk', 'Medium', 'Victim At Risk alert for Case 66', 'System detected a victim at risk pattern associated with Case 66.', 'System', 'Acknowledged', '2026-07-20 12:00:00', NULL, NULL, '2026-07-20 10:00:00', NULL),
('67', '67', '67', NULL, '67', 'High Value Fraud', 'High', 'High Value Fraud alert for Case 67', 'System detected a high value fraud pattern associated with Case 67.', 'System', 'Resolved', '2026-07-21 12:00:00', '2026-07-22 10:00:00', 'Reviewed by investigation team.', '2026-07-21 10:00:00', NULL),
('68', '68', NULL, NULL, '68', 'Repeat Account', 'Critical', 'Repeat Account alert for Case 68', 'System detected a repeat account pattern associated with Case 68.', 'Officer', 'False Positive', '2026-07-22 12:00:00', '2026-07-23 10:00:00', 'Reviewed by investigation team.', '2026-07-22 10:00:00', NULL),
('69', '69', '69', '69', '69', 'Pattern Match', 'Low', 'Pattern Match alert for Case 69', 'System detected a pattern match pattern associated with Case 69.', 'System', 'New', NULL, NULL, NULL, '2026-07-23 10:00:00', NULL),
('70', '70', NULL, NULL, '70', 'Blacklisted Indicator', 'Medium', 'Blacklisted Indicator alert for Case 70', 'System detected a blacklisted indicator pattern associated with Case 70.', 'System', 'Acknowledged', '2026-07-24 12:00:00', NULL, NULL, '2026-07-24 10:00:00', NULL),
('71', '71', '71', NULL, '1', 'Linked Case', 'High', 'Linked Case alert for Case 71', 'System detected a linked case pattern associated with Case 71.', 'System', 'Resolved', '2026-07-25 12:00:00', '2026-07-26 10:00:00', 'Reviewed by investigation team.', '2026-07-25 10:00:00', NULL),
('72', '72', NULL, '72', '2', 'Victim At Risk', 'Critical', 'Victim At Risk alert for Case 72', 'System detected a victim at risk pattern associated with Case 72.', 'Officer', 'False Positive', '2026-07-26 12:00:00', '2026-07-27 10:00:00', 'Reviewed by investigation team.', '2026-07-26 10:00:00', NULL),
('73', '73', '73', NULL, '3', 'High Value Fraud', 'Low', 'High Value Fraud alert for Case 73', 'System detected a high value fraud pattern associated with Case 73.', 'System', 'New', NULL, NULL, NULL, '2026-07-27 10:00:00', NULL),
('74', '74', NULL, NULL, '4', 'Repeat Account', 'Medium', 'Repeat Account alert for Case 74', 'System detected a repeat account pattern associated with Case 74.', 'System', 'Acknowledged', '2026-07-28 12:00:00', NULL, NULL, '2026-07-28 10:00:00', NULL),
('75', '75', '75', '75', '5', 'Pattern Match', 'High', 'Pattern Match alert for Case 75', 'System detected a pattern match pattern associated with Case 75.', 'System', 'Resolved', '2026-07-29 12:00:00', '2026-07-30 10:00:00', 'Reviewed by investigation team.', '2026-07-29 10:00:00', NULL),
('76', '76', NULL, NULL, '6', 'Blacklisted Indicator', 'Critical', 'Blacklisted Indicator alert for Case 76', 'System detected a blacklisted indicator pattern associated with Case 76.', 'Officer', 'False Positive', '2026-07-30 12:00:00', '2026-07-31 10:00:00', 'Reviewed by investigation team.', '2026-07-30 10:00:00', NULL),
('77', '77', '77', NULL, '7', 'Linked Case', 'Low', 'Linked Case alert for Case 77', 'System detected a linked case pattern associated with Case 77.', 'System', 'New', NULL, NULL, NULL, '2026-07-31 10:00:00', NULL),
('78', '78', NULL, '78', '8', 'Victim At Risk', 'Medium', 'Victim At Risk alert for Case 78', 'System detected a victim at risk pattern associated with Case 78.', 'System', 'Acknowledged', '2026-08-01 12:00:00', NULL, NULL, '2026-08-01 10:00:00', NULL),
('79', '79', '79', NULL, '9', 'High Value Fraud', 'High', 'High Value Fraud alert for Case 79', 'System detected a high value fraud pattern associated with Case 79.', 'System', 'Resolved', '2026-08-02 12:00:00', '2026-08-03 10:00:00', 'Reviewed by investigation team.', '2026-08-02 10:00:00', NULL),
('80', '80', NULL, NULL, '10', 'Repeat Account', 'Critical', 'Repeat Account alert for Case 80', 'System detected a repeat account pattern associated with Case 80.', 'Officer', 'False Positive', '2026-08-03 12:00:00', '2026-08-04 10:00:00', 'Reviewed by investigation team.', '2026-08-03 10:00:00', NULL),
('81', '81', '81', '81', '11', 'Pattern Match', 'Low', 'Pattern Match alert for Case 81', 'System detected a pattern match pattern associated with Case 81.', 'System', 'New', NULL, NULL, NULL, '2026-08-04 10:00:00', NULL),
('82', '82', NULL, NULL, '12', 'Blacklisted Indicator', 'Medium', 'Blacklisted Indicator alert for Case 82', 'System detected a blacklisted indicator pattern associated with Case 82.', 'System', 'Acknowledged', '2026-08-05 12:00:00', NULL, NULL, '2026-08-05 10:00:00', NULL),
('83', '83', '83', NULL, '13', 'Linked Case', 'High', 'Linked Case alert for Case 83', 'System detected a linked case pattern associated with Case 83.', 'System', 'Resolved', '2026-08-06 12:00:00', '2026-08-07 10:00:00', 'Reviewed by investigation team.', '2026-08-06 10:00:00', NULL),
('84', '84', NULL, '84', '14', 'Victim At Risk', 'Critical', 'Victim At Risk alert for Case 84', 'System detected a victim at risk pattern associated with Case 84.', 'Officer', 'False Positive', '2026-08-07 12:00:00', '2026-08-08 10:00:00', 'Reviewed by investigation team.', '2026-08-07 10:00:00', NULL),
('85', '85', '85', NULL, '15', 'High Value Fraud', 'Low', 'High Value Fraud alert for Case 85', 'System detected a high value fraud pattern associated with Case 85.', 'System', 'New', NULL, NULL, NULL, '2026-08-08 10:00:00', NULL);


select * from Alert

-- 22. Case_Timeline
create table Case_Timeline
(
 Timeline_ID           int            primary key,
 Case_ID               int            not null references Fraud_Case(Case_ID),
 Performed_By          int            null references Officer(Officer_ID),
 Old_Status_ID         int            null references Case_Status(Status_ID),
 New_Status_ID         int            null references Case_Status(Status_ID),
 Related_Evidence_ID   int            null references Digital_Evidence(Evidence_ID),
 Related_Alert_ID      int            null references Alert(Alert_ID),
 Event_Type            varchar(18)    not null check (Event_Type in ('Case Registered','Status Change','Evidence Added','Account Frozen','Suspect Identified','Victim Contacted','Recovery','Note')),
 Event_Title           varchar(150)   not null,
 Event_Description     varchar(1000)  null,
 Event_Date            datetime       not null default getdate(),
 Source                varchar(8)     not null default 'Manual' check (Source in ('Manual','System','API')),
 Is_Visible_To_Victim  bit            not null default 0,
 Remarks               varchar(300)   null,
 Created_At            datetime       not null default getdate(),
 check (Event_Type <> 'Status Change' or New_Status_ID is not null)
)

INSERT INTO Case_Timeline (Timeline_ID, Case_ID, Performed_By, Old_Status_ID, New_Status_ID, Related_Evidence_ID, Related_Alert_ID, Event_Type, Event_Title, Event_Description, Event_Date, Source, Is_Visible_To_Victim, Remarks, Created_At) VALUES
('1', '1', '1', NULL, NULL, NULL, NULL, 'Case Registered', 'Case Registered for Case 1', 'Timeline event recorded for fictional case 1.', '2026-06-02 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-06-02 09:00:00'),
('2', '2', '2', '2', '3', NULL, NULL, 'Status Change', 'Status Change for Case 2', 'Timeline event recorded for fictional case 2.', '2026-06-03 09:00:00', 'System', '0', 'Timeline remarks.', '2026-06-03 09:00:00'),
('3', '3', '3', NULL, NULL, '3', NULL, 'Evidence Added', 'Evidence Added for Case 3', 'Timeline event recorded for fictional case 3.', '2026-06-04 09:00:00', 'API', '0', 'Timeline remarks.', '2026-06-04 09:00:00'),
('4', '4', '4', NULL, NULL, NULL, NULL, 'Account Frozen', 'Account Frozen for Case 4', 'Timeline event recorded for fictional case 4.', '2026-06-05 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-06-05 09:00:00'),
('5', '5', '5', NULL, NULL, NULL, '5', 'Suspect Identified', 'Suspect Identified for Case 5', 'Timeline event recorded for fictional case 5.', '2026-06-06 09:00:00', 'System', '0', 'Timeline remarks.', '2026-06-06 09:00:00'),
('6', '6', '6', NULL, NULL, NULL, NULL, 'Victim Contacted', 'Victim Contacted for Case 6', 'Timeline event recorded for fictional case 6.', '2026-06-07 09:00:00', 'API', '0', 'Timeline remarks.', '2026-06-07 09:00:00'),
('7', '7', '7', NULL, NULL, NULL, NULL, 'Recovery', 'Recovery for Case 7', 'Timeline event recorded for fictional case 7.', '2026-06-08 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-06-08 09:00:00'),
('8', '8', '8', NULL, NULL, NULL, NULL, 'Note', 'Note for Case 8', 'Timeline event recorded for fictional case 8.', '2026-06-09 09:00:00', 'System', '0', 'Timeline remarks.', '2026-06-09 09:00:00'),
('9', '9', '9', NULL, NULL, NULL, NULL, 'Case Registered', 'Case Registered for Case 9', 'Timeline event recorded for fictional case 9.', '2026-06-10 09:00:00', 'API', '1', 'Timeline remarks.', '2026-06-10 09:00:00'),
('10', '10', '10', '10', '11', NULL, '10', 'Status Change', 'Status Change for Case 10', 'Timeline event recorded for fictional case 10.', '2026-06-11 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-06-11 09:00:00'),
('11', '11', '11', NULL, NULL, '11', NULL, 'Evidence Added', 'Evidence Added for Case 11', 'Timeline event recorded for fictional case 11.', '2026-06-12 09:00:00', 'System', '0', 'Timeline remarks.', '2026-06-12 09:00:00'),
('12', '12', '12', NULL, NULL, NULL, NULL, 'Account Frozen', 'Account Frozen for Case 12', 'Timeline event recorded for fictional case 12.', '2026-06-13 09:00:00', 'API', '0', 'Timeline remarks.', '2026-06-13 09:00:00'),
('13', '13', '13', NULL, NULL, NULL, NULL, 'Suspect Identified', 'Suspect Identified for Case 13', 'Timeline event recorded for fictional case 13.', '2026-06-14 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-06-14 09:00:00'),
('14', '14', '14', NULL, NULL, NULL, NULL, 'Victim Contacted', 'Victim Contacted for Case 14', 'Timeline event recorded for fictional case 14.', '2026-06-15 09:00:00', 'System', '0', 'Timeline remarks.', '2026-06-15 09:00:00'),
('15', '15', '15', NULL, NULL, NULL, '15', 'Recovery', 'Recovery for Case 15', 'Timeline event recorded for fictional case 15.', '2026-06-16 09:00:00', 'API', '0', 'Timeline remarks.', '2026-06-16 09:00:00'),
('16', '16', '16', NULL, NULL, NULL, NULL, 'Note', 'Note for Case 16', 'Timeline event recorded for fictional case 16.', '2026-06-17 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-06-17 09:00:00'),
('17', '17', '17', NULL, NULL, NULL, NULL, 'Case Registered', 'Case Registered for Case 17', 'Timeline event recorded for fictional case 17.', '2026-06-18 09:00:00', 'System', '0', 'Timeline remarks.', '2026-06-18 09:00:00'),
('18', '18', '18', '18', '19', NULL, NULL, 'Status Change', 'Status Change for Case 18', 'Timeline event recorded for fictional case 18.', '2026-06-19 09:00:00', 'API', '1', 'Timeline remarks.', '2026-06-19 09:00:00'),
('19', '19', '19', NULL, NULL, '19', NULL, 'Evidence Added', 'Evidence Added for Case 19', 'Timeline event recorded for fictional case 19.', '2026-06-20 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-06-20 09:00:00'),
('20', '20', '20', NULL, NULL, NULL, '20', 'Account Frozen', 'Account Frozen for Case 20', 'Timeline event recorded for fictional case 20.', '2026-06-21 09:00:00', 'System', '0', 'Timeline remarks.', '2026-06-21 09:00:00'),
('21', '21', '21', NULL, NULL, NULL, NULL, 'Suspect Identified', 'Suspect Identified for Case 21', 'Timeline event recorded for fictional case 21.', '2026-06-22 09:00:00', 'API', '0', 'Timeline remarks.', '2026-06-22 09:00:00'),
('22', '22', '22', NULL, NULL, NULL, NULL, 'Victim Contacted', 'Victim Contacted for Case 22', 'Timeline event recorded for fictional case 22.', '2026-06-23 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-06-23 09:00:00'),
('23', '23', '23', NULL, NULL, NULL, NULL, 'Recovery', 'Recovery for Case 23', 'Timeline event recorded for fictional case 23.', '2026-06-24 09:00:00', 'System', '0', 'Timeline remarks.', '2026-06-24 09:00:00'),
('24', '24', '24', NULL, NULL, NULL, NULL, 'Note', 'Note for Case 24', 'Timeline event recorded for fictional case 24.', '2026-06-25 09:00:00', 'API', '0', 'Timeline remarks.', '2026-06-25 09:00:00'),
('25', '25', '25', NULL, NULL, NULL, '25', 'Case Registered', 'Case Registered for Case 25', 'Timeline event recorded for fictional case 25.', '2026-06-26 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-06-26 09:00:00'),
('26', '26', '26', '26', '27', NULL, NULL, 'Status Change', 'Status Change for Case 26', 'Timeline event recorded for fictional case 26.', '2026-06-27 09:00:00', 'System', '0', 'Timeline remarks.', '2026-06-27 09:00:00'),
('27', '27', '27', NULL, NULL, '27', NULL, 'Evidence Added', 'Evidence Added for Case 27', 'Timeline event recorded for fictional case 27.', '2026-06-28 09:00:00', 'API', '1', 'Timeline remarks.', '2026-06-28 09:00:00'),
('28', '28', '28', NULL, NULL, NULL, NULL, 'Account Frozen', 'Account Frozen for Case 28', 'Timeline event recorded for fictional case 28.', '2026-06-29 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-06-29 09:00:00'),
('29', '29', '29', NULL, NULL, NULL, NULL, 'Suspect Identified', 'Suspect Identified for Case 29', 'Timeline event recorded for fictional case 29.', '2026-06-30 09:00:00', 'System', '0', 'Timeline remarks.', '2026-06-30 09:00:00'),
('30', '30', '30', NULL, NULL, NULL, '30', 'Victim Contacted', 'Victim Contacted for Case 30', 'Timeline event recorded for fictional case 30.', '2026-07-01 09:00:00', 'API', '0', 'Timeline remarks.', '2026-07-01 09:00:00'),
('31', '31', '31', NULL, NULL, NULL, NULL, 'Recovery', 'Recovery for Case 31', 'Timeline event recorded for fictional case 31.', '2026-07-02 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-07-02 09:00:00'),
('32', '32', '32', NULL, NULL, NULL, NULL, 'Note', 'Note for Case 32', 'Timeline event recorded for fictional case 32.', '2026-07-03 09:00:00', 'System', '0', 'Timeline remarks.', '2026-07-03 09:00:00'),
('33', '33', '33', NULL, NULL, NULL, NULL, 'Case Registered', 'Case Registered for Case 33', 'Timeline event recorded for fictional case 33.', '2026-07-04 09:00:00', 'API', '0', 'Timeline remarks.', '2026-07-04 09:00:00'),
('34', '34', '34', '34', '35', NULL, NULL, 'Status Change', 'Status Change for Case 34', 'Timeline event recorded for fictional case 34.', '2026-07-05 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-07-05 09:00:00'),
('35', '35', '35', NULL, NULL, '35', '35', 'Evidence Added', 'Evidence Added for Case 35', 'Timeline event recorded for fictional case 35.', '2026-07-06 09:00:00', 'System', '0', 'Timeline remarks.', '2026-07-06 09:00:00'),
('36', '36', '36', NULL, NULL, NULL, NULL, 'Account Frozen', 'Account Frozen for Case 36', 'Timeline event recorded for fictional case 36.', '2026-07-07 09:00:00', 'API', '1', 'Timeline remarks.', '2026-07-07 09:00:00'),
('37', '37', '37', NULL, NULL, NULL, NULL, 'Suspect Identified', 'Suspect Identified for Case 37', 'Timeline event recorded for fictional case 37.', '2026-07-08 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-07-08 09:00:00'),
('38', '38', '38', NULL, NULL, NULL, NULL, 'Victim Contacted', 'Victim Contacted for Case 38', 'Timeline event recorded for fictional case 38.', '2026-07-09 09:00:00', 'System', '0', 'Timeline remarks.', '2026-07-09 09:00:00'),
('39', '39', '39', NULL, NULL, NULL, NULL, 'Recovery', 'Recovery for Case 39', 'Timeline event recorded for fictional case 39.', '2026-07-10 09:00:00', 'API', '0', 'Timeline remarks.', '2026-07-10 09:00:00'),
('40', '40', '40', NULL, NULL, NULL, '40', 'Note', 'Note for Case 40', 'Timeline event recorded for fictional case 40.', '2026-07-11 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-07-11 09:00:00'),
('41', '41', '41', NULL, NULL, NULL, NULL, 'Case Registered', 'Case Registered for Case 41', 'Timeline event recorded for fictional case 41.', '2026-07-12 09:00:00', 'System', '0', 'Timeline remarks.', '2026-07-12 09:00:00'),
('42', '42', '42', '42', '43', NULL, NULL, 'Status Change', 'Status Change for Case 42', 'Timeline event recorded for fictional case 42.', '2026-07-13 09:00:00', 'API', '0', 'Timeline remarks.', '2026-07-13 09:00:00'),
('43', '43', '43', NULL, NULL, '43', NULL, 'Evidence Added', 'Evidence Added for Case 43', 'Timeline event recorded for fictional case 43.', '2026-07-14 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-07-14 09:00:00'),
('44', '44', '44', NULL, NULL, NULL, NULL, 'Account Frozen', 'Account Frozen for Case 44', 'Timeline event recorded for fictional case 44.', '2026-07-15 09:00:00', 'System', '0', 'Timeline remarks.', '2026-07-15 09:00:00'),
('45', '45', '45', NULL, NULL, NULL, '45', 'Suspect Identified', 'Suspect Identified for Case 45', 'Timeline event recorded for fictional case 45.', '2026-07-16 09:00:00', 'API', '1', 'Timeline remarks.', '2026-07-16 09:00:00'),
('46', '46', '46', NULL, NULL, NULL, NULL, 'Victim Contacted', 'Victim Contacted for Case 46', 'Timeline event recorded for fictional case 46.', '2026-07-17 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-07-17 09:00:00'),
('47', '47', '47', NULL, NULL, NULL, NULL, 'Recovery', 'Recovery for Case 47', 'Timeline event recorded for fictional case 47.', '2026-07-18 09:00:00', 'System', '0', 'Timeline remarks.', '2026-07-18 09:00:00'),
('48', '48', '48', NULL, NULL, NULL, NULL, 'Note', 'Note for Case 48', 'Timeline event recorded for fictional case 48.', '2026-07-19 09:00:00', 'API', '0', 'Timeline remarks.', '2026-07-19 09:00:00'),
('49', '49', '49', NULL, NULL, NULL, NULL, 'Case Registered', 'Case Registered for Case 49', 'Timeline event recorded for fictional case 49.', '2026-07-20 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-07-20 09:00:00'),
('50', '50', '50', '50', '51', NULL, '50', 'Status Change', 'Status Change for Case 50', 'Timeline event recorded for fictional case 50.', '2026-07-21 09:00:00', 'System', '0', 'Timeline remarks.', '2026-07-21 09:00:00'),
('51', '51', '51', NULL, NULL, '51', NULL, 'Evidence Added', 'Evidence Added for Case 51', 'Timeline event recorded for fictional case 51.', '2026-07-22 09:00:00', 'API', '0', 'Timeline remarks.', '2026-07-22 09:00:00'),
('52', '52', '52', NULL, NULL, NULL, NULL, 'Account Frozen', 'Account Frozen for Case 52', 'Timeline event recorded for fictional case 52.', '2026-07-23 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-07-23 09:00:00'),
('53', '53', '53', NULL, NULL, NULL, NULL, 'Suspect Identified', 'Suspect Identified for Case 53', 'Timeline event recorded for fictional case 53.', '2026-07-24 09:00:00', 'System', '0', 'Timeline remarks.', '2026-07-24 09:00:00'),
('54', '54', '54', NULL, NULL, NULL, NULL, 'Victim Contacted', 'Victim Contacted for Case 54', 'Timeline event recorded for fictional case 54.', '2026-07-25 09:00:00', 'API', '1', 'Timeline remarks.', '2026-07-25 09:00:00'),
('55', '55', '55', NULL, NULL, NULL, '55', 'Recovery', 'Recovery for Case 55', 'Timeline event recorded for fictional case 55.', '2026-07-26 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-07-26 09:00:00'),
('56', '56', '56', NULL, NULL, NULL, NULL, 'Note', 'Note for Case 56', 'Timeline event recorded for fictional case 56.', '2026-07-27 09:00:00', 'System', '0', 'Timeline remarks.', '2026-07-27 09:00:00'),
('57', '57', '57', NULL, NULL, NULL, NULL, 'Case Registered', 'Case Registered for Case 57', 'Timeline event recorded for fictional case 57.', '2026-07-28 09:00:00', 'API', '0', 'Timeline remarks.', '2026-07-28 09:00:00'),
('58', '58', '58', '58', '59', NULL, NULL, 'Status Change', 'Status Change for Case 58', 'Timeline event recorded for fictional case 58.', '2026-07-29 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-07-29 09:00:00'),
('59', '59', '59', NULL, NULL, '59', NULL, 'Evidence Added', 'Evidence Added for Case 59', 'Timeline event recorded for fictional case 59.', '2026-07-30 09:00:00', 'System', '0', 'Timeline remarks.', '2026-07-30 09:00:00'),
('60', '60', '60', NULL, NULL, NULL, '60', 'Account Frozen', 'Account Frozen for Case 60', 'Timeline event recorded for fictional case 60.', '2026-07-31 09:00:00', 'API', '0', 'Timeline remarks.', '2026-07-31 09:00:00'),
('61', '61', '61', NULL, NULL, NULL, NULL, 'Suspect Identified', 'Suspect Identified for Case 61', 'Timeline event recorded for fictional case 61.', '2026-08-01 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-08-01 09:00:00'),
('62', '62', '62', NULL, NULL, NULL, NULL, 'Victim Contacted', 'Victim Contacted for Case 62', 'Timeline event recorded for fictional case 62.', '2026-08-02 09:00:00', 'System', '0', 'Timeline remarks.', '2026-08-02 09:00:00'),
('63', '63', '63', NULL, NULL, NULL, NULL, 'Recovery', 'Recovery for Case 63', 'Timeline event recorded for fictional case 63.', '2026-08-03 09:00:00', 'API', '1', 'Timeline remarks.', '2026-08-03 09:00:00'),
('64', '64', '64', NULL, NULL, NULL, NULL, 'Note', 'Note for Case 64', 'Timeline event recorded for fictional case 64.', '2026-08-04 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-08-04 09:00:00'),
('65', '65', '65', NULL, NULL, NULL, '65', 'Case Registered', 'Case Registered for Case 65', 'Timeline event recorded for fictional case 65.', '2026-08-05 09:00:00', 'System', '0', 'Timeline remarks.', '2026-08-05 09:00:00'),
('66', '66', '66', '6', '7', NULL, NULL, 'Status Change', 'Status Change for Case 66', 'Timeline event recorded for fictional case 66.', '2026-08-06 09:00:00', 'API', '0', 'Timeline remarks.', '2026-08-06 09:00:00'),
('67', '67', '67', NULL, NULL, '67', NULL, 'Evidence Added', 'Evidence Added for Case 67', 'Timeline event recorded for fictional case 67.', '2026-08-07 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-08-07 09:00:00'),
('68', '68', '68', NULL, NULL, NULL, NULL, 'Account Frozen', 'Account Frozen for Case 68', 'Timeline event recorded for fictional case 68.', '2026-08-08 09:00:00', 'System', '0', 'Timeline remarks.', '2026-08-08 09:00:00'),
('69', '69', '69', NULL, NULL, NULL, NULL, 'Suspect Identified', 'Suspect Identified for Case 69', 'Timeline event recorded for fictional case 69.', '2026-08-09 09:00:00', 'API', '0', 'Timeline remarks.', '2026-08-09 09:00:00'),
('70', '70', '70', NULL, NULL, NULL, '70', 'Victim Contacted', 'Victim Contacted for Case 70', 'Timeline event recorded for fictional case 70.', '2026-08-10 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-08-10 09:00:00'),
('71', '71', '1', NULL, NULL, NULL, NULL, 'Recovery', 'Recovery for Case 71', 'Timeline event recorded for fictional case 71.', '2026-08-11 09:00:00', 'System', '0', 'Timeline remarks.', '2026-08-11 09:00:00'),
('72', '72', '2', NULL, NULL, NULL, NULL, 'Note', 'Note for Case 72', 'Timeline event recorded for fictional case 72.', '2026-08-12 09:00:00', 'API', '1', 'Timeline remarks.', '2026-08-12 09:00:00'),
('73', '73', '3', NULL, NULL, NULL, NULL, 'Case Registered', 'Case Registered for Case 73', 'Timeline event recorded for fictional case 73.', '2026-08-13 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-08-13 09:00:00'),
('74', '74', '4', '14', '15', NULL, NULL, 'Status Change', 'Status Change for Case 74', 'Timeline event recorded for fictional case 74.', '2026-08-14 09:00:00', 'System', '0', 'Timeline remarks.', '2026-08-14 09:00:00'),
('75', '75', '5', NULL, NULL, '75', '75', 'Evidence Added', 'Evidence Added for Case 75', 'Timeline event recorded for fictional case 75.', '2026-08-15 09:00:00', 'API', '0', 'Timeline remarks.', '2026-08-15 09:00:00'),
('76', '76', '6', NULL, NULL, NULL, NULL, 'Account Frozen', 'Account Frozen for Case 76', 'Timeline event recorded for fictional case 76.', '2026-08-16 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-08-16 09:00:00'),
('77', '77', '7', NULL, NULL, NULL, NULL, 'Suspect Identified', 'Suspect Identified for Case 77', 'Timeline event recorded for fictional case 77.', '2026-08-17 09:00:00', 'System', '0', 'Timeline remarks.', '2026-08-17 09:00:00'),
('78', '78', '8', NULL, NULL, NULL, NULL, 'Victim Contacted', 'Victim Contacted for Case 78', 'Timeline event recorded for fictional case 78.', '2026-08-18 09:00:00', 'API', '0', 'Timeline remarks.', '2026-08-18 09:00:00'),
('79', '79', '9', NULL, NULL, NULL, NULL, 'Recovery', 'Recovery for Case 79', 'Timeline event recorded for fictional case 79.', '2026-08-19 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-08-19 09:00:00'),
('80', '80', '10', NULL, NULL, NULL, '80', 'Note', 'Note for Case 80', 'Timeline event recorded for fictional case 80.', '2026-08-20 09:00:00', 'System', '0', 'Timeline remarks.', '2026-08-20 09:00:00'),
('81', '81', '11', NULL, NULL, NULL, NULL, 'Case Registered', 'Case Registered for Case 81', 'Timeline event recorded for fictional case 81.', '2026-08-21 09:00:00', 'API', '1', 'Timeline remarks.', '2026-08-21 09:00:00'),
('82', '82', '12', '22', '23', NULL, NULL, 'Status Change', 'Status Change for Case 82', 'Timeline event recorded for fictional case 82.', '2026-08-22 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-08-22 09:00:00'),
('83', '83', '13', NULL, NULL, '83', NULL, 'Evidence Added', 'Evidence Added for Case 83', 'Timeline event recorded for fictional case 83.', '2026-08-23 09:00:00', 'System', '0', 'Timeline remarks.', '2026-08-23 09:00:00'),
('84', '84', '14', NULL, NULL, NULL, NULL, 'Account Frozen', 'Account Frozen for Case 84', 'Timeline event recorded for fictional case 84.', '2026-08-24 09:00:00', 'API', '0', 'Timeline remarks.', '2026-08-24 09:00:00'),
('85', '85', '15', NULL, NULL, NULL, '85', 'Suspect Identified', 'Suspect Identified for Case 85', 'Timeline event recorded for fictional case 85.', '2026-08-25 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-08-25 09:00:00'),
('86', '86', '16', NULL, NULL, NULL, NULL, 'Victim Contacted', 'Victim Contacted for Case 86', 'Timeline event recorded for fictional case 86.', '2026-08-26 09:00:00', 'System', '0', 'Timeline remarks.', '2026-08-26 09:00:00'),
('87', '87', '17', NULL, NULL, NULL, NULL, 'Recovery', 'Recovery for Case 87', 'Timeline event recorded for fictional case 87.', '2026-08-27 09:00:00', 'API', '0', 'Timeline remarks.', '2026-08-27 09:00:00'),
('88', '88', '18', NULL, NULL, NULL, NULL, 'Note', 'Note for Case 88', 'Timeline event recorded for fictional case 88.', '2026-08-28 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-08-28 09:00:00'),
('89', '89', '19', NULL, NULL, NULL, NULL, 'Case Registered', 'Case Registered for Case 89', 'Timeline event recorded for fictional case 89.', '2026-08-29 09:00:00', 'System', '0', 'Timeline remarks.', '2026-08-29 09:00:00'),
('90', '90', '20', '30', '31', NULL, '5', 'Status Change', 'Status Change for Case 90', 'Timeline event recorded for fictional case 90.', '2026-08-30 09:00:00', 'API', '1', 'Timeline remarks.', '2026-08-30 09:00:00'),
('91', '91', '21', NULL, NULL, '91', NULL, 'Evidence Added', 'Evidence Added for Case 91', 'Timeline event recorded for fictional case 91.', '2026-08-31 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-08-31 09:00:00'),
('92', '92', '22', NULL, NULL, NULL, NULL, 'Account Frozen', 'Account Frozen for Case 92', 'Timeline event recorded for fictional case 92.', '2026-09-01 09:00:00', 'System', '0', 'Timeline remarks.', '2026-09-01 09:00:00'),
('93', '93', '23', NULL, NULL, NULL, NULL, 'Suspect Identified', 'Suspect Identified for Case 93', 'Timeline event recorded for fictional case 93.', '2026-09-02 09:00:00', 'API', '0', 'Timeline remarks.', '2026-09-02 09:00:00'),
('94', '94', '24', NULL, NULL, NULL, NULL, 'Victim Contacted', 'Victim Contacted for Case 94', 'Timeline event recorded for fictional case 94.', '2026-09-03 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-09-03 09:00:00'),
('95', '95', '25', NULL, NULL, NULL, '10', 'Recovery', 'Recovery for Case 95', 'Timeline event recorded for fictional case 95.', '2026-09-04 09:00:00', 'System', '0', 'Timeline remarks.', '2026-09-04 09:00:00'),
('96', '96', '26', NULL, NULL, NULL, NULL, 'Note', 'Note for Case 96', 'Timeline event recorded for fictional case 96.', '2026-09-05 09:00:00', 'API', '0', 'Timeline remarks.', '2026-09-05 09:00:00'),
('97', '97', '27', NULL, NULL, NULL, NULL, 'Case Registered', 'Case Registered for Case 97', 'Timeline event recorded for fictional case 97.', '2026-09-06 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-09-06 09:00:00'),
('98', '98', '28', '38', '39', NULL, NULL, 'Status Change', 'Status Change for Case 98', 'Timeline event recorded for fictional case 98.', '2026-09-07 09:00:00', 'System', '0', 'Timeline remarks.', '2026-09-07 09:00:00'),
('99', '99', '29', NULL, NULL, '99', NULL, 'Evidence Added', 'Evidence Added for Case 99', 'Timeline event recorded for fictional case 99.', '2026-09-08 09:00:00', 'API', '1', 'Timeline remarks.', '2026-09-08 09:00:00'),
('100', '100', '30', NULL, NULL, NULL, '15', 'Account Frozen', 'Account Frozen for Case 100', 'Timeline event recorded for fictional case 100.', '2026-09-09 09:00:00', 'Manual', '0', 'Timeline remarks.', '2026-09-09 09:00:00');

select * from Case_Timeline

-- 23. Case_Relation
create table Case_Relation
(
 Relation_ID          int           primary key,
 Case_A_ID            int           not null references Fraud_Case(Case_ID),
 Case_B_ID            int           not null references Fraud_Case(Case_ID),
 Common_Indicator_ID  int           null references Scam_Indicator(Indicator_ID),
 Common_Account_ID    int           null references Suspect_Account(Account_ID),
 Detected_By_Officer  int           null references Officer(Officer_ID),
 Verified_By          int           null references Officer(Officer_ID),
 Relation_Type        varchar(15)   not null check (Relation_Type in ('Same Indicator','Same Account','Same Scammer','Same Method','Same Gang')),
 Similarity_Score     decimal(5,2)  not null default 0 check (Similarity_Score between 0 and 100),
 Detection_Method     varchar(8)    not null default 'Auto' check (Detection_Method in ('Auto','Manual')),
 Is_Verified          bit           not null default 0,
 Verified_At          datetime      null,
 Remarks              varchar(300)  null,
 Detected_At          datetime      not null default getdate(),
 Created_At           datetime      not null default getdate(),
 check (Case_A_ID < Case_B_ID),
 unique (Case_A_ID, Case_B_ID, Relation_Type)
)

INSERT INTO Case_Relation (Relation_ID, Case_A_ID, Case_B_ID, Common_Indicator_ID, Common_Account_ID, Detected_By_Officer, Verified_By, Relation_Type, Similarity_Score, Detection_Method, Is_Verified, Verified_At, Remarks, Detected_At, Created_At) VALUES
('1', '1', '2', '1', NULL, '1', NULL, 'Same Indicator', '56', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-06-16 09:00:00', '2026-06-16 09:00:00'),
('2', '2', '3', NULL, '2', '2', NULL, 'Same Account', '57', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-06-17 09:00:00', '2026-06-17 09:00:00'),
('3', '3', '4', NULL, NULL, '3', '4', 'Same Scammer', '58', 'Auto', '1', '2026-06-19 09:00:00', 'Related cases share fictional intelligence.', '2026-06-18 09:00:00', '2026-06-18 09:00:00'),
('4', '4', '5', NULL, NULL, '4', NULL, 'Same Method', '59', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-06-19 09:00:00', '2026-06-19 09:00:00'),
('5', '5', '6', NULL, NULL, '5', NULL, 'Same Gang', '60', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-06-20 09:00:00', '2026-06-20 09:00:00'),
('6', '6', '7', '6', NULL, '6', '7', 'Same Indicator', '61', 'Manual', '1', '2026-06-22 09:00:00', 'Related cases share fictional intelligence.', '2026-06-21 09:00:00', '2026-06-21 09:00:00'),
('7', '7', '8', NULL, '7', '7', NULL, 'Same Account', '62', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-06-22 09:00:00', '2026-06-22 09:00:00'),
('8', '8', '9', NULL, NULL, '8', NULL, 'Same Scammer', '63', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-06-23 09:00:00', '2026-06-23 09:00:00'),
('9', '9', '10', NULL, NULL, '9', '10', 'Same Method', '64', 'Auto', '1', '2026-06-25 09:00:00', 'Related cases share fictional intelligence.', '2026-06-24 09:00:00', '2026-06-24 09:00:00'),
('10', '10', '11', NULL, NULL, '10', NULL, 'Same Gang', '65', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-06-25 09:00:00', '2026-06-25 09:00:00'),
('11', '11', '12', '11', NULL, '11', NULL, 'Same Indicator', '66', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-06-26 09:00:00', '2026-06-26 09:00:00'),
('12', '12', '13', NULL, '12', '12', '13', 'Same Account', '67', 'Manual', '1', '2026-06-28 09:00:00', 'Related cases share fictional intelligence.', '2026-06-27 09:00:00', '2026-06-27 09:00:00'),
('13', '13', '14', NULL, NULL, '13', NULL, 'Same Scammer', '68', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-06-28 09:00:00', '2026-06-28 09:00:00'),
('14', '14', '15', NULL, NULL, '14', NULL, 'Same Method', '69', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-06-29 09:00:00', '2026-06-29 09:00:00'),
('15', '15', '16', NULL, NULL, '15', '16', 'Same Gang', '70', 'Auto', '1', '2026-07-01 09:00:00', 'Related cases share fictional intelligence.', '2026-06-30 09:00:00', '2026-06-30 09:00:00'),
('16', '16', '17', '16', NULL, '16', NULL, 'Same Indicator', '71', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-07-01 09:00:00', '2026-07-01 09:00:00'),
('17', '17', '18', NULL, '17', '17', NULL, 'Same Account', '72', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-07-02 09:00:00', '2026-07-02 09:00:00'),
('18', '18', '19', NULL, NULL, '18', '19', 'Same Scammer', '73', 'Manual', '1', '2026-07-04 09:00:00', 'Related cases share fictional intelligence.', '2026-07-03 09:00:00', '2026-07-03 09:00:00'),
('19', '19', '20', NULL, NULL, '19', NULL, 'Same Method', '74', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-07-04 09:00:00', '2026-07-04 09:00:00'),
('20', '20', '21', NULL, NULL, '20', NULL, 'Same Gang', '75', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-07-05 09:00:00', '2026-07-05 09:00:00'),
('21', '21', '22', '21', NULL, '21', '22', 'Same Indicator', '76', 'Auto', '1', '2026-07-07 09:00:00', 'Related cases share fictional intelligence.', '2026-07-06 09:00:00', '2026-07-06 09:00:00'),
('22', '22', '23', NULL, '22', '22', NULL, 'Same Account', '77', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-07-07 09:00:00', '2026-07-07 09:00:00'),
('23', '23', '24', NULL, NULL, '23', NULL, 'Same Scammer', '78', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-07-08 09:00:00', '2026-07-08 09:00:00'),
('24', '24', '25', NULL, NULL, '24', '25', 'Same Method', '79', 'Manual', '1', '2026-07-10 09:00:00', 'Related cases share fictional intelligence.', '2026-07-09 09:00:00', '2026-07-09 09:00:00'),
('25', '25', '26', NULL, NULL, '25', NULL, 'Same Gang', '80', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-07-10 09:00:00', '2026-07-10 09:00:00'),
('26', '26', '27', '26', NULL, '26', NULL, 'Same Indicator', '81', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-07-11 09:00:00', '2026-07-11 09:00:00'),
('27', '27', '28', NULL, '27', '27', '28', 'Same Account', '82', 'Auto', '1', '2026-07-13 09:00:00', 'Related cases share fictional intelligence.', '2026-07-12 09:00:00', '2026-07-12 09:00:00'),
('28', '28', '29', NULL, NULL, '28', NULL, 'Same Scammer', '83', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-07-13 09:00:00', '2026-07-13 09:00:00'),
('29', '29', '30', NULL, NULL, '29', NULL, 'Same Method', '84', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-07-14 09:00:00', '2026-07-14 09:00:00'),
('30', '30', '31', NULL, NULL, '30', '31', 'Same Gang', '85', 'Manual', '1', '2026-07-16 09:00:00', 'Related cases share fictional intelligence.', '2026-07-15 09:00:00', '2026-07-15 09:00:00'),
('31', '31', '32', '31', NULL, '31', NULL, 'Same Indicator', '86', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-07-16 09:00:00', '2026-07-16 09:00:00'),
('32', '32', '33', NULL, '32', '32', NULL, 'Same Account', '87', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-07-17 09:00:00', '2026-07-17 09:00:00'),
('33', '33', '34', NULL, NULL, '33', '34', 'Same Scammer', '88', 'Auto', '1', '2026-07-19 09:00:00', 'Related cases share fictional intelligence.', '2026-07-18 09:00:00', '2026-07-18 09:00:00'),
('34', '34', '35', NULL, NULL, '34', NULL, 'Same Method', '89', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-07-19 09:00:00', '2026-07-19 09:00:00'),
('35', '35', '36', NULL, NULL, '35', NULL, 'Same Gang', '90', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-07-20 09:00:00', '2026-07-20 09:00:00'),
('36', '36', '37', '36', NULL, '36', '37', 'Same Indicator', '91', 'Manual', '1', '2026-07-22 09:00:00', 'Related cases share fictional intelligence.', '2026-07-21 09:00:00', '2026-07-21 09:00:00'),
('37', '37', '38', NULL, '37', '37', NULL, 'Same Account', '92', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-07-22 09:00:00', '2026-07-22 09:00:00'),
('38', '38', '39', NULL, NULL, '38', NULL, 'Same Scammer', '93', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-07-23 09:00:00', '2026-07-23 09:00:00'),
('39', '39', '40', NULL, NULL, '39', '40', 'Same Method', '94', 'Auto', '1', '2026-07-25 09:00:00', 'Related cases share fictional intelligence.', '2026-07-24 09:00:00', '2026-07-24 09:00:00'),
('40', '40', '41', NULL, NULL, '40', NULL, 'Same Gang', '95', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-07-25 09:00:00', '2026-07-25 09:00:00'),
('41', '41', '42', '41', NULL, '41', NULL, 'Same Indicator', '96', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-07-26 09:00:00', '2026-07-26 09:00:00'),
('42', '42', '43', NULL, '42', '42', '43', 'Same Account', '97', 'Manual', '1', '2026-07-28 09:00:00', 'Related cases share fictional intelligence.', '2026-07-27 09:00:00', '2026-07-27 09:00:00'),
('43', '43', '44', NULL, NULL, '43', NULL, 'Same Scammer', '98', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-07-28 09:00:00', '2026-07-28 09:00:00'),
('44', '44', '45', NULL, NULL, '44', NULL, 'Same Method', '99', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-07-29 09:00:00', '2026-07-29 09:00:00'),
('45', '45', '46', NULL, NULL, '45', '46', 'Same Gang', '100', 'Auto', '1', '2026-07-31 09:00:00', 'Related cases share fictional intelligence.', '2026-07-30 09:00:00', '2026-07-30 09:00:00'),
('46', '46', '47', '46', NULL, '46', NULL, 'Same Indicator', '55', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-07-31 09:00:00', '2026-07-31 09:00:00'),
('47', '47', '48', NULL, '47', '47', NULL, 'Same Account', '56', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-08-01 09:00:00', '2026-08-01 09:00:00'),
('48', '48', '49', NULL, NULL, '48', '49', 'Same Scammer', '57', 'Manual', '1', '2026-08-03 09:00:00', 'Related cases share fictional intelligence.', '2026-08-02 09:00:00', '2026-08-02 09:00:00'),
('49', '49', '50', NULL, NULL, '49', NULL, 'Same Method', '58', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-08-03 09:00:00', '2026-08-03 09:00:00'),
('50', '50', '51', NULL, NULL, '50', NULL, 'Same Gang', '59', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-08-04 09:00:00', '2026-08-04 09:00:00'),
('51', '51', '52', '51', NULL, '51', '52', 'Same Indicator', '60', 'Auto', '1', '2026-08-06 09:00:00', 'Related cases share fictional intelligence.', '2026-08-05 09:00:00', '2026-08-05 09:00:00'),
('52', '52', '53', NULL, '52', '52', NULL, 'Same Account', '61', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-08-06 09:00:00', '2026-08-06 09:00:00'),
('53', '53', '54', NULL, NULL, '53', NULL, 'Same Scammer', '62', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-08-07 09:00:00', '2026-08-07 09:00:00'),
('54', '54', '55', NULL, NULL, '54', '55', 'Same Method', '63', 'Manual', '1', '2026-08-09 09:00:00', 'Related cases share fictional intelligence.', '2026-08-08 09:00:00', '2026-08-08 09:00:00'),
('55', '55', '56', NULL, NULL, '55', NULL, 'Same Gang', '64', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-08-09 09:00:00', '2026-08-09 09:00:00'),
('56', '56', '57', '56', NULL, '56', NULL, 'Same Indicator', '65', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-08-10 09:00:00', '2026-08-10 09:00:00'),
('57', '57', '58', NULL, '57', '57', '58', 'Same Account', '66', 'Auto', '1', '2026-08-12 09:00:00', 'Related cases share fictional intelligence.', '2026-08-11 09:00:00', '2026-08-11 09:00:00'),
('58', '58', '59', NULL, NULL, '58', NULL, 'Same Scammer', '67', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-08-12 09:00:00', '2026-08-12 09:00:00'),
('59', '59', '60', NULL, NULL, '59', NULL, 'Same Method', '68', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-08-13 09:00:00', '2026-08-13 09:00:00'),
('60', '60', '61', NULL, NULL, '60', '61', 'Same Gang', '69', 'Manual', '1', '2026-08-15 09:00:00', 'Related cases share fictional intelligence.', '2026-08-14 09:00:00', '2026-08-14 09:00:00'),
('61', '61', '62', '61', NULL, '61', NULL, 'Same Indicator', '70', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-08-15 09:00:00', '2026-08-15 09:00:00'),
('62', '62', '63', NULL, '62', '62', NULL, 'Same Account', '71', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-08-16 09:00:00', '2026-08-16 09:00:00'),
('63', '63', '64', NULL, NULL, '63', '64', 'Same Scammer', '72', 'Auto', '1', '2026-08-18 09:00:00', 'Related cases share fictional intelligence.', '2026-08-17 09:00:00', '2026-08-17 09:00:00'),
('64', '64', '65', NULL, NULL, '64', NULL, 'Same Method', '73', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-08-18 09:00:00', '2026-08-18 09:00:00'),
('65', '65', '66', NULL, NULL, '65', NULL, 'Same Gang', '74', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-08-19 09:00:00', '2026-08-19 09:00:00'),
('66', '66', '67', '66', NULL, '66', '67', 'Same Indicator', '75', 'Manual', '1', '2026-08-21 09:00:00', 'Related cases share fictional intelligence.', '2026-08-20 09:00:00', '2026-08-20 09:00:00'),
('67', '67', '68', NULL, '67', '67', NULL, 'Same Account', '76', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-08-21 09:00:00', '2026-08-21 09:00:00'),
('68', '68', '69', NULL, NULL, '68', NULL, 'Same Scammer', '77', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-08-22 09:00:00', '2026-08-22 09:00:00'),
('69', '69', '70', NULL, NULL, '69', '70', 'Same Method', '78', 'Auto', '1', '2026-08-24 09:00:00', 'Related cases share fictional intelligence.', '2026-08-23 09:00:00', '2026-08-23 09:00:00'),
('70', '70', '71', NULL, NULL, '70', NULL, 'Same Gang', '79', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-08-24 09:00:00', '2026-08-24 09:00:00'),
('71', '71', '72', '71', NULL, '1', NULL, 'Same Indicator', '80', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-08-25 09:00:00', '2026-08-25 09:00:00'),
('72', '72', '73', NULL, '72', '2', '3', 'Same Account', '81', 'Manual', '1', '2026-08-27 09:00:00', 'Related cases share fictional intelligence.', '2026-08-26 09:00:00', '2026-08-26 09:00:00'),
('73', '73', '74', NULL, NULL, '3', NULL, 'Same Scammer', '82', 'Auto', '0', NULL, 'Related cases share fictional intelligence.', '2026-08-27 09:00:00', '2026-08-27 09:00:00'),
('74', '74', '75', NULL, NULL, '4', NULL, 'Same Method', '83', 'Manual', '0', NULL, 'Related cases share fictional intelligence.', '2026-08-28 09:00:00', '2026-08-28 09:00:00'),
('75', '75', '76', NULL, NULL, '5', '6', 'Same Gang', '84', 'Auto', '1', '2026-08-30 09:00:00', 'Related cases share fictional intelligence.', '2026-08-29 09:00:00', '2026-08-29 09:00:00');

select * from Case_Relation

-- 24. Transaction
create table [Transaction]
(
 Transaction_ID        int            primary key,
 Case_ID               int            not null references Fraud_Case(Case_ID),
 Payment_Method_ID     int            not null references Payment_Method(Payment_Method_ID),
 To_Account_ID         int            not null references Suspect_Account(Account_ID),
 Reference_No          varchar(40)    not null,
 Amount                decimal(14,2)  not null check (Amount > 0),
 Currency              char(3)        not null default 'INR',
 Transaction_Date      datetime       not null,
 Transaction_Type      varchar(18)    not null default 'Victim Transfer' check (Transaction_Type in ('Victim Transfer','Mule Transfer','Cash Withdrawal','Crypto Conversion')),
 Status                varchar(10)    not null default 'Success' check (Status in ('Success','Failed','Reversed','On Hold')),
 Source_Bank           varchar(80)    null,
 Source_Account_Last4  char(4)        null check (Source_Account_Last4 not like '%[^0-9]%'),
 IP_Address            varchar(45)    null,
 Device_Info           varchar(150)   null,
 Frozen_On             datetime       null,
 Description           varchar(300)   null,
 Created_At            datetime       not null default getdate(),
 unique (Payment_Method_ID, Reference_No)
)

INSERT INTO [Transaction] (Transaction_ID, Case_ID, Payment_Method_ID, To_Account_ID, Reference_No, Amount, Currency, Transaction_Date, Transaction_Type, Status, Source_Bank, Source_Account_Last4, IP_Address, Device_Info, Frozen_On, Description, Created_At) VALUES
('1', '1', '1', '1', 'TXN-2026-00000001', '1612.75', 'INR', '2026-02-02 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0001', '192.0.2.2', 'Fictional Device 001', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('2', '2', '2', '2', 'TXN-2026-00000002', '2025.5', 'INR', '2026-02-03 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0002', '192.0.2.3', 'Fictional Device 002', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('3', '3', '3', '3', 'TXN-2026-00000003', '2438.25', 'INR', '2026-02-04 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0003', '192.0.2.4', 'Fictional Device 003', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('4', '4', '4', '4', 'TXN-2026-00000004', '2851.0', 'INR', '2026-02-05 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0004', '192.0.2.5', 'Fictional Device 004', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('5', '5', '5', '5', 'TXN-2026-00000005', '3263.75', 'INR', '2026-02-06 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0005', '192.0.2.6', 'Fictional Device 005', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('6', '6', '6', '6', 'TXN-2026-00000006', '3676.5', 'INR', '2026-02-07 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0006', '192.0.2.7', 'Fictional Device 006', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('7', '7', '7', '7', 'TXN-2026-00000007', '4089.25', 'INR', '2026-02-08 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0007', '192.0.2.8', 'Fictional Device 007', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('8', '8', '8', '8', 'TXN-2026-00000008', '4502.0', 'INR', '2026-02-09 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0008', '192.0.2.9', 'Fictional Device 008', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('9', '9', '9', '9', 'TXN-2026-00000009', '4914.75', 'INR', '2026-02-10 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0009', '192.0.2.10', 'Fictional Device 009', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('10', '10', '10', '10', 'TXN-2026-00000010', '5327.5', 'INR', '2026-02-11 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0010', '192.0.2.11', 'Fictional Device 010', '2026-02-12 12:00:00', 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('11', '11', '11', '11', 'TXN-2026-00000011', '5740.25', 'INR', '2026-02-12 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0011', '192.0.2.12', 'Fictional Device 011', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('12', '12', '12', '12', 'TXN-2026-00000012', '6153.0', 'INR', '2026-02-13 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0012', '192.0.2.13', 'Fictional Device 012', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('13', '13', '13', '13', 'TXN-2026-00000013', '6565.75', 'INR', '2026-02-14 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0013', '192.0.2.14', 'Fictional Device 013', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('14', '14', '14', '14', 'TXN-2026-00000014', '6978.5', 'INR', '2026-02-15 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0014', '192.0.2.15', 'Fictional Device 014', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('15', '15', '15', '15', 'TXN-2026-00000015', '7391.25', 'INR', '2026-02-16 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0015', '192.0.2.16', 'Fictional Device 015', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('16', '16', '16', '16', 'TXN-2026-00000016', '7804.0', 'INR', '2026-02-17 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0016', '192.0.2.17', 'Fictional Device 016', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('17', '17', '17', '17', 'TXN-2026-00000017', '8216.75', 'INR', '2026-02-18 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0017', '192.0.2.18', 'Fictional Device 017', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('18', '18', '18', '18', 'TXN-2026-00000018', '8629.5', 'INR', '2026-02-19 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0018', '192.0.2.19', 'Fictional Device 018', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('19', '19', '19', '19', 'TXN-2026-00000019', '9042.25', 'INR', '2026-02-20 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0019', '192.0.2.20', 'Fictional Device 019', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('20', '20', '20', '20', 'TXN-2026-00000020', '9455.0', 'INR', '2026-02-21 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0020', '192.0.2.21', 'Fictional Device 020', '2026-02-22 12:00:00', 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('21', '21', '21', '21', 'TXN-2026-00000021', '9867.75', 'INR', '2026-02-22 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0021', '192.0.2.22', 'Fictional Device 021', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('22', '22', '22', '22', 'TXN-2026-00000022', '10280.5', 'INR', '2026-02-23 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0022', '192.0.2.23', 'Fictional Device 022', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('23', '23', '23', '23', 'TXN-2026-00000023', '10693.25', 'INR', '2026-02-24 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0023', '192.0.2.24', 'Fictional Device 023', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('24', '24', '24', '24', 'TXN-2026-00000024', '11106.0', 'INR', '2026-02-25 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0024', '192.0.2.25', 'Fictional Device 024', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('25', '25', '25', '25', 'TXN-2026-00000025', '11518.75', 'INR', '2026-02-26 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0025', '192.0.2.26', 'Fictional Device 025', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('26', '26', '26', '26', 'TXN-2026-00000026', '11931.5', 'INR', '2026-02-27 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0026', '192.0.2.27', 'Fictional Device 026', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('27', '27', '27', '27', 'TXN-2026-00000027', '12344.25', 'INR', '2026-02-28 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0027', '192.0.2.28', 'Fictional Device 027', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('28', '28', '28', '28', 'TXN-2026-00000028', '12757.0', 'INR', '2026-03-01 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0028', '192.0.2.29', 'Fictional Device 028', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('29', '29', '29', '29', 'TXN-2026-00000029', '13169.75', 'INR', '2026-03-02 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0029', '192.0.2.30', 'Fictional Device 029', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('30', '30', '30', '30', 'TXN-2026-00000030', '13582.5', 'INR', '2026-03-03 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0030', '192.0.2.31', 'Fictional Device 030', '2026-03-04 12:00:00', 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('31', '31', '31', '31', 'TXN-2026-00000031', '13995.25', 'INR', '2026-03-04 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0031', '192.0.2.32', 'Fictional Device 031', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('32', '32', '32', '32', 'TXN-2026-00000032', '14408.0', 'INR', '2026-03-05 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0032', '192.0.2.33', 'Fictional Device 032', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('33', '33', '33', '33', 'TXN-2026-00000033', '14820.75', 'INR', '2026-03-06 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0033', '192.0.2.34', 'Fictional Device 033', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('34', '34', '34', '34', 'TXN-2026-00000034', '15233.5', 'INR', '2026-03-07 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0034', '192.0.2.35', 'Fictional Device 034', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('35', '35', '35', '35', 'TXN-2026-00000035', '15646.25', 'INR', '2026-03-08 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0035', '192.0.2.36', 'Fictional Device 035', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('36', '36', '36', '36', 'TXN-2026-00000036', '16059.0', 'INR', '2026-03-09 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0036', '192.0.2.37', 'Fictional Device 036', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('37', '37', '37', '37', 'TXN-2026-00000037', '16471.75', 'INR', '2026-03-10 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0037', '192.0.2.38', 'Fictional Device 037', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('38', '38', '38', '38', 'TXN-2026-00000038', '16884.5', 'INR', '2026-03-11 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0038', '192.0.2.39', 'Fictional Device 038', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('39', '39', '39', '39', 'TXN-2026-00000039', '17297.25', 'INR', '2026-03-12 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0039', '192.0.2.40', 'Fictional Device 039', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('40', '40', '40', '40', 'TXN-2026-00000040', '17710.0', 'INR', '2026-03-13 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0040', '192.0.2.41', 'Fictional Device 040', '2026-03-14 12:00:00', 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('41', '41', '41', '41', 'TXN-2026-00000041', '18122.75', 'INR', '2026-03-14 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0041', '192.0.2.42', 'Fictional Device 041', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('42', '42', '42', '42', 'TXN-2026-00000042', '18535.5', 'INR', '2026-03-15 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0042', '192.0.2.43', 'Fictional Device 042', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('43', '43', '43', '43', 'TXN-2026-00000043', '18948.25', 'INR', '2026-03-16 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0043', '192.0.2.44', 'Fictional Device 043', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('44', '44', '44', '44', 'TXN-2026-00000044', '19361.0', 'INR', '2026-03-17 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0044', '192.0.2.45', 'Fictional Device 044', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('45', '45', '45', '45', 'TXN-2026-00000045', '19773.75', 'INR', '2026-03-18 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0045', '192.0.2.46', 'Fictional Device 045', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('46', '46', '46', '46', 'TXN-2026-00000046', '20186.5', 'INR', '2026-03-19 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0046', '192.0.2.47', 'Fictional Device 046', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('47', '47', '47', '47', 'TXN-2026-00000047', '20599.25', 'INR', '2026-03-20 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0047', '192.0.2.48', 'Fictional Device 047', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('48', '48', '48', '48', 'TXN-2026-00000048', '21012.0', 'INR', '2026-03-21 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0048', '192.0.2.49', 'Fictional Device 048', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('49', '49', '49', '49', 'TXN-2026-00000049', '21424.75', 'INR', '2026-03-22 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0049', '192.0.2.50', 'Fictional Device 049', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('50', '50', '50', '50', 'TXN-2026-00000050', '21837.5', 'INR', '2026-03-23 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0050', '192.0.2.51', 'Fictional Device 050', '2026-03-24 12:00:00', 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('51', '51', '51', '51', 'TXN-2026-00000051', '22250.25', 'INR', '2026-03-24 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0051', '192.0.2.52', 'Fictional Device 051', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('52', '52', '52', '52', 'TXN-2026-00000052', '22663.0', 'INR', '2026-03-25 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0052', '192.0.2.53', 'Fictional Device 052', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('53', '53', '53', '53', 'TXN-2026-00000053', '23075.75', 'INR', '2026-03-26 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0053', '192.0.2.54', 'Fictional Device 053', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('54', '54', '54', '54', 'TXN-2026-00000054', '23488.5', 'INR', '2026-03-27 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0054', '192.0.2.55', 'Fictional Device 054', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('55', '55', '55', '55', 'TXN-2026-00000055', '23901.25', 'INR', '2026-03-28 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0055', '192.0.2.56', 'Fictional Device 055', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('56', '56', '56', '56', 'TXN-2026-00000056', '24314.0', 'INR', '2026-03-29 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0056', '192.0.2.57', 'Fictional Device 056', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('57', '57', '57', '57', 'TXN-2026-00000057', '24726.75', 'INR', '2026-03-30 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0057', '192.0.2.58', 'Fictional Device 057', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('58', '58', '58', '58', 'TXN-2026-00000058', '25139.5', 'INR', '2026-03-31 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0058', '192.0.2.59', 'Fictional Device 058', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('59', '59', '59', '59', 'TXN-2026-00000059', '25552.25', 'INR', '2026-04-01 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0059', '192.0.2.60', 'Fictional Device 059', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('60', '60', '60', '60', 'TXN-2026-00000060', '25965.0', 'INR', '2026-04-02 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0060', '192.0.2.61', 'Fictional Device 060', '2026-04-03 12:00:00', 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('61', '61', '61', '61', 'TXN-2026-00000061', '26377.75', 'INR', '2026-04-03 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0061', '192.0.2.62', 'Fictional Device 061', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('62', '62', '62', '62', 'TXN-2026-00000062', '26790.5', 'INR', '2026-04-04 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0062', '192.0.2.63', 'Fictional Device 062', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('63', '63', '63', '63', 'TXN-2026-00000063', '27203.25', 'INR', '2026-04-05 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0063', '192.0.2.64', 'Fictional Device 063', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('64', '64', '64', '64', 'TXN-2026-00000064', '27616.0', 'INR', '2026-04-06 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0064', '192.0.2.65', 'Fictional Device 064', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('65', '65', '65', '65', 'TXN-2026-00000065', '28028.75', 'INR', '2026-04-07 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0065', '192.0.2.66', 'Fictional Device 065', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('66', '66', '1', '66', 'TXN-2026-00000066', '28441.5', 'INR', '2026-04-08 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0066', '192.0.2.67', 'Fictional Device 066', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('67', '67', '2', '67', 'TXN-2026-00000067', '28854.25', 'INR', '2026-04-09 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0067', '192.0.2.68', 'Fictional Device 067', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('68', '68', '3', '68', 'TXN-2026-00000068', '29267.0', 'INR', '2026-04-10 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0068', '192.0.2.69', 'Fictional Device 068', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('69', '69', '4', '69', 'TXN-2026-00000069', '29679.75', 'INR', '2026-04-11 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0069', '192.0.2.70', 'Fictional Device 069', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('70', '70', '5', '70', 'TXN-2026-00000070', '30092.5', 'INR', '2026-04-12 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0070', '192.0.2.71', 'Fictional Device 070', '2026-04-13 12:00:00', 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('71', '71', '6', '71', 'TXN-2026-00000071', '30505.25', 'INR', '2026-04-13 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0071', '192.0.2.72', 'Fictional Device 071', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('72', '72', '7', '72', 'TXN-2026-00000072', '30918.0', 'INR', '2026-04-14 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0072', '192.0.2.73', 'Fictional Device 072', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('73', '73', '8', '73', 'TXN-2026-00000073', '31330.75', 'INR', '2026-04-15 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0073', '192.0.2.74', 'Fictional Device 073', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('74', '74', '9', '74', 'TXN-2026-00000074', '31743.5', 'INR', '2026-04-16 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0074', '192.0.2.75', 'Fictional Device 074', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('75', '75', '10', '75', 'TXN-2026-00000075', '32156.25', 'INR', '2026-04-17 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0075', '192.0.2.76', 'Fictional Device 075', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('76', '76', '11', '76', 'TXN-2026-00000076', '32569.0', 'INR', '2026-04-18 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0076', '192.0.2.77', 'Fictional Device 076', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('77', '77', '12', '77', 'TXN-2026-00000077', '32981.75', 'INR', '2026-04-19 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0077', '192.0.2.78', 'Fictional Device 077', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('78', '78', '13', '78', 'TXN-2026-00000078', '33394.5', 'INR', '2026-04-20 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0078', '192.0.2.79', 'Fictional Device 078', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('79', '79', '14', '79', 'TXN-2026-00000079', '33807.25', 'INR', '2026-04-21 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0079', '192.0.2.80', 'Fictional Device 079', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('80', '80', '15', '80', 'TXN-2026-00000080', '34220.0', 'INR', '2026-04-22 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0080', '192.0.2.81', 'Fictional Device 080', '2026-04-23 12:00:00', 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('81', '81', '16', '81', 'TXN-2026-00000081', '34632.75', 'INR', '2026-04-23 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0081', '192.0.2.82', 'Fictional Device 081', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('82', '82', '17', '82', 'TXN-2026-00000082', '35045.5', 'INR', '2026-04-24 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0082', '192.0.2.83', 'Fictional Device 082', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('83', '83', '18', '83', 'TXN-2026-00000083', '35458.25', 'INR', '2026-04-25 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0083', '192.0.2.84', 'Fictional Device 083', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('84', '84', '19', '84', 'TXN-2026-00000084', '35871.0', 'INR', '2026-04-26 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0084', '192.0.2.85', 'Fictional Device 084', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('85', '85', '20', '85', 'TXN-2026-00000085', '36283.75', 'INR', '2026-04-27 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0085', '192.0.2.86', 'Fictional Device 085', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('86', '86', '21', '86', 'TXN-2026-00000086', '36696.5', 'INR', '2026-04-28 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0086', '192.0.2.87', 'Fictional Device 086', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('87', '87', '22', '87', 'TXN-2026-00000087', '37109.25', 'INR', '2026-04-29 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0087', '192.0.2.88', 'Fictional Device 087', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('88', '88', '23', '88', 'TXN-2026-00000088', '37522.0', 'INR', '2026-04-30 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0088', '192.0.2.89', 'Fictional Device 088', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('89', '89', '24', '89', 'TXN-2026-00000089', '37934.75', 'INR', '2026-05-01 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0089', '192.0.2.90', 'Fictional Device 089', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('90', '90', '25', '90', 'TXN-2026-00000090', '38347.5', 'INR', '2026-05-02 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0090', '192.0.2.91', 'Fictional Device 090', '2026-05-03 12:00:00', 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('91', '91', '26', '1', 'TXN-2026-00000091', '38760.25', 'INR', '2026-05-03 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0091', '192.0.2.92', 'Fictional Device 091', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('92', '92', '27', '2', 'TXN-2026-00000092', '39173.0', 'INR', '2026-05-04 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0092', '192.0.2.93', 'Fictional Device 092', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('93', '93', '28', '3', 'TXN-2026-00000093', '39585.75', 'INR', '2026-05-05 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0093', '192.0.2.94', 'Fictional Device 093', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('94', '94', '29', '4', 'TXN-2026-00000094', '39998.5', 'INR', '2026-05-06 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0094', '192.0.2.95', 'Fictional Device 094', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('95', '95', '30', '5', 'TXN-2026-00000095', '40411.25', 'INR', '2026-05-07 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0095', '192.0.2.96', 'Fictional Device 095', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('96', '96', '31', '6', 'TXN-2026-00000096', '40824.0', 'INR', '2026-05-08 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0096', '192.0.2.97', 'Fictional Device 096', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('97', '97', '32', '7', 'TXN-2026-00000097', '41236.75', 'INR', '2026-05-09 12:00:00', 'Victim Transfer', 'Success', 'National Bank', '0097', '192.0.2.98', 'Fictional Device 097', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('98', '98', '33', '8', 'TXN-2026-00000098', '41649.5', 'INR', '2026-05-10 12:00:00', 'Mule Transfer', 'Failed', 'Private Bank', '0098', '192.0.2.99', 'Fictional Device 098', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('99', '99', '34', '9', 'TXN-2026-00000099', '42062.25', 'INR', '2026-05-11 12:00:00', 'Cash Withdrawal', 'Reversed', 'Digital Bank', '0099', '192.0.2.100', 'Fictional Device 099', NULL, 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00'),
('100', '100', '35', '10', 'TXN-2026-00000100', '42475.0', 'INR', '2026-05-12 12:00:00', 'Crypto Conversion', 'On Hold', 'State Bank', '0100', '192.0.2.101', 'Fictional Device 100', '2026-05-13 12:00:00', 'Fictional transaction for fraud analysis.', '2026-02-01 09:00:00');

select * from [Transaction]


-- 25. Recovery
create table Recovery
(
 Recovery_ID       int            primary key,
 Case_ID           int            not null references Fraud_Case(Case_ID),
 Transaction_ID    int            null references [Transaction](Transaction_ID),
 Approved_By       int            null references Officer(Officer_ID),
 Recovered_Amount  decimal(14,2)  not null check (Recovered_Amount > 0),
 Currency          char(3)        not null default 'INR',
 Recovery_Method   varchar(18)    not null check (Recovery_Method in ('Bank Reversal','Account Freeze','Court Order','Voluntary Return')),
 Status            varchar(10)    not null default 'Initiated' check (Status in ('Initiated','Partial','Completed','Rejected')),
 Initiated_On      date           not null default getdate(),
 Recovery_Date     date           null,
 Completed_On      date           null,
 Bank_Reference_No varchar(40)    null,
 Court_Order_No    varchar(40)    null,
 Remarks           varchar(300)   null,
 Created_At        datetime       not null default getdate(),
 Updated_At        datetime       null,
 check (Recovery_Date is null or Recovery_Date >= Initiated_On),
 check (Recovery_Method <> 'Court Order' or Court_Order_No is not null)
)

INSERT INTO Recovery (Recovery_ID, Case_ID, Transaction_ID, Approved_By, Recovered_Amount, Currency, Recovery_Method, Status, Initiated_On, Recovery_Date, Completed_On, Bank_Reference_No, Court_Order_No, Remarks, Created_At, Updated_At) VALUES
('1', '1', '1', '1', '715.5', 'INR', 'Bank Reversal', 'Initiated', '2026-07-02', NULL, NULL, 'BANK-REF-000001', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('2', '2', '2', '2', '931.0', 'INR', 'Account Freeze', 'Partial', '2026-07-03', '2026-07-08', NULL, 'BANK-REF-000002', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('3', '3', '3', '3', '1146.5', 'INR', 'Court Order', 'Completed', '2026-07-04', '2026-07-10', '2026-07-12', NULL, 'COURT-ORDER-00003', 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('4', '4', '4', '4', '1362.0', 'INR', 'Voluntary Return', 'Rejected', '2026-07-05', NULL, NULL, 'BANK-REF-000004', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('5', '5', '5', '5', '1577.5', 'INR', 'Bank Reversal', 'Initiated', '2026-07-06', NULL, NULL, 'BANK-REF-000005', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('6', '6', '6', '6', '1793.0', 'INR', 'Account Freeze', 'Partial', '2026-07-07', '2026-07-16', NULL, 'BANK-REF-000006', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('7', '7', '7', '7', '2008.5', 'INR', 'Court Order', 'Completed', '2026-07-08', '2026-07-18', '2026-07-20', NULL, 'COURT-ORDER-00007', 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('8', '8', '8', '8', '2224.0', 'INR', 'Voluntary Return', 'Rejected', '2026-07-09', NULL, NULL, 'BANK-REF-000008', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('9', '9', '9', '9', '2439.5', 'INR', 'Bank Reversal', 'Initiated', '2026-07-10', NULL, NULL, 'BANK-REF-000009', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('10', '10', '10', '10', '2655.0', 'INR', 'Account Freeze', 'Partial', '2026-07-11', '2026-07-14', NULL, 'BANK-REF-000010', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('11', '11', '11', '11', '2870.5', 'INR', 'Court Order', 'Completed', '2026-07-12', '2026-07-16', '2026-07-18', NULL, 'COURT-ORDER-00011', 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('12', '12', '12', '12', '3086.0', 'INR', 'Voluntary Return', 'Rejected', '2026-07-13', NULL, NULL, 'BANK-REF-000012', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('13', '13', '13', '13', '3301.5', 'INR', 'Bank Reversal', 'Initiated', '2026-07-14', NULL, NULL, 'BANK-REF-000013', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('14', '14', '14', '14', '3517.0', 'INR', 'Account Freeze', 'Partial', '2026-07-15', '2026-07-22', NULL, 'BANK-REF-000014', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('15', '15', '15', '15', '3732.5', 'INR', 'Court Order', 'Completed', '2026-07-16', '2026-07-24', '2026-07-26', NULL, 'COURT-ORDER-00015', 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('16', '16', '16', '16', '3948.0', 'INR', 'Voluntary Return', 'Rejected', '2026-07-17', NULL, NULL, 'BANK-REF-000016', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('17', '17', '17', '17', '4163.5', 'INR', 'Bank Reversal', 'Initiated', '2026-07-18', NULL, NULL, 'BANK-REF-000017', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('18', '18', '18', '18', '4379.0', 'INR', 'Account Freeze', 'Partial', '2026-07-19', '2026-07-30', NULL, 'BANK-REF-000018', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('19', '19', '19', '19', '4594.5', 'INR', 'Court Order', 'Completed', '2026-07-20', '2026-08-01', '2026-08-03', NULL, 'COURT-ORDER-00019', 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('20', '20', '20', '20', '4810.0', 'INR', 'Voluntary Return', 'Rejected', '2026-07-21', NULL, NULL, 'BANK-REF-000020', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('21', '21', '21', '21', '5025.5', 'INR', 'Bank Reversal', 'Initiated', '2026-07-22', NULL, NULL, 'BANK-REF-000021', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('22', '22', '22', '22', '5241.0', 'INR', 'Account Freeze', 'Partial', '2026-07-23', '2026-07-28', NULL, 'BANK-REF-000022', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('23', '23', '23', '23', '5456.5', 'INR', 'Court Order', 'Completed', '2026-07-24', '2026-07-30', '2026-08-01', NULL, 'COURT-ORDER-00023', 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('24', '24', '24', '24', '5672.0', 'INR', 'Voluntary Return', 'Rejected', '2026-07-25', NULL, NULL, 'BANK-REF-000024', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('25', '25', '25', '25', '5887.5', 'INR', 'Bank Reversal', 'Initiated', '2026-07-26', NULL, NULL, 'BANK-REF-000025', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('26', '26', '26', '26', '6103.0', 'INR', 'Account Freeze', 'Partial', '2026-07-27', '2026-08-05', NULL, 'BANK-REF-000026', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('27', '27', '27', '27', '6318.5', 'INR', 'Court Order', 'Completed', '2026-07-28', '2026-08-07', '2026-08-09', NULL, 'COURT-ORDER-00027', 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('28', '28', '28', '28', '6534.0', 'INR', 'Voluntary Return', 'Rejected', '2026-07-29', NULL, NULL, 'BANK-REF-000028', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('29', '29', '29', '29', '6749.5', 'INR', 'Bank Reversal', 'Initiated', '2026-07-30', NULL, NULL, 'BANK-REF-000029', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('30', '30', '30', '30', '6965.0', 'INR', 'Account Freeze', 'Partial', '2026-07-31', '2026-08-03', NULL, 'BANK-REF-000030', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('31', '31', '31', '31', '7180.5', 'INR', 'Court Order', 'Completed', '2026-08-01', '2026-08-05', '2026-08-07', NULL, 'COURT-ORDER-00031', 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('32', '32', '32', '32', '7396.0', 'INR', 'Voluntary Return', 'Rejected', '2026-08-02', NULL, NULL, 'BANK-REF-000032', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('33', '33', '33', '33', '7611.5', 'INR', 'Bank Reversal', 'Initiated', '2026-08-03', NULL, NULL, 'BANK-REF-000033', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('34', '34', '34', '34', '7827.0', 'INR', 'Account Freeze', 'Partial', '2026-08-04', '2026-08-11', NULL, 'BANK-REF-000034', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('35', '35', '35', '35', '8042.5', 'INR', 'Court Order', 'Completed', '2026-08-05', '2026-08-13', '2026-08-15', NULL, 'COURT-ORDER-00035', 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('36', '36', '36', '36', '8258.0', 'INR', 'Voluntary Return', 'Rejected', '2026-08-06', NULL, NULL, 'BANK-REF-000036', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('37', '37', '37', '37', '8473.5', 'INR', 'Bank Reversal', 'Initiated', '2026-08-07', NULL, NULL, 'BANK-REF-000037', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('38', '38', '38', '38', '8689.0', 'INR', 'Account Freeze', 'Partial', '2026-08-08', '2026-08-19', NULL, 'BANK-REF-000038', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('39', '39', '39', '39', '8904.5', 'INR', 'Court Order', 'Completed', '2026-08-09', '2026-08-21', '2026-08-23', NULL, 'COURT-ORDER-00039', 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('40', '40', '40', '40', '9120.0', 'INR', 'Voluntary Return', 'Rejected', '2026-08-10', NULL, NULL, 'BANK-REF-000040', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('41', '41', '41', '41', '9335.5', 'INR', 'Bank Reversal', 'Initiated', '2026-08-11', NULL, NULL, 'BANK-REF-000041', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('42', '42', '42', '42', '9551.0', 'INR', 'Account Freeze', 'Partial', '2026-08-12', '2026-08-17', NULL, 'BANK-REF-000042', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('43', '43', '43', '43', '9766.5', 'INR', 'Court Order', 'Completed', '2026-08-13', '2026-08-19', '2026-08-21', NULL, 'COURT-ORDER-00043', 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('44', '44', '44', '44', '9982.0', 'INR', 'Voluntary Return', 'Rejected', '2026-08-14', NULL, NULL, 'BANK-REF-000044', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('45', '45', '45', '45', '10197.5', 'INR', 'Bank Reversal', 'Initiated', '2026-08-15', NULL, NULL, 'BANK-REF-000045', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('46', '46', '46', '46', '10413.0', 'INR', 'Account Freeze', 'Partial', '2026-08-16', '2026-08-25', NULL, 'BANK-REF-000046', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('47', '47', '47', '47', '10628.5', 'INR', 'Court Order', 'Completed', '2026-08-17', '2026-08-27', '2026-08-29', NULL, 'COURT-ORDER-00047', 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('48', '48', '48', '48', '10844.0', 'INR', 'Voluntary Return', 'Rejected', '2026-08-18', NULL, NULL, 'BANK-REF-000048', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('49', '49', '49', '49', '11059.5', 'INR', 'Bank Reversal', 'Initiated', '2026-08-19', NULL, NULL, 'BANK-REF-000049', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('50', '50', '50', '50', '11275.0', 'INR', 'Account Freeze', 'Partial', '2026-08-20', '2026-08-23', NULL, 'BANK-REF-000050', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('51', '51', '51', '51', '11490.5', 'INR', 'Court Order', 'Completed', '2026-08-21', '2026-08-25', '2026-08-27', NULL, 'COURT-ORDER-00051', 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('52', '52', '52', '52', '11706.0', 'INR', 'Voluntary Return', 'Rejected', '2026-08-22', NULL, NULL, 'BANK-REF-000052', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('53', '53', '53', '53', '11921.5', 'INR', 'Bank Reversal', 'Initiated', '2026-08-23', NULL, NULL, 'BANK-REF-000053', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('54', '54', '54', '54', '12137.0', 'INR', 'Account Freeze', 'Partial', '2026-08-24', '2026-08-31', NULL, 'BANK-REF-000054', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('55', '55', '55', '55', '12352.5', 'INR', 'Court Order', 'Completed', '2026-08-25', '2026-09-02', '2026-09-04', NULL, 'COURT-ORDER-00055', 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('56', '56', '56', '56', '12568.0', 'INR', 'Voluntary Return', 'Rejected', '2026-08-26', NULL, NULL, 'BANK-REF-000056', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('57', '57', '57', '57', '12783.5', 'INR', 'Bank Reversal', 'Initiated', '2026-08-27', NULL, NULL, 'BANK-REF-000057', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('58', '58', '58', '58', '12999.0', 'INR', 'Account Freeze', 'Partial', '2026-08-28', '2026-09-08', NULL, 'BANK-REF-000058', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('59', '59', '59', '59', '13214.5', 'INR', 'Court Order', 'Completed', '2026-08-29', '2026-09-10', '2026-09-12', NULL, 'COURT-ORDER-00059', 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('60', '60', '60', '60', '13430.0', 'INR', 'Voluntary Return', 'Rejected', '2026-07-01', NULL, NULL, 'BANK-REF-000060', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('61', '61', '61', '61', '13645.5', 'INR', 'Bank Reversal', 'Initiated', '2026-07-02', NULL, NULL, 'BANK-REF-000061', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('62', '62', '62', '62', '13861.0', 'INR', 'Account Freeze', 'Partial', '2026-07-03', '2026-07-08', NULL, 'BANK-REF-000062', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('63', '63', '63', '63', '14076.5', 'INR', 'Court Order', 'Completed', '2026-07-04', '2026-07-10', '2026-07-12', NULL, 'COURT-ORDER-00063', 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('64', '64', '64', '64', '14292.0', 'INR', 'Voluntary Return', 'Rejected', '2026-07-05', NULL, NULL, 'BANK-REF-000064', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('65', '65', '65', '65', '14507.5', 'INR', 'Bank Reversal', 'Initiated', '2026-07-06', NULL, NULL, 'BANK-REF-000065', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('66', '66', '66', '66', '14723.0', 'INR', 'Account Freeze', 'Partial', '2026-07-07', '2026-07-16', NULL, 'BANK-REF-000066', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('67', '67', '67', '67', '14938.5', 'INR', 'Court Order', 'Completed', '2026-07-08', '2026-07-18', '2026-07-20', NULL, 'COURT-ORDER-00067', 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('68', '68', '68', '68', '15154.0', 'INR', 'Voluntary Return', 'Rejected', '2026-07-09', NULL, NULL, 'BANK-REF-000068', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('69', '69', '69', '69', '15369.5', 'INR', 'Bank Reversal', 'Initiated', '2026-07-10', NULL, NULL, 'BANK-REF-000069', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL),
('70', '70', '70', '70', '15585.0', 'INR', 'Account Freeze', 'Partial', '2026-07-11', '2026-07-14', NULL, 'BANK-REF-000070', NULL, 'Fictional recovery record.', '2026-07-01 09:00:00', NULL);


select * from Recovery



select * from location;
select * from case_status;
select * from scam_type;
select * from scam_method;
select * from indicator_type;
select * from payment_method;
select * from officer;
select * from victim;
select * from report;
select * from fraud_case;
select * from scam_indicator;
select * from scammer_profile;
select * from suspect_account;
select * from case_scam_method;
select * from case_scam_indicator;
select * from case_suspect_account;
select * from scammer_indicator;
select * from investigation;
select * from digital_evidence;
select * from risk_score;
select * from alert;
select * from case_timeline;
select * from case_relation;
select * from [transaction];
select * from recovery;



--1.
select Location_ID, State, City, Location_Type
from Location
where Is_Active = 1
order by State, City;

--2.
select Location_ID, State, City, Area_Name, Cyber_Police_Station
from Location
where Is_High_Risk_Zone = 1
order by State, City;

--3.
select Location_ID, State, District, City, Area_Name
from Location
where Location_Type = 'Rural'
order by State, City;

--4.
select Location_ID, State, City, Is_High_Risk_Zone
from Location
where State in ('Telangana', 'Andhra Pradesh', 'Karnataka')
order by State, City;

--5.
select Location_ID, City, Area_Name, Pincode
from Location
where Pincode like '5000%'
order by Pincode;

--6.
select Status_ID, Status_Name, Stage_Order
from Case_Status
where Is_Active = 1
  and Is_Closed_State = 0
order by Stage_Order;

--7.
select Status_ID, Status_Name, Stage_Order
from Case_Status
where Stage_Order between 1 and 10
order by Stage_Order;

--8.
select Scam_Type_ID, Type_Name, Category, Risk_Level, Avg_Loss_Estimate
from Scam_Type
where Risk_Level in ('High', 'Critical')
order by Risk_Level, Avg_Loss_Estimate desc;

--9.
select Report_ID, Report_Number, Report_Date
from Report
where Is_Duplicate = 1;

--10.
select Case_ID, Case_Number, Amount_Lost, Currency
from Fraud_Case
where Is_Cross_Border = 1;

--11.
select Case_ID, Case_Number, Amount_Lost, Currency
from Fraud_Case
where Amount_Lost > 50000;

--12.
select Case_ID, Case_Number, Amount_Lost
from Fraud_Case
where Amount_Lost between 10000 and 50000;

--13.
select Case_ID, Case_Number, Registered_On
from Fraud_Case
where Closed_On is null;

--14.
select Case_ID, Case_Number, Closed_On
from Fraud_Case
where Closed_On is not null;

--15.
select Report_ID, Report_Number, Priority, Status
from Report
where Priority = 'High';

--16.
select Risk_ID, Case_ID, Score, Risk_Level
from Risk_Score
where Risk_Level in ('High', 'Critical');

--17.
select Risk_ID, Case_ID, Score, Risk_Level
from Risk_Score
where Risk_Level not in ('Low');

--18.
select Scam_Type_ID, Type_Name
from Scam_Type
where Type_Name like '%fraud%';

--19.
select Indicator_ID, Indicator_Value, Description
from Scam_Indicator
where Indicator_Value like '%upi%';

--20.
select Indicator_ID, Indicator_Value, Risk_Weight
from Scam_Indicator
where Is_Blacklisted = 1;

--21.
select Case_ID, Case_Number, Amount_Lost
from Fraud_Case
order by Amount_Lost desc;

--22.
select Report_ID, Report_Number, Report_Date
from Report
order by Report_Date desc;

--23.
select Location_ID, City, District, State
from Location
order by City asc;

--24.
select Risk_ID, Case_ID, Score, Risk_Level
from Risk_Score
order by Score desc;

--25.
select top (5) Case_ID, Case_Number, Amount_Lost
from Fraud_Case
order by Amount_Lost desc;

--26.
select Method_ID, Method_Name, Medium
from Scam_Method
where Uses_Social_Engineering = 1;

--27.
select Method_ID, Method_Name, Detection_Difficulty
from Scam_Method
where Uses_Malware = 1;

--28.
select Indicator_Type_ID, Type_Name, Default_Risk_Weight
from Indicator_Type
where Is_Searchable = 1;

--29.
select Account_ID, Account_Type, Bank_Name, Risk_Level
from Suspect_Account
where Is_Mule_Account = 1;

--30.
select Account_ID, Account_Type, Bank_Name, Account_Status
from Suspect_Account
where Account_Status = 'Frozen';

--31
select Alert_ID, Case_ID, Alert_Type, Severity, Status
from Alert
where Status in ('New', 'Acknowledged');

--32
select Alert_ID, Case_ID, Title, Created_At
from Alert
where Severity = 'Critical';

--33.
select Evidence_ID, Case_ID, Evidence_Type, File_Name
from Digital_Evidence
where Is_Verified = 0;

--34.
select Evidence_ID, Case_ID, Evidence_Type, File_Size_KB
from Digital_Evidence
where Is_Confidential = 1;

--35.
select Risk_ID, Case_ID, Score, Risk_Level
from Risk_Score
where Is_Current = 1;

--36.
select Risk_ID, Case_ID, Score, Assessed_By
from Risk_Score
where Assessment_Type = 'Manual';

--37.
select Risk_ID, Case_ID, Score, Model_Version
from Risk_Score
where Assessment_Type = 'Auto';

--38.
select Investigation_ID, Case_ID, Next_Action, Next_Action_Date
from Investigation
where Next_Action_Date is not null;

--39.
select Investigation_ID, Case_ID, Officer_ID, Start_Date
from Investigation
where End_Date is null;

--40.
select Case_ID, Indicator_ID, Confidence_Pct
from Case_Scam_Indicator
where Is_Verified = 0;

--41.
select Case_ID, Method_ID, Confidence_Pct
from Case_Scam_Method
where Is_Primary_Method = 1;

--42.
select Case_ID, Account_ID, Role_In_Case
from Case_Suspect_Account
where Is_Primary = 1;

--43.
select Scammer_ID, Indicator_ID, Relationship_Type, Confidence_Pct
from Scammer_Indicator
where Is_Verified = 1;

--44.
select Case_ID, Indicator_ID, Confidence_Pct
from Case_Scam_Indicator
where Confidence_Pct >= 80;

--45.
select Account_ID, Account_Type, Bank_Name, Risk_Level
from Suspect_Account
where Risk_Level = 'High';

--46.
select Investigation_ID, Case_ID, Officer_ID, Status
from Investigation
where Investigation_Type = 'Cyber Forensic';

--47.
select Evidence_ID, Case_ID, File_Name, Collected_On
from Digital_Evidence
where Evidence_Type = 'Bank Statement';

--48.
select Transaction_ID, Case_ID, Amount, Transaction_Date
from [Transaction]
where Status = 'Failed';

--49.
select Transaction_ID, Case_ID, Amount, Frozen_On
from [Transaction]
where Status = 'On Hold';

--50.
select Recovery_ID, Case_ID, Recovered_Amount, Recovery_Date
from Recovery
where Status = 'Completed';

--51.
select count(*) as Total_Locations
from Location;

--52.
select count(*) as Total_Scam_Types
from Scam_Type;

--53.
select count(*) as Total_Cases
from Fraud_Case;

/*54*/
select count(*) as Total_Indicators
from Scam_Indicator;

--55.
select count(*) as Total_Indicators
from Scam_Indicator;

--56.
select count(*) as Total_Suspect_Accounts
from Suspect_Account;

--57.
select count(*) as Total_Investigations
from Investigation;

--58.
select count(*) as Total_Evidence
from Digital_Evidence;

--59.
select count(*) as Total_Alerts
from Alert;

--60.
select count(*) as Total_Transactions
from [Transaction];

--61.
select count(*) as Total_Recoveries
from Recovery;

--62.
select Currency, sum(Amount_Lost) as Total_Reported_Loss
from Fraud_Case
group by Currency;

--63
select Currency, avg(Amount_Lost) as Average_Loss
from Fraud_Case
group by Currency;

--64
select Currency, max(Amount_Lost) as Highest_Loss
from Fraud_Case
group by Currency;

--65
select Currency, min(Amount_Lost) as Lowest_Loss
from Fraud_Case
group by Currency;

--66
select Currency, sum(Amount) as Total_Transaction_Value
from [Transaction]
group by Currency;

--67
select Currency, avg(Amount) as Average_Transaction
from [Transaction]
group by Currency;

--68
select Currency, max(Amount) as Largest_Transaction
from [Transaction]
group by Currency;

--69
select Currency, min(Amount) as Smallest_Transaction
from [Transaction]
group by Currency;

--70
select Currency, sum(Recovered_Amount) as Total_Recovered
from Recovery
group by Currency;

--71
select Currency, avg(Recovered_Amount) as Average_Recovery
from Recovery
group by Currency;

--72
select Currency, max(Recovered_Amount) as Maximum_Recovery
from Recovery
group by Currency;

--73
select Currency, min(Recovered_Amount) as Minimum_Recovery
from Recovery
group by Currency;

--74
select avg(Score) as Average_Current_Risk_Score
from Risk_Score
where Is_Current = 1;

--75
select max(Score) as Highest_Risk_Score
from Risk_Score
where Is_Current = 1;

--76
select min(Score) as Lowest_Risk_Score
from Risk_Score
where Is_Current = 1;

--77
select avg(cast(Risk_Weight as decimal(10,2))) as Average_Indicator_Weight
from Scam_Indicator;

--78
select max(Risk_Weight) as Highest_Indicator_Weight
from Scam_Indicator;

--79
select count(*) as Verified_Evidence_Count
from Digital_Evidence
where Is_Verified = 1;

--80
select count(*) as Confidential_Evidence_Count
from Digital_Evidence
where Is_Confidential = 1;

--81
select count(*) as Blacklisted_Indicator_Count
from Scam_Indicator
where Is_Blacklisted = 1;

--82
select count(*) as Suspicious_Indicator_Count
from Scam_Indicator
where Is_Suspicious = 1;

--83
select count(*) as Mule_Account_Count
from Suspect_Account
where Is_Mule_Account = 1;

--84
select count(*) as Frozen_Account_Count
from Suspect_Account
where Account_Status = 'Frozen';

--85
select count(*) as High_Severity_Alerts
from Alert
where Severity = 'High';

--86
select count(*) as Critical_Alerts
from Alert
where Severity = 'Critical';

--87
select count(*) as Unresolved_Alerts
from Alert
where Status in ('New', 'Acknowledged');

--88
select count(*) as Successful_Transactions
from [Transaction]
where Status = 'Success';

--89
select count(*) as Failed_Transactions
from [Transaction]
where Status = 'Failed';

--90
select count(*) as Reversed_Transactions
from [Transaction]
where Status = 'Reversed';

--91
select count(*) as Completed_Recoveries
from Recovery
where Status = 'Completed';

--92
select count(*) as Rejected_Recoveries
from Recovery
where Status = 'Rejected';

--93
select count(*) as Active_Officers
from Officer
where Is_Active = 1;

--94
select count(*) as Active_Victims
from Victim
where Is_Active = 1;

--95
select count(*) as Acknowledged_Reports
from Report
where Acknowledged_At is not null;

--96
select count(*) as Unacknowledged_Reports
from Report
where Acknowledged_At is null;

--97
select count(*) as Primary_Method_Links
from Case_Scam_Method
where Is_Primary_Method = 1;

--98
select count(*) as Verified_Case_Indicators
from Case_Scam_Indicator
where Is_Verified = 1;

--99
select count(*) as Verified_Scammer_Indicators
from Scammer_Indicator
where Is_Verified = 1;

--100
select avg(cast(File_Size_KB as decimal(12,2))) as Average_File_Size_KB
from Digital_Evidence;

--101
select Status_ID, count(*) as Case_Count
from Fraud_Case
group by Status_ID;

--102
select Priority, count(*) as Report_Count
from Report
group by Priority;

--103
select Reported_Channel, count(*) as Report_Count
from Report
group by Reported_Channel;

--104
select Scam_Type_ID, count(*) as Case_Count
from Fraud_Case
group by Scam_Type_ID;

--105
select Location_ID, count(*) as Case_Count
from Fraud_Case
group by Location_ID;

--106
select Currency, count(*) as Case_Count
from Fraud_Case
group by Currency;

--107
select Status, count(*) as Transaction_Count
from [Transaction]
group by Status;

--108
select Status, Currency, sum(Amount) as Total_Amount
from [Transaction]
group by Status, Currency;

--109
select Payment_Method_ID, count(*) as Transaction_Count
from [Transaction]
group by Payment_Method_ID;

--110
select Recovery_Method, count(*) as Recovery_Count
from Recovery
group by Recovery_Method;

--111
select Recovery_Method, Currency, sum(Recovered_Amount) as Total_Recovered
from Recovery
group by Recovery_Method, Currency;

--112
select Status, count(*) as Recovery_Count
from Recovery
group by Status;

--113
select Severity, count(*) as Alert_Count
from Alert
group by Severity;

--114
select Status, count(*) as Alert_Count
from Alert
group by Status;

--115
select Alert_Type, count(*) as Alert_Count
from Alert
group by Alert_Type;

--116
select Risk_Level, avg(Score) as Average_Score
from Risk_Score
group by Risk_Level;

--117
select Model_Version, count(*) as Assessment_Count
from Risk_Score
group by Model_Version;

--118
select Assessment_Type, count(*) as Assessment_Count
from Risk_Score
group by Assessment_Type;

--119
select Status, count(*) as Investigation_Count
from Investigation
group by Status;

--120
select Investigation_Type, count(*) as Investigation_Count
from Investigation
group by Investigation_Type;

--121
select Priority, count(*) as Investigation_Count
from Investigation
group by Priority;

--122
select Evidence_Type, count(*) as Evidence_Count
from Digital_Evidence
group by Evidence_Type;

--123
select Evidence_Type, sum(File_Size_KB) as Total_Size_KB
from Digital_Evidence
group by Evidence_Type;

--124
select Is_Suspicious, count(*) as Indicator_Count
from Scam_Indicator
group by Is_Suspicious;

--125
select Is_Blacklisted, count(*) as Indicator_Count
from Scam_Indicator
group by Is_Blacklisted;

--126
select Found_In, avg(Confidence_Pct) as Average_Confidence
from Case_Scam_Indicator
group by Found_In;

--127
select Method_ID, count(*) as Linked_Case_Count
from Case_Scam_Method
group by Method_ID;

--128
select Account_ID, count(*) as Linked_Case_Count
from Case_Suspect_Account
group by Account_ID;

--129
select Indicator_ID, count(*) as Linked_Case_Count
from Case_Scam_Indicator
group by Indicator_ID;

--130
select Scammer_ID, count(*) as Indicator_Count
from Scammer_Indicator
group by Scammer_ID;

--131
select Scam_Type_ID, count(*) as Case_Count
from Fraud_Case
group by Scam_Type_ID
having count(*) > 3;

--132
select Location_ID, count(*) as Case_Count
from Fraud_Case
group by Location_ID
having count(*) >= 2;

--133
select Payment_Method_ID, count(*) as Transaction_Count
from [Transaction]
group by Payment_Method_ID
having count(*) > 1;

--134
select Account_ID, count(*) as Case_Count
from Case_Suspect_Account
group by Account_ID
having count(*) > 1;

--135
select Indicator_ID, count(*) as Case_Count
from Case_Scam_Indicator
group by Indicator_ID
having count(*) > 1;

--136
select Officer_ID, count(*) as Investigation_Count
from Investigation
group by Officer_ID
having count(*) > 1;

--137
select Assigned_To, count(*) as Alert_Count
from Alert
where Assigned_To is not null
group by Assigned_To
having count(*) > 1;

--138
select Scam_Type_ID, avg(Amount_Lost) as Average_Loss
from Fraud_Case
group by Scam_Type_ID
having avg(Amount_Lost) > 25000;

--139
select Scam_Type_ID, Currency, sum(Amount_Lost) as Total_Loss
from Fraud_Case
group by Scam_Type_ID, Currency
having sum(Amount_Lost) > 50000;

--140
select To_Account_ID, count(*) as Transaction_Count
from [Transaction]
group by To_Account_ID
having count(*) > 1;

--141
select To_Account_ID, Currency, sum(Amount) as Total_Received
from [Transaction]
group by To_Account_ID, Currency
having sum(Amount) > 50000;

--142
select Method_ID, count(*) as Case_Count
from Case_Scam_Method
group by Method_ID
having count(*) >= 3;

--143
select Scammer_ID, count(*) as Indicator_Count
from Scammer_Indicator
group by Scammer_ID
having count(*) >= 2;

--144
select State, District, count(*) as Location_Count
from Location
group by State, District
having count(*) > 1;

--145
select Department, count(*) as Officer_Count
from Officer
group by Department
having count(*) > 1;

--146
select Recovery_Method, Currency, sum(Recovered_Amount) as Total_Recovered
from Recovery
group by Recovery_Method, Currency
having sum(Recovered_Amount) > 5000;

--147
select Evidence_Type, avg(cast(File_Size_KB as decimal(12,2))) as Average_Size
from Digital_Evidence
group by Evidence_Type
having avg(cast(File_Size_KB as decimal(12,2))) > 500;

--148
select Alert_Type, count(*) as Alert_Count
from Alert
group by Alert_Type
having count(*) >= 5;

--149
select Risk_Level, avg(Score) as Average_Score
from Risk_Score
group by Risk_Level
having avg(Score) > 50;

--150
select Status_ID, Priority, count(*) as Case_Count
from Fraud_Case
group by Status_ID, Priority;

--151
select fc.Case_ID, fc.Case_Number, st.Type_Name, fc.Amount_Lost
from Fraud_Case fc
inner join Scam_Type st on fc.Scam_Type_ID = st.Scam_Type_ID;

--152
select fc.Case_ID, fc.Case_Number, l.City, l.District, l.State
from Fraud_Case fc
inner join Location l on fc.Location_ID = l.Location_ID;

--153
select fc.Case_ID, fc.Case_Number, cs.Status_Name
from Fraud_Case fc
inner join Case_Status cs on fc.Status_ID = cs.Status_ID;

--154
select r.Report_ID, r.Report_Number, v.Full_Name, r.Report_Date
from Report r
inner join Victim v on r.Victim_ID = v.Victim_ID;

--155
select fc.Case_ID, fc.Case_Number, v.Full_Name, fc.Amount_Lost
from Fraud_Case fc
inner join Victim v on fc.Victim_ID = v.Victim_ID;

--156
select fc.Case_ID, fc.Case_Number, r.Report_Number, r.Report_Date
from Fraud_Case fc
inner join Report r on fc.Report_ID = r.Report_ID;

--157
select fc.Case_ID, fc.Case_Number, rs.Score, rs.Risk_Level
from Fraud_Case fc
inner join Risk_Score rs on fc.Case_ID = rs.Case_ID;

--158
select i.Investigation_ID, i.Case_ID, o.Full_Name, o.Designation
from Investigation i
inner join Officer o on i.Officer_ID = o.Officer_ID;

--159
select i.Investigation_ID, i.Case_ID, o.Full_Name, o.Designation
from Investigation i
inner join Officer o on i.Officer_ID = o.Officer_ID;

--160
select a.Alert_ID, a.Title, a.Severity, o.Full_Name
from Alert a
inner join Officer o on a.Assigned_To = o.Officer_ID;

--161
select a.Alert_ID, a.Alert_Type, a.Severity, fc.Case_Number
from Alert a
inner join Fraud_Case fc on a.Case_ID = fc.Case_ID;

--162
select de.Evidence_ID, de.Evidence_Type, de.File_Name, fc.Case_Number
from Digital_Evidence de
inner join Fraud_Case fc on de.Case_ID = fc.Case_ID;

--163
select t.Transaction_ID, t.Reference_No, t.Amount, fc.Case_Number
from [Transaction] t
inner join Fraud_Case fc on t.Case_ID = fc.Case_ID;

--164
select t.Transaction_ID, t.Amount, pm.Method_Name, pm.Provider
from [Transaction] t
inner join Payment_Method pm on t.Payment_Method_ID = pm.Payment_Method_ID;

--165
select t.Transaction_ID, t.Amount, sa.Account_ID, sa.Bank_Name, sa.Account_Status
from [Transaction] t
inner join Suspect_Account sa on t.To_Account_ID = sa.Account_ID;

--166
select r.Recovery_ID, r.Recovered_Amount, r.Recovery_Method, fc.Case_Number
from Recovery r
inner join Fraud_Case fc on r.Case_ID = fc.Case_ID;

--167
select r.Recovery_ID, r.Recovered_Amount, o.Full_Name
from Recovery r
inner join Officer o on r.Approved_By = o.Officer_ID;

--168
select csm.Case_ID, sm.Method_Name, csm.Is_Primary_Method, csm.Confidence_Pct
from Case_Scam_Method csm
inner join Scam_Method sm on csm.Method_ID = sm.Method_ID;

--169
select csi.Case_ID, si.Indicator_Value, csi.Found_In, csi.Confidence_Pct
from Case_Scam_Indicator csi
inner join Scam_Indicator si on csi.Indicator_ID = si.Indicator_ID;

--170
select csa.Case_ID, sa.Account_ID, sa.Bank_Name, csa.Role_In_Case
from Case_Suspect_Account csa
inner join Suspect_Account sa on csa.Account_ID = sa.Account_ID;

--171
select sci.Scammer_ID, si.Indicator_Value, sci.Relationship_Type, sci.Confidence_Pct
from Scammer_Indicator sci
inner join Scam_Indicator si on sci.Indicator_ID = si.Indicator_ID;

--172
select sa.Account_ID, sa.Account_Type, sa.Bank_Name, sp.Alias_Name
from Suspect_Account sa
inner join Scammer_Profile sp on sa.Scammer_ID = sp.Scammer_ID;

--173
select Scam_Type_ID, Type_Name, Category, Typical_Channel, Typical_Target_Group
from Scam_Type;

--174
select pm.Payment_Method_ID, pm.Method_Name, count(t.Transaction_ID) as Transaction_Count
from Payment_Method pm
left join [Transaction] t on pm.Payment_Method_ID = t.Payment_Method_ID
group by pm.Payment_Method_ID, pm.Method_Name;

--175
select l.Location_ID, l.City, count(fc.Case_ID) as Case_Count
from Location l
left join Fraud_Case fc on l.Location_ID = fc.Location_ID
group by l.Location_ID, l.City;

--176
select st.Scam_Type_ID, st.Type_Name, count(fc.Case_ID) as Case_Count
from Scam_Type st
left join Fraud_Case fc on st.Scam_Type_ID = fc.Scam_Type_ID
group by st.Scam_Type_ID, st.Type_Name;

--177
select v.Victim_ID, v.Full_Name, count(r.Report_ID) as Report_Count
from Victim v
left join Report r on v.Victim_ID = r.Victim_ID
group by v.Victim_ID, v.Full_Name;

--178
select o.Officer_ID, o.Full_Name, count(i.Investigation_ID) as Investigation_Count
from Officer o
left join Investigation i on o.Officer_ID = i.Officer_ID
group by o.Officer_ID, o.Full_Name;

--179
select o.Officer_ID, o.Full_Name, count(a.Alert_ID) as Alert_Count
from Officer o
left join Alert a on o.Officer_ID = a.Assigned_To
group by o.Officer_ID, o.Full_Name;

--180
select fc.Case_ID, fc.Case_Number, count(de.Evidence_ID) as Evidence_Count
from Fraud_Case fc
left join Digital_Evidence de on fc.Case_ID = de.Case_ID
group by fc.Case_ID, fc.Case_Number;

--181
select fc.Case_ID, fc.Case_Number, count(t.Transaction_ID) as Transaction_Count
from Fraud_Case fc
left join [Transaction] t on fc.Case_ID = t.Case_ID
group by fc.Case_ID, fc.Case_Number;

--182
select fc.Case_ID, fc.Case_Number, coalesce(sum(r.Recovered_Amount), 0) as Recovered_Total
from Fraud_Case fc
left join Recovery r on fc.Case_ID = r.Case_ID
group by fc.Case_ID, fc.Case_Number;

--183
select fc.Case_Number, st.Type_Name, l.City, l.District, fc.Amount_Lost
from Fraud_Case fc
join Scam_Type st on fc.Scam_Type_ID = st.Scam_Type_ID
join Location l on fc.Location_ID = l.Location_ID;

--184
select fc.Case_Number, v.Full_Name, r.Report_Number, fc.Amount_Lost
from Fraud_Case fc
join Victim v on fc.Victim_ID = v.Victim_ID
join Report r on fc.Report_ID = r.Report_ID;

--185
select fc.Case_Number, cs.Status_Name, st.Type_Name, fc.Priority
from Fraud_Case fc
join Case_Status cs on fc.Status_ID = cs.Status_ID
join Scam_Type st on fc.Scam_Type_ID = st.Scam_Type_ID;

--186
select t.Transaction_ID, t.Amount, sa.Bank_Name, pm.Method_Name
from [Transaction] t
join Suspect_Account sa on t.To_Account_ID = sa.Account_ID
join Payment_Method pm on t.Payment_Method_ID = pm.Payment_Method_ID;

--187
select i.Investigation_ID, fc.Case_Number, o.Full_Name, i.Status
from Investigation i
join Fraud_Case fc on i.Case_ID = fc.Case_ID
join Officer o on i.Officer_ID = o.Officer_ID;

--188
select a.Alert_ID, fc.Case_Number, a.Severity, o.Full_Name
from Alert a
join Fraud_Case fc on a.Case_ID = fc.Case_ID
left join Officer o on a.Assigned_To = o.Officer_ID;

--189
select de.Evidence_ID, fc.Case_Number, de.File_Name, o.Full_Name
from Digital_Evidence de
join Fraud_Case fc on de.Case_ID = fc.Case_ID
join Officer o on de.Uploaded_By = o.Officer_ID;

--190
select r.Recovery_ID, fc.Case_Number, t.Reference_No, r.Recovered_Amount
from Recovery r
join Fraud_Case fc on r.Case_ID = fc.Case_ID
left join [Transaction] t on r.Transaction_ID = t.Transaction_ID;

--191
select csm.Case_ID, sm.Method_Name, o.Full_Name, csm.Confidence_Pct
from Case_Scam_Method csm
join Scam_Method sm on csm.Method_ID = sm.Method_ID
left join Officer o on csm.Identified_By = o.Officer_ID;

--192
select csi.Case_ID, si.Indicator_Value, o.Full_Name, csi.Confidence_Pct
from Case_Scam_Indicator csi
join Scam_Indicator si on csi.Indicator_ID = si.Indicator_ID
left join Officer o on csi.Added_By = o.Officer_ID;

--193
select sa.Account_ID, sa.Bank_Name, sa.Account_Status, o.Full_Name as Frozen_By_Officer
from Suspect_Account sa
left join Officer o on sa.Frozen_By = o.Officer_ID;

--194
select si.Indicator_ID, si.Indicator_Value, it.Type_Name, si.Risk_Weight
from Scam_Indicator si
join Indicator_Type it on si.Indicator_Type_ID = it.Indicator_Type_ID;

--195
select sp.Scammer_ID, sp.Alias_Name, l.City, l.District
from Scammer_Profile sp
left join Location l on sp.Operating_Location_ID = l.Location_ID;

--196
select pm.Method_Name, t.Currency, sum(t.Amount) as Total_Amount
from Payment_Method pm
join [Transaction] t on pm.Payment_Method_ID = t.Payment_Method_ID
group by pm.Method_Name, t.Currency;

--197
select st.Type_Name, fc.Currency, sum(fc.Amount_Lost) as Total_Loss
from Scam_Type st
join Fraud_Case fc on st.Scam_Type_ID = fc.Scam_Type_ID
group by st.Type_Name, fc.Currency;

--198
select l.State, l.District, count(fc.Case_ID) as Case_Count
from Location l
left join Fraud_Case fc on l.Location_ID = fc.Location_ID
group by l.State, l.District;

--199
select st.Type_Name, fc.Currency, avg(fc.Amount_Lost) as Average_Loss
from Scam_Type st
join Fraud_Case fc on st.Scam_Type_ID = fc.Scam_Type_ID
group by st.Type_Name, fc.Currency;

--200
select fc.Case_Number, rs.Score, rs.Risk_Level, rs.Assessment_Date
from Fraud_Case fc
join Risk_Score rs on fc.Case_ID = rs.Case_ID
where rs.Is_Current = 1;

--201
select fc.Case_Number, l.City, l.District, rs.Score, rs.Risk_Level
from Fraud_Case fc
join Risk_Score rs on fc.Case_ID = rs.Case_ID
join Location l on fc.Location_ID = l.Location_ID
where rs.Is_Current = 1 and rs.Risk_Level in ('High', 'Critical');

--202
select de.Evidence_ID, de.File_Name, o.Full_Name, de.Verified_At
from Digital_Evidence de
join Officer o on de.Uploaded_By = o.Officer_ID
where de.Is_Verified = 1;

--203
select csi.Case_ID, si.Indicator_Value, si.Is_Blacklisted
from Case_Scam_Indicator csi
join Scam_Indicator si on csi.Indicator_ID = si.Indicator_ID
where si.Is_Blacklisted = 1;

--204
select t.Transaction_ID, t.Case_ID, t.Amount, sa.Bank_Name, sa.Account_Status
from [Transaction] t
join Suspect_Account sa on t.To_Account_ID = sa.Account_ID
where sa.Account_Status = 'Frozen';

--205
select r.Recovery_ID, fc.Case_Number, r.Recovery_Method, o.Full_Name
from Recovery r
join Fraud_Case fc on r.Case_ID = fc.Case_ID
left join Officer o on r.Approved_By = o.Officer_ID;

--206
select i.Investigation_ID, a.Full_Name as Investigating_Officer,
       b.Full_Name as Escalation_Officer
from Investigation i
join Officer a on i.Officer_ID = a.Officer_ID
left join Officer b on i.Escalated_To = b.Officer_ID;

--207
select r.Report_Number, r.Report_Date, o.Full_Name as Acknowledged_By
from Report r
left join Officer o on r.Acknowledged_By = o.Officer_ID;

--208
select fc.Case_Number, sm.Method_Name, csm.Confidence_Pct
from Fraud_Case fc
join Case_Scam_Method csm on fc.Case_ID = csm.Case_ID
join Scam_Method sm on csm.Method_ID = sm.Method_ID
where csm.Is_Primary_Method = 1;

--209
select fc.Case_Number, sa.Account_ID, sa.Bank_Name, csa.Role_In_Case
from Fraud_Case fc
join Case_Suspect_Account csa on fc.Case_ID = csa.Case_ID
join Suspect_Account sa on csa.Account_ID = sa.Account_ID;

--210
select ct.Timeline_ID, fc.Case_Number, ct.Event_Type, ct.Event_Title, ct.Event_Type
from Case_Timeline ct
join Fraud_Case fc on ct.Case_ID = fc.Case_ID;

--211
select cr.Relation_ID, a.Case_Number as Case_A, b.Case_Number as Case_B,
       cr.Relation_Type, cr.Similarity_Score
from Case_Relation cr
join Fraud_Case a on cr.Case_A_ID = a.Case_ID
join Fraud_Case b on cr.Case_B_ID = b.Case_ID;

--212
select cr.Case_A_ID, cr.Case_B_ID, si.Indicator_Value, cr.Similarity_Score
from Case_Relation cr
join Scam_Indicator si on cr.Common_Indicator_ID = si.Indicator_ID
where cr.Relation_Type = 'Same Indicator';

--213
select cr.Case_A_ID, cr.Case_B_ID, sa.Bank_Name, cr.Similarity_Score
from Case_Relation cr
join Suspect_Account sa on cr.Common_Account_ID = sa.Account_ID
where cr.Relation_Type = 'Same Account';

--214
select cr.Relation_ID, cr.Relation_Type, cr.Is_Verified, o.Full_Name
from Case_Relation cr
left join Officer o on cr.Verified_By = o.Officer_ID;

--215
select sa.Account_ID, sa.Bank_Name, sa.Account_Type, pm.Method_Name, pm.Provider
from Suspect_Account sa
join Payment_Method pm on sa.Payment_Method_ID = pm.Payment_Method_ID;

--216
select sp.Alias_Name, si.Indicator_Value, sci.Is_Verified, sci.Confidence_Pct
from Scammer_Profile sp
join Scammer_Indicator sci on sp.Scammer_ID = sci.Scammer_ID
join Scam_Indicator si on sci.Indicator_ID = si.Indicator_ID;

--217
select v.Full_Name, fc.Case_Number, l.City, l.District
from Victim v
join Fraud_Case fc on v.Victim_ID = fc.Victim_ID
join Location l on fc.Location_ID = l.Location_ID;

--218
select distinct st.Type_Name, sm.Method_Name
from Fraud_Case fc
join Scam_Type st on fc.Scam_Type_ID = st.Scam_Type_ID
join Case_Scam_Method csm on fc.Case_ID = csm.Case_ID
join Scam_Method sm on csm.Method_ID = sm.Method_ID;

--219
select fc.Case_Number, a.Alert_Type, a.Severity, rs.Score, rs.Risk_Level
from Fraud_Case fc
join Alert a on fc.Case_ID = a.Case_ID
join Risk_Score rs on fc.Case_ID = rs.Case_ID
where rs.Is_Current = 1;

--220
select t.Transaction_ID, t.Reference_No, t.Amount, r.Recovered_Amount, r.Status
from [Transaction] t
left join Recovery r on t.Transaction_ID = r.Transaction_ID;

--221
select Case_ID, Case_Number, Amount_Lost
from Fraud_Case
where Amount_Lost > (select avg(Amount_Lost) from Fraud_Case);

--222
select Transaction_ID, Case_ID, Amount
from [Transaction]
where Amount > (select avg(Amount) from [Transaction]);

--223
select Case_ID, Case_Number, Amount_Lost
from Fraud_Case
where Amount_Lost = (select max(Amount_Lost) from Fraud_Case);

--224
select Risk_ID, Case_ID, Score
from Risk_Score
where Score = (select max(Score) from Risk_Score);

--225
select Transaction_ID, Reference_No, Amount
from [Transaction]
where Amount = (select max(Amount) from [Transaction]);

--226
select Recovery_ID, Case_ID, Recovered_Amount
from Recovery
where Recovered_Amount > (select avg(Recovered_Amount) from Recovery);

--227
select fc.Case_ID, fc.Case_Number
from Fraud_Case fc
where exists (
    select 1
    from Risk_Score rs
    where rs.Case_ID = fc.Case_ID
      and rs.Is_Current = 1
      and rs.Risk_Level = 'Critical'
);

--228
select fc.Case_ID, fc.Case_Number
from Fraud_Case fc
where not exists (
    select 1
    from Digital_Evidence de
    where de.Case_ID = fc.Case_ID
);

--229
select fc.Case_ID, fc.Case_Number
from Fraud_Case fc
where not exists (
    select 1
    from [Transaction] t
    where t.Case_ID = fc.Case_ID
);

--230
select fc.Case_ID, fc.Case_Number
from Fraud_Case fc
where not exists (
    select 1
    from Recovery r
    where r.Case_ID = fc.Case_ID
);

--231
select fc.Case_ID, fc.Case_Number
from Fraud_Case fc
where exists (
    select 1 from Alert a
    where a.Case_ID = fc.Case_ID
);

--232
select fc.Case_ID, fc.Case_Number
from Fraud_Case fc
where not exists (
    select 1 from Alert a
    where a.Case_ID = fc.Case_ID
);

--233
select v.Victim_ID, v.Full_Name
from Victim v
where exists (
    select 1 from Report r
    where r.Victim_ID = v.Victim_ID
);

--234
select v.Victim_ID, v.Full_Name
from Victim v
where not exists (
    select 1 from Report r
    where r.Victim_ID = v.Victim_ID
);

--235
select l.Location_ID, l.City, l.District
from Location l
where exists (
    select 1 from Fraud_Case fc
    where fc.Location_ID = l.Location_ID
);

--236
select l.Location_ID, l.City, l.District
from Location l
where not exists (
    select 1 from Fraud_Case fc
    where fc.Location_ID = l.Location_ID
);

--237
select sa.Account_ID, sa.Bank_Name, sa.Account_Type
from Suspect_Account sa
where exists (
    select 1 from [Transaction] t
    where t.To_Account_ID = sa.Account_ID
);

--238
select sa.Account_ID, sa.Bank_Name, sa.Account_Type
from Suspect_Account sa
where not exists (
    select 1 from [Transaction] t
    where t.To_Account_ID = sa.Account_ID
);

--239
select sm.Method_ID, sm.Method_Name
from Scam_Method sm
where exists (
    select 1 from Case_Scam_Method csm
    where csm.Method_ID = sm.Method_ID
);

--240
select sm.Method_ID, sm.Method_Name
from Scam_Method sm
where not exists (
    select 1 from Case_Scam_Method csm
    where csm.Method_ID = sm.Method_ID
);

--241
select si.Indicator_ID, si.Indicator_Value
from Scam_Indicator si
where exists (
    select 1 from Case_Scam_Indicator csi
    where csi.Indicator_ID = si.Indicator_ID
);

--242
select si.Indicator_ID, si.Indicator_Value
from Scam_Indicator si
where not exists (
    select 1 from Case_Scam_Indicator csi
    where csi.Indicator_ID = si.Indicator_ID
);

--243
select sp.Scammer_ID, sp.Alias_Name
from Scammer_Profile sp
where exists (
    select 1 from Suspect_Account sa
    where sa.Scammer_ID = sp.Scammer_ID
);

--244
select sp.Scammer_ID, sp.Alias_Name
from Scammer_Profile sp
where not exists (
    select 1 from Suspect_Account sa
    where sa.Scammer_ID = sp.Scammer_ID
);

--245
select o.Officer_ID, o.Full_Name
from Officer o
where exists (
    select 1 from Investigation i
    where i.Officer_ID = o.Officer_ID
);

--246
select o.Officer_ID, o.Full_Name
from Officer o
where not exists (
    select 1 from Investigation i
    where i.Officer_ID = o.Officer_ID
);

--247
select pm.Payment_Method_ID, pm.Method_Name
from Payment_Method pm
where exists (
    select 1 from [Transaction] t
    where t.Payment_Method_ID = pm.Payment_Method_ID
);

--248
select pm.Payment_Method_ID, pm.Method_Name
from Payment_Method pm
where not exists (
    select 1 from [Transaction] t
    where t.Payment_Method_ID = pm.Payment_Method_ID
);

--249
select fc.Case_ID, fc.Case_Number
from Fraud_Case fc
where exists (
    select 1 from Case_Scam_Indicator csi
    where csi.Case_ID = fc.Case_ID
      and csi.Is_Verified = 1
);

--250
select fc.Case_ID, fc.Case_Number
from Fraud_Case fc
where exists (
    select 1 from Case_Scam_Indicator csi
    where csi.Case_ID = fc.Case_ID
      and csi.Is_Verified = 0
);

--251
select fc.Case_ID, fc.Case_Number, fc.Scam_Type_ID, fc.Amount_Lost
from Fraud_Case fc
where fc.Amount_Lost > (
    select avg(f2.Amount_Lost)
    from Fraud_Case f2
    where f2.Scam_Type_ID = fc.Scam_Type_ID
);

--252
select t.Transaction_ID, t.To_Account_ID, t.Amount
from [Transaction] t
where t.Amount > (
    select avg(t2.Amount)
    from [Transaction] t2
    where t2.To_Account_ID = t.To_Account_ID
);

--253
select fc.Case_ID, fc.Case_Number, fc.Scam_Type_ID, fc.Amount_Lost
from Fraud_Case fc
where fc.Amount_Lost = (
    select max(f2.Amount_Lost)
    from Fraud_Case f2
    where f2.Scam_Type_ID = fc.Scam_Type_ID
);

--254
select rs.Risk_ID, rs.Assessment_Type, rs.Score
from Risk_Score rs
where rs.Score = (
    select max(r2.Score)
    from Risk_Score r2
    where r2.Assessment_Type = rs.Assessment_Type
);

--255
select Case_ID, Score, Risk_Level
from Risk_Score
where Is_Current = 1
  and Score > (
      select avg(Score) from Risk_Score where Is_Current = 1
  );

  --256
  select fc.Location_ID, count(*) as Case_Count
from Fraud_Case fc
group by fc.Location_ID
having count(*) > (
    select avg(x.Case_Count * 1.0)
    from (
        select count(*) as Case_Count
        from Fraud_Case
        group by Location_ID
    ) x
);

--257
select Officer_ID, count(*) as Investigation_Count
from Investigation
group by Officer_ID
having count(*) > (
    select avg(x.Investigation_Count * 1.0)
    from (
        select count(*) as Investigation_Count
        from Investigation
        group by Officer_ID
    ) x
);

--258
select To_Account_ID, sum(Amount) as Total_Received
from [Transaction]
group by To_Account_ID
having sum(Amount) > (
    select avg(x.Total_Received)
    from (
        select sum(Amount) as Total_Received
        from [Transaction]
        group by To_Account_ID
    ) x
);

--259
select Case_ID, Indicator_ID, Confidence_Pct
from Case_Scam_Indicator
where Confidence_Pct > (
    select avg(Confidence_Pct) from Case_Scam_Indicator
);

--260
select fc.Case_ID, fc.Case_Number
from Fraud_Case fc
where exists (
    select 1 from Recovery r
    where r.Case_ID = fc.Case_ID and r.Status = 'Completed'
);

--261
select fc.Case_ID, fc.Case_Number
from Fraud_Case fc
where not exists (
    select 1 from Recovery r
    where r.Case_ID = fc.Case_ID and r.Status = 'Completed'
);

--262
select fc.Case_ID, fc.Case_Number
from Fraud_Case fc
where exists (
    select 1 from [Transaction] t
    where t.Case_ID = fc.Case_ID and t.Status = 'Success'
);

--263
select fc.Case_ID, fc.Case_Number
from Fraud_Case fc
where not exists (
    select 1 from [Transaction] t
    where t.Case_ID = fc.Case_ID and t.Status = 'Success'
);

--264
select r.Report_ID, r.Report_Number
from Report r
where exists (
    select 1 from Fraud_Case fc
    where fc.Report_ID = r.Report_ID
);

--265
select r.Report_ID, r.Report_Number
from Report r
where not exists (
    select 1 from Fraud_Case fc
    where fc.Report_ID = r.Report_ID
);

--266
select fc.Case_ID, fc.Case_Number
from Fraud_Case fc
where exists (
    select 1
    from Case_Scam_Indicator csi
    join Scam_Indicator si on si.Indicator_ID = csi.Indicator_ID
    where csi.Case_ID = fc.Case_ID and si.Is_Blacklisted = 1
);

--267
select fc.Case_ID, fc.Case_Number
from Fraud_Case fc
where exists (
    select 1
    from Case_Suspect_Account csa
    join Suspect_Account sa on sa.Account_ID = csa.Account_ID
    where csa.Case_ID = fc.Case_ID and sa.Is_Mule_Account = 1
);

--268
select fc.Case_ID, fc.Case_Number
from Fraud_Case fc
where exists (
    select 1 from Digital_Evidence de
    where de.Case_ID = fc.Case_ID and de.Is_Confidential = 1
);

--269
select fc.Case_ID, fc.Case_Number
from Fraud_Case fc
where exists (
    select 1 from Investigation i
    where i.Case_ID = fc.Case_ID and i.End_Date is null
);

--270
select fc.Case_ID, fc.Case_Number
from Fraud_Case fc
where exists (
    select 1 from Alert a
    where a.Case_ID = fc.Case_ID and a.Severity = 'Critical'
);

--271
select distinct csa.Case_ID
from Case_Suspect_Account csa
where exists (
    select 1 from Suspect_Account sa
    join Scammer_Indicator sci on sci.Scammer_ID = sa.Scammer_ID
    where sa.Account_ID = csa.Account_ID
      and sci.Confidence_Pct >= 80
);

--272
select Scam_Type_ID, avg(Amount_Lost) as Average_Loss
from Fraud_Case
group by Scam_Type_ID
having avg(Amount_Lost) > (select avg(Amount_Lost) from Fraud_Case);

--273
select Payment_Method_ID, count(*) as Txn_Count
from [Transaction]
group by Payment_Method_ID
having count(*) > (
    select avg(x.Txn_Count * 1.0)
    from (
        select count(*) as Txn_Count
        from [Transaction]
        group by Payment_Method_ID
    ) x
);

--274
select Recovery_ID, Case_ID, Recovered_Amount, Status
from Recovery
where Case_ID in (
    select Case_ID from Fraud_Case where Amount_Lost > 50000
);

--275
select Transaction_ID, Case_ID, Amount, Status
from [Transaction]
where Case_ID in (
    select Case_ID from Risk_Score
    where Is_Current = 1 and Risk_Level = 'Critical'
);

--276
select Evidence_ID, Case_ID, Evidence_Type, File_Name
from Digital_Evidence
where Case_ID in (
    select Case_ID from Investigation where Priority = 'High'
);

--277
select Account_ID, Bank_Name, Account_Type
from Suspect_Account
where Account_ID in (
    select Account_ID from Case_Suspect_Account
    group by Account_ID
    having count(*) > 1
);

--278
select Indicator_ID, Indicator_Value
from Scam_Indicator
where Indicator_ID in (
    select Indicator_ID from Case_Scam_Indicator
    group by Indicator_ID
    having count(*) > 1
);

--279
select Officer_ID, Full_Name
from Officer
where Officer_ID in (
    select Officer_ID from Investigation
    group by Officer_ID
    having count(*) > 1
);

--280
select distinct v.Victim_ID, v.Full_Name
from Victim v
join Fraud_Case fc on fc.Victim_ID = v.Victim_ID
where exists (
    select 1 from Alert a where a.Case_ID = fc.Case_ID
);

--281
with HighLossCases as (
    select Case_ID, Case_Number, Amount_Lost
    from Fraud_Case
    where Amount_Lost > 50000
)
select * from HighLossCases;

--282
with CurrentRisk as (
    select Case_ID, Score, Risk_Level
    from Risk_Score
    where Is_Current = 1
)
select * from CurrentRisk;

--283
with OpenAlerts as (
    select Alert_ID, Case_ID, Severity, Status
    from Alert
    where Status in ('New', 'Acknowledged')
)
select * from OpenAlerts;

--284
with OpenInvestigations as (
    select Investigation_ID, Case_ID, Officer_ID, Start_Date
    from Investigation
    where End_Date is null
)
select * from OpenInvestigations;

--285
with VerifiedLinks as (
    select Case_ID, Indicator_ID, Confidence_Pct
    from Case_Scam_Indicator
    where Is_Verified = 1
)
select * from VerifiedLinks;

--286
with AccountTotals as (
    select To_Account_ID, Currency, sum(Amount) as Total_Received
    from [Transaction]
    group by To_Account_ID, Currency
)
select * from AccountTotals;

--287
with TypeLoss as (
    select Scam_Type_ID, Currency, sum(Amount_Lost) as Total_Loss
    from Fraud_Case
    group by Scam_Type_ID, Currency
)
select * from TypeLoss;

--288
with RecoveryTotals as (
    select Case_ID, Currency, sum(Recovered_Amount) as Total_Recovered
    from Recovery
    group by Case_ID, Currency
)
select * from RecoveryTotals;

--289
with DistrictCases as (
    select l.State, l.District, count(fc.Case_ID) as Case_Count
    from Location l
    left join Fraud_Case fc on fc.Location_ID = l.Location_ID
    group by l.State, l.District
)
select * from DistrictCases;

--290
with OfficerWorkload as (
    select Officer_ID, count(*) as Investigation_Count
    from Investigation
    group by Officer_ID
)
select * from OfficerWorkload;

--291
select Case_ID, Case_Number, Amount_Lost,
       row_number() over (order by Amount_Lost desc) as Loss_Row
from Fraud_Case;

--292
select Risk_ID, Case_ID, Score,
       rank() over (order by Score desc) as Score_Rank
from Risk_Score
where Is_Current = 1;

--293
select Risk_ID, Case_ID, Score,
       dense_rank() over (order by Score desc) as Dense_Score_Rank
from Risk_Score
where Is_Current = 1;

--294
select Case_ID, Scam_Type_ID, Amount_Lost,
       rank() over (partition by Scam_Type_ID order by Amount_Lost desc) as Type_Loss_Rank
from Fraud_Case;

--295
select Transaction_ID, To_Account_ID, Amount,
       row_number() over (partition by To_Account_ID order by Amount desc) as Account_Txn_Rank
from [Transaction];

--296
select Investigation_ID, Officer_ID, Start_Date,
       row_number() over (partition by Officer_ID order by Start_Date desc) as Officer_Sequence
from Investigation;

--297
select Transaction_ID, Transaction_Date, Amount,
       sum(Amount) over (order by Transaction_Date, Transaction_ID) as Running_Amount
from [Transaction];

--298
select Transaction_ID, Currency, Transaction_Date, Amount,
       sum(Amount) over (
           partition by Currency order by Transaction_Date, Transaction_ID
       ) as Currency_Running_Total
from [Transaction];

--299
select Case_ID, Registered_On,
       count(*) over (order by Registered_On, Case_ID) as Running_Case_Count
from Fraud_Case;

--300
select Case_ID, Amount_Lost,
       avg(Amount_Lost) over () as Overall_Average_Loss
from Fraud_Case;

--301
select Case_ID, Scam_Type_ID, Amount_Lost,
       avg(Amount_Lost) over (partition by Scam_Type_ID) as Type_Average_Loss
from Fraud_Case;

--302
select Transaction_ID, To_Account_ID, Amount,
       max(Amount) over (partition by To_Account_ID) as Account_Max_Amount
from [Transaction];

--303
select Transaction_ID, To_Account_ID, Amount,
       min(Amount) over (partition by To_Account_ID) as Account_Min_Amount
from [Transaction];

--304
select Transaction_ID, To_Account_ID, Amount,
       count(*) over (partition by To_Account_ID) as Account_Txn_Count
from [Transaction];

--305
select Transaction_ID, To_Account_ID, Transaction_Date, Amount,
       lag(Amount) over (
           partition by To_Account_ID order by Transaction_Date, Transaction_ID
       ) as Previous_Amount
from [Transaction];

--306
select Transaction_ID, To_Account_ID, Transaction_Date,
       lead(Transaction_Date) over (
           partition by To_Account_ID order by Transaction_Date, Transaction_ID
       ) as Next_Transaction_Date
from [Transaction];

--307
select Transaction_ID, To_Account_ID, Amount,
       Amount - lag(Amount) over (
           partition by To_Account_ID order by Transaction_Date, Transaction_ID
       ) as Change_From_Previous
from [Transaction];

--308
select Transaction_ID, Currency, Amount,
       100.0 * Amount / nullif(sum(Amount) over (partition by Currency), 0) as Share_Percent
from [Transaction];

--309
select Case_ID, Scam_Type_ID, Amount_Lost,
       100.0 * Amount_Lost /
       nullif(sum(Amount_Lost) over (partition by Scam_Type_ID), 0) as Type_Loss_Percent
from Fraud_Case;

--310
with RankedTransactions as (
    select *, row_number() over (
        partition by To_Account_ID order by Transaction_Date, Transaction_ID
    ) as rn
    from [Transaction]
)
select Transaction_ID, To_Account_ID, Transaction_Date, Amount
from RankedTransactions
where rn = 1;

--311
with RankedTransactions as (
    select *, row_number() over (
        partition by To_Account_ID order by Transaction_Date desc, Transaction_ID desc
    ) as rn
    from [Transaction]
)
select Transaction_ID, To_Account_ID, Transaction_Date, Amount
from RankedTransactions
where rn = 1;

--312
with RankedCases as (
    select *, row_number() over (
        partition by Scam_Type_ID order by Amount_Lost desc, Case_ID
    ) as rn
    from Fraud_Case
)
select Case_ID, Scam_Type_ID, Amount_Lost
from RankedCases
where rn = 1;

--313
with RankedCases as (
    select *, row_number() over (
        partition by Location_ID order by Amount_Lost desc, Case_ID
    ) as rn
    from Fraud_Case
)
select Case_ID, Location_ID, Amount_Lost
from RankedCases
where rn <= 3;

--314
with RankedRisk as (
    select *, row_number() over (
        partition by Risk_Level order by Score desc, Risk_ID
    ) as rn
    from Risk_Score
)
select Risk_ID, Case_ID, Risk_Level, Score
from RankedRisk
where rn <= 2;

--315
select Investigation_ID, Case_ID, Start_Date,
       row_number() over (
           partition by Case_ID order by Start_Date, Investigation_ID
       ) as Investigation_Sequence
from Investigation;

--316
select Alert_ID, Case_ID, Created_At,
       row_number() over (
           partition by Case_ID order by Created_At, Alert_ID
       ) as Alert_Sequence
from Alert;

--317
select Evidence_ID, Case_ID, File_Name,
       count(*) over (partition by Case_ID) as Evidence_Count
from Digital_Evidence;

--318
select Alert_ID, Assigned_To, Severity,
       count(*) over (partition by Assigned_To) as Assigned_Alert_Count
from Alert
where Assigned_To is not null;

--319
select Recovery_ID, Case_ID, Recovered_Amount,
       dense_rank() over (order by Recovered_Amount desc) as Recovery_Rank
from Recovery;

--320
with Workload as (
    select Officer_ID, count(*) as Investigation_Count
    from Investigation
    group by Officer_ID
)
select Officer_ID, Investigation_Count,
       dense_rank() over (order by Investigation_Count desc) as Workload_Rank
from Workload;

--321
select Indicator_ID, Indicator_Value, Risk_Weight,
       rank() over (order by Risk_Weight desc) as Indicator_Rank
from Scam_Indicator;

--322
with AccountCases as (
    select Account_ID, count(*) as Case_Count
    from Case_Suspect_Account
    group by Account_ID
)
select Account_ID, Case_Count,
       dense_rank() over (order by Case_Count desc) as Account_Rank
from AccountCases;

--323
select Case_ID, Registered_On, Amount_Lost,
       Amount_Lost - lag(Amount_Lost) over (
           order by Registered_On, Case_ID
       ) as Difference_From_Previous_Case
from Fraud_Case;

--324
select Recovery_ID, Initiated_On, Recovered_Amount,
       sum(Recovered_Amount) over (
           order by Initiated_On, Recovery_ID
       ) as Running_Recovery
from Recovery;

--325
select Recovery_ID, Case_ID, Recovered_Amount,
       100.0 * Recovered_Amount /
       nullif(sum(Recovered_Amount) over (partition by Case_ID), 0) as Case_Recovery_Percent
from Recovery;

--326
with RankedCases as (
    select Case_ID, Case_Number, Amount_Lost,
           row_number() over (order by Amount_Lost desc, Case_ID) as rn
    from Fraud_Case
)
select Case_ID, Case_Number, Amount_Lost
from RankedCases
where rn <= 10;

--327
with CurrentRisk as (
    select Case_ID, Score, Risk_Level
    from Risk_Score
    where Is_Current = 1
)
select fc.Case_Number, cr.Score, cr.Risk_Level
from Fraud_Case fc
join CurrentRisk cr on cr.Case_ID = fc.Case_ID;

--328
with Losses as (
    select Case_ID, Currency, Amount_Lost
    from Fraud_Case
),
Recoveries as (
    select Case_ID, Currency, sum(Recovered_Amount) as Recovered
    from Recovery
    group by Case_ID, Currency
)
select l.Case_ID, l.Currency, l.Amount_Lost,
       coalesce(r.Recovered, 0) as Recovered
from Losses l
left join Recoveries r
  on r.Case_ID = l.Case_ID and r.Currency = l.Currency;

 --329
 select fc.Case_ID, l.District, fc.Amount_Lost,
       row_number() over (
           partition by l.District order by fc.Amount_Lost desc, fc.Case_ID
       ) as District_Rank
from Fraud_Case fc
join Location l on l.Location_ID = fc.Location_ID;

--330
with TypeLoss as (
    select Scam_Type_ID, Currency, sum(Amount_Lost) as Total_Loss
    from Fraud_Case
    group by Scam_Type_ID, Currency
)
select TypeLoss.*,
       dense_rank() over (
           partition by Currency order by Total_Loss desc
       ) as Loss_Rank
from TypeLoss;

--331
select Risk_ID, Case_ID, Amount_Factor,
       avg(Amount_Factor) over () as Average_Amount_Factor
from Risk_Score
where Is_Current = 1;

--332
select Alert_ID, Severity,
       rank() over (
           order by case Severity
               when 'Critical' then 1
               when 'High' then 2
               when 'Medium' then 3
               else 4
           end
       ) as Severity_Rank
from Alert;

--333
select Case_ID, Case_Number, Priority,
       rank() over (
           order by case Priority
               when 'Critical' then 1
               when 'High' then 2
               when 'Medium' then 3
               when 'Low' then 4
               else 5
           end, Amount_Lost desc
       ) as Priority_Rank
from Fraud_Case;

--334
select Investigation_ID, Start_Date,
       dense_rank() over (order by Start_Date desc) as Start_Date_Rank
from Investigation;

--335
select Evidence_ID, Uploaded_At, File_Size_KB,
       File_Size_KB - lag(File_Size_KB) over (
           order by Uploaded_At, Evidence_ID
       ) as Size_Change_KB
from Digital_Evidence;

--336
select Recovery_ID, Case_ID, Initiated_On,
       lead(Initiated_On) over (
           partition by Case_ID order by Initiated_On, Recovery_ID
       ) as Next_Recovery_Initiated
from Recovery;

--337
select Investigation_ID, Case_ID, Start_Date, End_Date,
       datediff(day, Start_Date, End_Date) as Duration_Days
from Investigation
where End_Date is not null;

--338
select Case_ID, Case_Number, Registered_On, Closed_On,
       datediff(day, Registered_On, Closed_On) as Days_To_Close
from Fraud_Case
where Closed_On is not null;

--339
select Report_ID, Report_Number, Incident_Date, Report_Date,
       datediff(day, Incident_Date, Report_Date) as Reporting_Delay_Days
from Report;

--340
select Recovery_ID, Initiated_On, Completed_On,
       datediff(day, Initiated_On, Completed_On) as Recovery_Duration_Days
from Recovery
where Completed_On is not null;

--341
select fc.Case_ID, fc.Case_Number, fc.Amount_Lost, rs.Score, rs.Risk_Level
from Fraud_Case fc
join Risk_Score rs on rs.Case_ID = fc.Case_ID
where rs.Is_Current = 1
  and rs.Risk_Level in ('High', 'Critical')
  and fc.Amount_Lost > 50000;

 --342
 select t.To_Account_ID, count(distinct t.Case_ID) as Case_Count,
       sum(t.Amount) as Total_Received
from [Transaction] t
group by t.To_Account_ID
having count(distinct t.Case_ID) > 1;

--343
select left(Reference_No, 8) as Reference_Prefix, count(*) as Txn_Count
from [Transaction]
group by left(Reference_No, 8);

--344
select IP_Address, count(*) as Txn_Count, count(distinct Case_ID) as Case_Count
from [Transaction]
where IP_Address is not null
group by IP_Address
having count(*) > 1;

--345
select Source_Bank, Currency, count(*) as Txn_Count, sum(Amount) as Total_Amount
from [Transaction]
where Source_Bank is not null
group by Source_Bank, Currency;

--346
select To_Account_ID, count(*) as High_Value_Count, sum(Amount) as High_Value_Total
from [Transaction]
where Amount > 25000
group by To_Account_ID;

--347
select To_Account_ID, count(*) as Failed_Count, sum(Amount) as Failed_Amount
from [Transaction]
where Status = 'Failed'
group by To_Account_ID;

--348
select Currency, count(*) as Reversed_Count, sum(Amount) as Reversed_Amount
from [Transaction]
where Status = 'Reversed'
group by Currency;

--349
select t.Transaction_ID, t.Case_ID, t.Amount, sa.Account_ID, sa.Bank_Name
from [Transaction] t
join Suspect_Account sa on sa.Account_ID = t.To_Account_ID
where t.Status = 'On Hold';

--350
select sa.Account_ID, sa.Bank_Name, t.Currency,
       count(t.Transaction_ID) as Txn_Count, sum(t.Amount) as Txn_Total
from Suspect_Account sa
join [Transaction] t on t.To_Account_ID = sa.Account_ID
where sa.Account_Status = 'Frozen'
group by sa.Account_ID, sa.Bank_Name, t.Currency;

--351
select sa.Account_ID, sa.Bank_Name, t.Currency,
       count(t.Transaction_ID) as Txn_Count, sum(t.Amount) as Total_Received
from Suspect_Account sa
join [Transaction] t on t.To_Account_ID = sa.Account_ID
where sa.Is_Mule_Account = 1
group by sa.Account_ID, sa.Bank_Name, t.Currency;

--352
select distinct sa.Account_ID, sa.Bank_Name, si.Indicator_Value
from Suspect_Account sa
join Scammer_Indicator sci on sci.Scammer_ID = sa.Scammer_ID
join Scam_Indicator si on si.Indicator_ID = sci.Indicator_ID
where si.Is_Blacklisted = 1;

--353
select Indicator_ID, count(distinct Scammer_ID) as Scammer_Count
from Scammer_Indicator
group by Indicator_ID
having count(distinct Scammer_ID) > 1;

--354
select Scammer_ID, count(*) as Account_Count
from Suspect_Account
where Scammer_ID is not null
group by Scammer_ID
having count(*) > 1;

--355
select Case_ID, count(*) as Indicator_Count
from Case_Scam_Indicator
group by Case_ID
having count(*) > 1;

--356
select Case_ID, count(*) as Method_Count
from Case_Scam_Method
group by Case_ID
having count(*) > 1;

--357
select Case_ID, count(*) as Account_Count
from Case_Suspect_Account
group by Case_ID
having count(*) > 1;

--358
select Case_ID, Indicator_ID, Confidence_Pct
from Case_Scam_Indicator
where Is_Verified = 1 and Confidence_Pct >= 80;

--359
select Scammer_ID, Indicator_ID, Relationship_Type, Confidence_Pct
from Scammer_Indicator
where Is_Verified = 1 and Confidence_Pct >= 80;

--360
select Case_ID, count(*) as Alert_Count
from Alert
group by Case_ID
having count(*) > 1;

--361
select Case_ID, count(*) as Investigation_Count
from Investigation
group by Case_ID
having count(*) > 1;

--362
select Case_ID, count(*) as Evidence_Count
from Digital_Evidence
group by Case_ID
having count(*) >= 3;

--363
select Case_A_ID as Case_ID from Case_Relation
union
select Case_B_ID as Case_ID from Case_Relation;

--364
select Relation_ID, Case_A_ID, Case_B_ID, Relation_Type, Similarity_Score
from Case_Relation
where Is_Verified = 1;

--365
select Relation_ID, Case_A_ID, Case_B_ID, Relation_Type, Similarity_Score
from Case_Relation
where Similarity_Score >= 80;

--366
select Case_A_ID, Case_B_ID, Common_Account_ID, Similarity_Score
from Case_Relation
where Relation_Type = 'Same Account';

--367
select Case_A_ID, Case_B_ID, Common_Indicator_ID, Similarity_Score
from Case_Relation
where Relation_Type = 'Same Indicator';

--368
select Relation_ID, Case_A_ID, Case_B_ID, Similarity_Score
from Case_Relation
where Relation_Type = 'Same Scammer';

--369
select Relation_ID, Case_A_ID, Case_B_ID, Similarity_Score
from Case_Relation
where Relation_Type = 'Same Method';

--370
select Relation_ID, Case_A_ID, Case_B_ID, Similarity_Score
from Case_Relation
where Relation_Type = 'Same Gang';

--371
select distinct fc.Case_ID, fc.Case_Number, rs.Score, de.Evidence_ID
from Fraud_Case fc
join Risk_Score rs on rs.Case_ID = fc.Case_ID
join Digital_Evidence de on de.Case_ID = fc.Case_ID
where rs.Is_Current = 1
  and rs.Risk_Level = 'Critical'
  and de.Is_Verified = 0;

 --372
 select fc.Case_Number, fc.Amount_Lost, r.Recovered_Amount, r.Status
from Fraud_Case fc
join Recovery r on r.Case_ID = fc.Case_ID
where fc.Amount_Lost > 50000
  and r.Status in ('Initiated', 'Partial');

  --373
  select fc.Case_ID, fc.Case_Number, fc.Currency, fc.Amount_Lost,
       coalesce(x.Recovered_Total, 0) as Recovered_Total
from Fraud_Case fc
left join (
    select Case_ID, Currency, sum(Recovered_Amount) as Recovered_Total
    from Recovery
    group by Case_ID, Currency
) x on x.Case_ID = fc.Case_ID and x.Currency = fc.Currency
where coalesce(x.Recovered_Total, 0) < fc.Amount_Lost;

--374
select fc.Case_ID, fc.Case_Number, fc.Currency, fc.Amount_Lost,
       fc.Amount_Lost - coalesce(x.Recovered_Total, 0) as Remaining_Loss
from Fraud_Case fc
left join (
    select Case_ID, Currency, sum(Recovered_Amount) as Recovered_Total
    from Recovery
    group by Case_ID, Currency
) x on x.Case_ID = fc.Case_ID and x.Currency = fc.Currency;

--375
select fc.Case_ID, fc.Case_Number, fc.Currency,
       100.0 * coalesce(x.Recovered_Total, 0) /
       nullif(fc.Amount_Lost, 0) as Recovery_Percent
from Fraud_Case fc
left join (
    select Case_ID, Currency, sum(Recovered_Amount) as Recovered_Total
    from Recovery
    group by Case_ID, Currency
) x on x.Case_ID = fc.Case_ID and x.Currency = fc.Currency;

--376
select To_Account_ID, Case_ID, count(*) as Txn_Count, sum(Amount) as Total_Amount
from [Transaction]
group by To_Account_ID, Case_ID
having count(*) > 1;

--377
select To_Account_ID, count(distinct cast(Transaction_Date as date)) as Active_Days
from [Transaction]
group by To_Account_ID
having count(distinct cast(Transaction_Date as date)) > 1;

--378
select Case_ID, count(distinct Source_Bank) as Source_Bank_Count
from [Transaction]
where Source_Bank is not null
group by Case_ID
having count(distinct Source_Bank) > 1;

--379
select Case_ID, count(distinct Transaction_Type) as Transaction_Type_Count
from [Transaction]
group by Case_ID
having count(distinct Transaction_Type) > 1;

--380
select Case_ID, Score, Amount_Factor, Repeat_Pattern_Factor,
       Indicator_Match_Factor, Victim_Vulnerability_Factor
from Risk_Score
where Is_Current = 1 and Score >= 70;

--381
select Case_ID, Score, Repeat_Pattern_Factor, Risk_Level
from Risk_Score
where Is_Current = 1 and Repeat_Pattern_Factor >= 50;

--382
select Case_ID, Score, Indicator_Match_Factor, Risk_Level
from Risk_Score
where Is_Current = 1 and Indicator_Match_Factor >= 50;

--383
select Case_ID, Score, Victim_Vulnerability_Factor, Risk_Level
from Risk_Score
where Is_Current = 1 and Victim_Vulnerability_Factor >= 50;

--384
select Case_ID, Score, Risk_Level, Assessed_By, Assessment_Date
from Risk_Score
where Assessment_Type = 'Manual'
  and Is_Current = 1
  and Risk_Level in ('High', 'Critical');

 --385
 select Case_ID, Score, Risk_Level, Model_Version
from Risk_Score
where Assessment_Type = 'Auto'
  and Is_Current = 1
  and Risk_Level in ('High', 'Critical');

  --386
  select Alert_ID, Case_ID, Severity, Status, Created_At
from Alert
where Severity in ('High', 'Critical')
  and Status in ('New', 'Acknowledged');

  --387
  select Alert_ID, Case_ID, Alert_Type, Severity, Resolution_Notes
from Alert
where Status = 'False Positive';

--388
select Alert_ID, Case_ID, Alert_Type, Resolved_At, Resolution_Notes
from Alert
where Status = 'Resolved' and Resolution_Notes is not null;

--389
select Investigation_ID, Case_ID, Start_Date, End_Date,
       datediff(day, Start_Date, End_Date) as Duration_Days
from Investigation
where End_Date is not null
  and datediff(day, Start_Date, End_Date) >= 30;

 --390
 select Report_ID, Report_Number, Incident_Date, Report_Date,
       datediff(day, Incident_Date, Report_Date) as Delay_Days
from Report
where Incident_Date is not null
  and datediff(day, Incident_Date, Report_Date) > 7;

  --391
  select Evidence_ID, Case_ID, Evidence_Type, File_Name, File_Size_KB
from Digital_Evidence
where File_Size_KB > 1000;

--392
select Evidence_ID, File_Name, File_Extension, File_Hash, Uploaded_At
from Digital_Evidence
order by Uploaded_At desc;

--393
select Evidence_ID, Case_ID, Evidence_Type, Collected_On
from Digital_Evidence
where Collected_On is not null and Is_Verified = 0;

--394
select Evidence_ID, Case_ID, File_Name, Source, Is_Confidential
from Digital_Evidence
where Source = 'Public' and Is_Confidential = 1;

--395
select Payment_Method_ID, Method_Name, Dispute_Window_Days, Is_Reversible
from Payment_Method
where Dispute_Window_Days <= 7;

--396
select Payment_Method_ID, Method_Name, Provider, Requires_OTP
from Payment_Method
where Requires_OTP = 1;

--397
select Payment_Method_ID, Method_Name, Per_Txn_Limit, Daily_Limit
from Payment_Method
where Per_Txn_Limit > 50000;

--398
select Method_ID, Method_Name, Detection_Difficulty, Countermeasure
from Scam_Method
where Detection_Difficulty = 'High';

--399
select Method_ID, Method_Name, Typical_Duration_Minutes
from Scam_Method
order by Typical_Duration_Minutes desc;

--400
select Scam_Type_ID, Type_Name, Risk_Level, Avg_Loss_Estimate
from Scam_Type
where Risk_Level in ('High', 'Critical')
order by Avg_Loss_Estimate desc;

--401
select Indicator_Value, count(*) as Value_Count
from Scam_Indicator
group by Indicator_Value
having count(*) > 1;

--402
select Indicator_ID, Indicator_Value, Risk_Weight, Verified_At
from Scam_Indicator
where Is_Suspicious = 1 and Verified_At is null;

--403
select Indicator_ID, Indicator_Value, Is_Blacklisted, Blacklisted_On
from Scam_Indicator
where Is_Blacklisted = 1 and Blacklisted_On is null;

--404
select Account_ID, Bank_Name, Account_Status, Frozen_On
from Suspect_Account
where Account_Status = 'Frozen' and Frozen_On is null;

--405
select Recovery_ID, Case_ID, Status, Completed_On
from Recovery
where Status = 'Completed' and Completed_On is null;

--406
select Alert_ID, Case_ID, Status, Resolved_At
from Alert
where Status = 'Resolved' and Resolved_At is null;

--407
select Case_ID, Case_Number, Closed_On, Closure_Remarks
from Fraud_Case
where Closed_On is not null and Closure_Remarks is null;

--408
select Report_ID, Report_Number, Is_Duplicate, Remarks
from Report
where Is_Duplicate = 1;

--409
select Relation_ID, Case_A_ID, Case_B_ID, Relation_Type, Similarity_Score
from Case_Relation
where Is_Verified = 0;

--410
select Recovery_ID, Case_ID, Recovered_Amount, Status, Initiated_On
from Recovery
where Status in ('Initiated', 'Partial');

--411
select
    (select count(*) from Fraud_Case) as Total_Cases,
    (select count(*) from Fraud_Case where Amount_Lost > 50000) as High_Loss_Cases,
    (select count(*) from Fraud_Case where Closed_On is null) as Cases_Not_Closed;

--412
select
    count(*) as Total_Transactions,
    sum(case when Status = 'Success' then 1 else 0 end) as Successful_Count,
    sum(case when Status = 'Failed' then 1 else 0 end) as Failed_Count,
    sum(case when Status = 'Reversed' then 1 else 0 end) as Reversed_Count
from [Transaction];

--413
select
    count(*) as Total_Alerts,
    sum(case when Status in ('New', 'Acknowledged') then 1 else 0 end) as Unresolved_Alerts,
    sum(case when Severity = 'Critical' then 1 else 0 end) as Critical_Alerts
from Alert;

--414
select Currency,
       sum(Recovered_Amount) as Total_Recovered,
       sum(case when Status = 'Completed' then 1 else 0 end) as Completed_Count
from Recovery
group by Currency;

--415
select
    count(*) as Current_Assessments,
    sum(case when Risk_Level = 'Critical' then 1 else 0 end) as Critical_Count,
    sum(case when Risk_Level = 'High' then 1 else 0 end) as High_Count,
    sum(case when Risk_Level = 'Medium' then 1 else 0 end) as Medium_Count,
    sum(case when Risk_Level = 'Low' then 1 else 0 end) as Low_Count
from Risk_Score
where Is_Current = 1;

--416
select
    count(*) as Total_Victims,
    sum(case when Consent_To_Share_Data = 1 then 1 else 0 end) as Consented_Victims,
    sum(case when Is_Identity_Verified = 1 then 1 else 0 end) as Verified_Victims
from Victim;

--417
select State,
       count(*) as Location_Count,
       sum(case when Is_High_Risk_Zone = 1 then 1 else 0 end) as High_Risk_Locations
from Location
group by State;

--418
select Category,
       count(*) as Method_Count,
       sum(case when Uses_Social_Engineering = 1 then 1 else 0 end) as Social_Engineering_Count,
       sum(case when Uses_Malware = 1 then 1 else 0 end) as Malware_Count
from Scam_Method
group by Category;

--419
select Category,
       count(*) as Method_Count,
       sum(case when Is_Reversible = 1 then 1 else 0 end) as Reversible_Count,
       sum(case when Requires_OTP = 1 then 1 else 0 end) as Otp_Required_Count
from Payment_Method
group by Category;

--420
select Evidence_Type,
       count(*) as Total_Count,
       sum(case when Is_Verified = 1 then 1 else 0 end) as Verified_Count,
       sum(case when Is_Verified = 0 then 1 else 0 end) as Unverified_Count
from Digital_Evidence
group by Evidence_Type;

--421
with RecoveryByCase as (
    select Case_ID, Currency, sum(Recovered_Amount) as Recovered_Total
    from Recovery
    group by Case_ID, Currency
)
select fc.Case_ID, fc.Case_Number, fc.Currency, fc.Amount_Lost,
       coalesce(r.Recovered_Total, 0) as Recovered_Total,
       fc.Amount_Lost - coalesce(r.Recovered_Total, 0) as Remaining_Amount
from Fraud_Case fc
left join RecoveryByCase r
  on r.Case_ID = fc.Case_ID and r.Currency = fc.Currency;

  --422
  select st.Type_Name, fc.Currency,
       count(*) as Case_Count,
       sum(fc.Amount_Lost) as Total_Loss,
       avg(fc.Amount_Lost) as Average_Loss
from Fraud_Case fc
join Scam_Type st on st.Scam_Type_ID = fc.Scam_Type_ID
group by st.Type_Name, fc.Currency;

--423
select l.State, l.District, fc.Currency,
       count(fc.Case_ID) as Case_Count,
       sum(fc.Amount_Lost) as Total_Loss
from Location l
join Fraud_Case fc on fc.Location_ID = l.Location_ID
group by l.State, l.District, fc.Currency;

--424
select o.Full_Name, i.Status, count(*) as Investigation_Count
from Officer o
join Investigation i on i.Officer_ID = o.Officer_ID
group by o.Full_Name, i.Status;

--425
select Alert_ID, Case_ID, Created_At, Acknowledged_At,
       datediff(minute, Created_At, Acknowledged_At) as Minutes_To_Acknowledge
from Alert
where Acknowledged_At is not null;

--426
select Alert_ID, Case_ID, Created_At, Resolved_At,
       datediff(hour, Created_At, Resolved_At) as Hours_To_Resolve
from Alert
where Resolved_At is not null;

--427
select fc.Case_Number, cs.Status_Name, fc.Registered_On, fc.Closed_On,
       datediff(day, fc.Registered_On, fc.Closed_On) as Days_To_Close
from Fraud_Case fc
join Case_Status cs on cs.Status_ID = fc.Status_ID
where fc.Closed_On is not null;

--428
select Investigation_ID, Case_ID, Start_Date,
       datediff(day, Start_Date, cast(getdate() as date)) as Open_Days
from Investigation
where End_Date is null;

--429
select Recovery_ID, Case_ID, Initiated_On, Completed_On,
       datediff(day, Initiated_On, Completed_On) as Recovery_Days
from Recovery
where Completed_On is not null;

--430
select Report_ID, Report_Number, Report_Date, Acknowledged_At,
       datediff(hour, cast(Report_Date as datetime), Acknowledged_At) as Acknowledge_Delay_Hours
from Report
where Acknowledged_At is not null;

--431
select year(Report_Date) as Report_Year,
       month(Report_Date) as Report_Month,
       count(*) as Report_Count
from Report
group by year(Report_Date), month(Report_Date)
order by Report_Year, Report_Month;

--432
select year(Registered_On) as Reg_Year,
       month(Registered_On) as Reg_Month,
       Currency,
       count(*) as Case_Count,
       sum(Amount_Lost) as Total_Loss
from Fraud_Case
group by year(Registered_On), month(Registered_On), Currency
order by Reg_Year, Reg_Month;

--433
select year(Transaction_Date) as Txn_Year,
       month(Transaction_Date) as Txn_Month,
       Currency,
       count(*) as Txn_Count,
       sum(Amount) as Total_Amount
from [Transaction]
group by year(Transaction_Date), month(Transaction_Date), Currency
order by Txn_Year, Txn_Month;

--434
select year(Initiated_On) as Recovery_Year,
       month(Initiated_On) as Recovery_Month,
       Currency,
       sum(Recovered_Amount) as Total_Recovered
from Recovery
group by year(Initiated_On), month(Initiated_On), Currency
order by Recovery_Year, Recovery_Month;

--435
select year(Created_At) as Alert_Year,
       month(Created_At) as Alert_Month,
       count(*) as Alert_Count
from Alert
group by year(Created_At), month(Created_At)
order by Alert_Year, Alert_Month;

--436
select year(Uploaded_At) as Upload_Year,
       month(Uploaded_At) as Upload_Month,
       count(*) as File_Count,
       sum(File_Size_KB) as Total_Size_KB
from Digital_Evidence
group by year(Uploaded_At), month(Uploaded_At)
order by Upload_Year, Upload_Month;

--437
select year(Start_Date) as Start_Year,
       month(Start_Date) as Start_Month,
       count(*) as Investigation_Count
from Investigation
group by year(Start_Date), month(Start_Date)
order by Start_Year, Start_Month;

--438
select Trend_Indicator, Category, count(*) as Scam_Type_Count
from Scam_Type
group by Trend_Indicator, Category
order by Scam_Type_Count desc;

--439
select Category, Typical_Target_Group, count(*) as Scam_Type_Count
from Scam_Type
group by Category, Typical_Target_Group
order by Category, Scam_Type_Count desc;

--440
select Risk_Level, avg(Avg_Loss_Estimate) as Average_Estimated_Loss
from Scam_Type
group by Risk_Level;

--441
select Threat_Level, count(*) as Scammer_Count
from Scammer_Profile
group by Threat_Level;

--442
select Status, count(*) as Profile_Count
from Scammer_Profile
group by Status;

--443
select Risk_Level, Account_Status, count(*) as Account_Count
from Suspect_Account
group by Risk_Level, Account_Status;

--444
select
    count(*) as Total_Accounts,
    sum(case when Is_Mule_Account = 1 then 1 else 0 end) as Mule_Accounts,
    100.0 * sum(case when Is_Mule_Account = 1 then 1 else 0 end)
        / nullif(count(*), 0) as Mule_Percent
from Suspect_Account;

--445
select
    count(*) as Total_Evidence,
    sum(case when Is_Verified = 1 then 1 else 0 end) as Verified_Count,
    100.0 * sum(case when Is_Verified = 1 then 1 else 0 end)
        / nullif(count(*), 0) as Verified_Percent
from Digital_Evidence;

--446
select
    count(*) as Total_Recoveries,
    sum(case when Status = 'Completed' then 1 else 0 end) as Completed_Count,
    100.0 * sum(case when Status = 'Completed' then 1 else 0 end)
        / nullif(count(*), 0) as Completion_Percent
from Recovery;

--447
select
    count(*) as Total_Alerts,
    sum(case when Status = 'False Positive' then 1 else 0 end) as False_Positive_Count,
    100.0 * sum(case when Status = 'False Positive' then 1 else 0 end)
        / nullif(count(*), 0) as False_Positive_Percent
from Alert;

--448
select
    count(*) as Total_Transactions,
    sum(case when Status = 'Success' then 1 else 0 end) as Success_Count,
    100.0 * sum(case when Status = 'Success' then 1 else 0 end)
        / nullif(count(*), 0) as Success_Percent
from [Transaction];

--449
select
    count(*) as Total_Reports,
    sum(case when Is_Duplicate = 1 then 1 else 0 end) as Duplicate_Count,
    100.0 * sum(case when Is_Duplicate = 1 then 1 else 0 end)
        / nullif(count(*), 0) as Duplicate_Percent
from Report;

--450
select Model_Version, Risk_Level, count(*) as Assessment_Count
from Risk_Score
where Is_Current = 1
group by Model_Version, Risk_Level;

--451
select Case_ID, Score,
       case
           when Score >= 80 then 'Very High'
           when Score >= 60 then 'High'
           when Score >= 40 then 'Medium'
           else 'Low'
       end as Score_Band
from Risk_Score
where Is_Current = 1;

--452
select Case_ID, Amount_Lost,
       case
           when Amount_Lost >= 100000 then 'Large'
           when Amount_Lost >= 25000 then 'Medium'
           else 'Small'
       end as Loss_Band
from Fraud_Case;

--453
select Recovery_ID, Case_ID, Status,
       case Status
           when 'Completed' then 'Recovery Finished'
           when 'Partial' then 'Partially Recovered'
           when 'Rejected' then 'Recovery Rejected'
           else 'Recovery In Progress'
       end as Recovery_Outcome
from Recovery;

--454
select Alert_ID, Case_ID, Severity, Status,
       case
           when Severity = 'Critical' and Status = 'New' then 'Immediate Review'
           when Severity = 'High' and Status in ('New', 'Acknowledged') then 'Urgent Review'
           when Status = 'Resolved' then 'Completed Review'
           else 'Standard Review'
       end as Review_Priority
from Alert;

--455
select Investigation_ID, Case_ID, Start_Date, End_Date,
       case
           when End_Date is null then 'Open'
           else 'Ended'
       end as Duration_Status
from Investigation;

--456
select Victim_ID, Full_Name,
       case
           when Is_Identity_Verified = 1 then 'Verified'
           else 'Not Verified'
       end as Identity_Status
from Victim;

--457
select Evidence_ID, File_Name,
       case
           when Is_Confidential = 1 then 'Confidential'
           else 'Non-Confidential'
       end as Confidentiality_Status
from Digital_Evidence;

--458
select Transaction_ID, Amount, Status,
       case
           when Status = 'Success' then 'Processed'
           when Status = 'Reversed' then 'Reversed'
           when Status = 'Failed' then 'Failed'
           else 'Pending Review'
       end as Transaction_Outcome
from [Transaction];

--459
select Payment_Method_ID, Method_Name,
       case
           when Is_Reversible = 1 then 'Reversible'
           else 'Not Reversible'
       end as Reversibility
from Payment_Method;

--460
select Method_ID, Method_Name, Uses_Malware, Uses_Social_Engineering,
       case
           when Uses_Malware = 1 and Uses_Social_Engineering = 1 then 'Combined Technique'
           when Uses_Malware = 1 then 'Malware-Based'
           when Uses_Social_Engineering = 1 then 'Social-Engineering-Based'
           else 'Other Technique'
       end as Technique_Group
from Scam_Method;

--461
select distinct Category
from Scam_Type
order by Category;

--462
select Case_ID from Fraud_Case
union
select Case_ID from Case_Timeline;

--463
select Case_ID from Fraud_Case
union all
select Case_ID from Case_Timeline;

--464
select Case_ID from Fraud_Case
intersect
select Case_ID from Case_Timeline;

--465
select Case_ID from Fraud_Case
except
select Case_ID from Case_Timeline;

--466
select Case_Number + ' | Loss: ' +
       cast(Amount_Lost as varchar(30)) as Case_Summary
from Fraud_Case;

--467
select Transaction_ID, cast(Transaction_Date as date) as Transaction_Day
from [Transaction];

--468
select Report_ID, year(Report_Date) as Report_Year,
       month(Report_Date) as Report_Month
from Report;

--469
select Investigation_ID, Case_ID,
       coalesce(Remarks, 'No remarks recorded') as Display_Remarks
from Investigation;

--470
select Recovery_ID, Case_ID,
       coalesce(convert(varchar(10), Recovery_Date, 23), 'Not recorded') as Recovery_Date_Display
from Recovery;

--471
select Case_ID, Case_Number, Description, Closure_Remarks
from Fraud_Case
where Description is null or Closure_Remarks is null;

--472
select Report_ID, Report_Number, Acknowledged_By, Acknowledged_At
from Report
where Acknowledged_At is null;

--473
select Case_ID, Case_Number, Closed_On, Closure_Remarks
from Fraud_Case
where Closed_On is null and Closure_Remarks is not null;

--474
select Risk_ID, Case_ID, Score, Risk_Level
from Risk_Score
where Is_Current = 1
  and (
      (Score >= 80 and Risk_Level not in ('High', 'Critical'))
      or (Score < 40 and Risk_Level = 'Critical')
  );

  --465
  with TransactionTotals as (
    select Case_ID, Currency, sum(Amount) as Total_Transaction_Amount
    from [Transaction]
    group by Case_ID, Currency
)
select fc.Case_Number, fc.Currency, fc.Amount_Lost,
       coalesce(tt.Total_Transaction_Amount, 0) as Total_Transaction_Amount
from Fraud_Case fc
left join TransactionTotals tt
  on tt.Case_ID = fc.Case_ID and tt.Currency = fc.Currency;

  --476
  select Case_ID, count(distinct Alert_Type) as Different_Alert_Types
from Alert
group by Case_ID
having count(distinct Alert_Type) > 1;

--477
select Case_ID, count(distinct Recovery_Method) as Recovery_Method_Count
from Recovery
group by Case_ID
having count(distinct Recovery_Method) > 1;

--478
select Case_ID, count(distinct Source) as Evidence_Source_Count
from Digital_Evidence
group by Case_ID
having count(distinct Source) > 1;

--479
select fc.Case_ID, fc.Case_Number, fc.Priority
from Fraud_Case fc
where fc.Priority = 'High'
  and not exists (
      select 1 from Investigation i
      where i.Case_ID = fc.Case_ID
  );

  --480
  select fc.Case_ID, fc.Case_Number
from Fraud_Case fc
where not exists (
    select 1 from Risk_Score rs
    where rs.Case_ID = fc.Case_ID and rs.Is_Current = 1
);

--481
select
    (select isnull(max(Alert_ID), 0) + 1 from Alert) as Proposed_Alert_ID,
    (select min(Case_ID) from Fraud_Case) as Proposed_Case_ID,
    'Pattern Match' as Alert_Type,
    'Medium' as Severity;

--482
begin transaction;

insert into Alert (
    Alert_ID, Case_ID, Alert_Type, Severity, Title, Message,
    Triggered_By, Status, Created_At
)
select
    (select isnull(max(Alert_ID), 0) + 1 from Alert),
    (select min(Case_ID) from Fraud_Case),
    'Pattern Match', 'Medium',
    'SQL Practice Test Alert',
    'Temporary alert created for SQL practice only.',
    'Officer', 'New', getdate()
where exists (select 1 from Fraud_Case);

select * from Alert where Title = 'SQL Practice Test Alert';

rollback transaction;

--483
select Report_ID, Report_Number, Remarks
from Report
where Report_ID = 1;

--484
begin transaction;

update Report
set Remarks = 'Temporary SQL practice update'
output inserted.Report_ID, inserted.Remarks
where Report_ID = 1;

rollback transaction;

--485
select Alert_ID, Case_ID, Status, Updated_At
from Alert
where Alert_ID = 1;

--486
begin transaction;

update Alert
set Status = 'Acknowledged',
    Acknowledged_At = getdate(),
    Updated_At = getdate()
output inserted.Alert_ID, inserted.Status, inserted.Acknowledged_At
where Alert_ID = 1
  and Status = 'New';

rollback transaction;

--487
select Risk_ID, Case_ID, Score, Risk_Level, Reason
from Risk_Score
where Risk_ID = 1;

--488
begin transaction;

update Risk_Score
set Reason = 'Temporary SQL practice note'
output inserted.Risk_ID, inserted.Case_ID, inserted.Reason
where Risk_ID = 1;

rollback transaction;

--489
select Timeline_ID, Case_ID, Event_Type, Event_Title
from Case_Timeline
where Timeline_ID = 100;

--490
begin transaction;

delete from Case_Timeline
output deleted.Timeline_ID, deleted.Case_ID, deleted.Event_Type
where Timeline_ID = 100;

rollback transaction;

--491
select Case_ID, Indicator_ID, Found_In, Confidence_Pct
from Case_Scam_Indicator
where Case_ID = 1 and Indicator_ID = 1;

--492
begin transaction;

delete from Case_Scam_Indicator
output deleted.Case_ID, deleted.Indicator_ID
where Case_ID = 1 and Indicator_ID = 1;

rollback transaction;

--493
select Case_ID, Method_ID, Is_Primary_Method, Confidence_Pct
from Case_Scam_Method
where Case_ID = 1 and Method_ID = 1;

--494
begin transaction;

delete from Case_Scam_Method
output deleted.Case_ID, deleted.Method_ID
where Case_ID = 1 and Method_ID = 1;

rollback transaction;

--495
select Recovery_ID, Case_ID, Status, Remarks
from Recovery
where Recovery_ID = 1;

--496
begin transaction;

update Recovery
set Remarks = 'Temporary SQL practice note'
output inserted.Recovery_ID, inserted.Remarks
where Recovery_ID = 1;

rollback transaction;

--497
select Transaction_ID, Case_ID, Amount, Status, Description
from [Transaction]
where Transaction_ID = 1;

--498
begin transaction;

update [Transaction]
set Description = 'Temporary SQL practice description'
output inserted.Transaction_ID, inserted.Description
where Transaction_ID = 1;

rollback transaction;

--499
select Recovery_ID, Case_ID, Transaction_ID, Recovered_Amount, Status
from Recovery
where Recovery_ID = 70;

--500
begin transaction;

delete from Recovery
output deleted.Recovery_ID, deleted.Case_ID, deleted.Recovered_Amount
where Recovery_ID = 70;

rollback transaction;


