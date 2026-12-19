-- Public portfolio demo: contact values are synthetic; original schema and relationships retained.
-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: 19.07.2023 klo 15:20
-- Palvelimen versio: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `vetclinic`
--

-- --------------------------------------------------------

--
-- Rakenne taululle `appointment_history`
--

CREATE TABLE `appointment_history` (
  `id_appointment_history` int(11) NOT NULL,
  `date` datetime NOT NULL,
  `purpose` varchar(50) NOT NULL,
  `notes` varchar(100) DEFAULT NULL,
  `id_vet` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Vedos taulusta `appointment_history`
--

INSERT INTO `appointment_history` (`id_appointment_history`, `date`, `purpose`, `notes`, `id_vet`) VALUES
(1, '2023-06-01 09:00:00', 'Follow-up after surgery', NULL, 1),
(2, '2023-02-20 09:00:00', 'Eye Surgery', 'Left eye surgery', 4),
(3, '2022-11-08 08:30:00', 'Emergency', 'Had been bitten by a snake', 3),
(4, '2021-03-11 13:00:00', 'Grooming', 'Nail trimming', 4),
(5, '2023-01-15 14:00:00', 'Medical adjustments', NULL, 10),
(6, '2022-02-10 12:00:00', 'Injury', 'Fallen off a balcony, possible broken right hind leg', 5),
(7, '2022-04-01 16:30:00', 'Internal surgery', 'Surgery to remove a toy from intestines', 2),
(8, '2020-09-22 13:30:00', 'Injury', 'Small head wound', 5),
(9, '2022-07-05 10:00:00', 'Behavior consultation', NULL, 6),
(10, '2022-10-16 11:30:00', 'Yearly check-up', NULL, 9);

-- --------------------------------------------------------

--
-- Rakenne taululle `diagnosis`
--

CREATE TABLE `diagnosis` (
  `id_diagnosis` int(11) NOT NULL,
  `diagnosis_name` varchar(100) NOT NULL,
  `date` date NOT NULL,
  `notes` varchar(200) DEFAULT NULL,
  `id_medical_history` int(11) DEFAULT NULL,
  `id_vet` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Vedos taulusta `diagnosis`
--

INSERT INTO `diagnosis` (`id_diagnosis`, `diagnosis_name`, `date`, `notes`, `id_medical_history`, `id_vet`) VALUES
(1, 'Ear Infection', '2023-05-17', 'Prescribed antibiotics', 1, 1),
(2, 'Fractured Leg', '2023-05-17', 'Recommend surgery', 2, 2),
(3, 'Allergic Reaction', '2023-05-17', NULL, 3, 3),
(4, 'Gastrointestinal Upset', '2023-05-17', 'Prescribed special diet', 4, 4),
(5, 'Skin Infection', '2023-05-17', NULL, 5, 5),
(6, 'Bladder Stones', '2023-05-17', 'Scheduled surgery', 6, 6),
(7, 'Dental Disease', '2023-05-17', 'Recommended teeth cleaning', 7, 7),
(8, 'Eye Inflammation', '2023-05-17', NULL, 8, 8),
(9, 'Arthritis', '2023-05-17', 'Prescribed pain medication', 9, 9),
(10, 'Respiratory Infection', '2023-05-17', 'Prescribed antibiotics', 10, 10);

-- --------------------------------------------------------

--
-- Rakenne taululle `laboratory_tests`
--

CREATE TABLE `laboratory_tests` (
  `id_laboratory_tests` int(11) NOT NULL,
  `test_name` varchar(50) NOT NULL,
  `date` date NOT NULL,
  `notes` varchar(200) DEFAULT NULL,
  `id_medical_history` int(11) DEFAULT NULL,
  `id_vet` int(11) DEFAULT NULL,
  `id_vet_tech` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Vedos taulusta `laboratory_tests`
--

INSERT INTO `laboratory_tests` (`id_laboratory_tests`, `test_name`, `date`, `notes`, `id_medical_history`, `id_vet`, `id_vet_tech`) VALUES
(1, 'Blood Count', '2023-05-17', 'Results pending', 1, 1, 1),
(2, 'Urinalysis', '2023-05-17', NULL, 2, 2, 2),
(3, 'X-Ray', '2023-05-17', 'Fracture detected', 3, 3, 3),
(4, 'Skin Scraping', '2023-05-17', NULL, 4, 4, 4),
(5, 'Fecal Examination', '2023-05-17', 'Parasite eggs found', 5, 5, 5),
(6, 'Ultrasound', '2023-05-17', NULL, 6, 6, 6),
(7, 'Dental X-Ray', '2023-05-17', NULL, 7, 7, 7),
(8, 'Eye Pressure Test', '2023-05-17', NULL, 8, 8, 8),
(9, 'Joint Fluid Analysis', '2023-05-17', 'Inflammation detected', 9, 9, 9),
(10, 'Respiratory Panel', '2023-05-17', 'Results pending', 10, 10, 10);

-- --------------------------------------------------------

--
-- Rakenne taululle `medical_history`
--

CREATE TABLE `medical_history` (
  `id_medical_history` int(11) NOT NULL,
  `allergies` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Vedos taulusta `medical_history`
--

INSERT INTO `medical_history` (`id_medical_history`, `allergies`) VALUES
(1, 'Dairy products'),
(2, NULL),
(3, 'Fleas'),
(4, NULL),
(5, NULL),
(6, NULL),
(7, 'Pollen'),
(8, NULL),
(9, NULL),
(10, NULL);

-- --------------------------------------------------------

--
-- Rakenne taululle `owner`
--

CREATE TABLE `owner` (
  `id_owner` int(11) NOT NULL,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(45) DEFAULT NULL,
  `phone` char(8) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Vedos taulusta `owner`
--

INSERT INTO `owner` (`id_owner`, `first_name`, `last_name`, `email`, `phone`) VALUES
(1, 'Alice', 'Example', 'alice.example@example.invalid', '000-0000'),
(2, 'Emily', 'Johnson', 'emily.johnson@example.invalid', '000-0000'),
(3, 'Michael', 'Williams', 'michael.williams@example.invalid', '000-0000'),
(4, 'Andy', 'Rogers', 'andy.rogers@example.invalid', '000-0000'),
(5, 'Sam', 'Williams', 'sam.williams@example.invalid', '000-0000'),
(6, 'Jessica', 'Taylor', 'jessica.taylor@example.invalid', '000-0000'),
(7, 'Brian', 'Davis', 'brian.davis@example.invalid', '000-0000'),
(8, 'Amanda', 'Wilson', 'amanda.wilson@example.invalid', '000-0000'),
(9, 'Daniel', 'Miller', 'daniel.miller@example.invalid', '000-0000'),
(10, 'Hannah', 'Anderson', 'hannah.anderson@example.invalid', '000-0000'),
(14, 'Ashley', 'Spears', 'ashley.spears@example.invalid', '000-0000');

-- --------------------------------------------------------

--
-- Rakenne taululle `pet`
--

CREATE TABLE `pet` (
  `id_pet` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `birth_date` date NOT NULL,
  `species` varchar(50) NOT NULL,
  `breed` varchar(50) DEFAULT NULL,
  `notes` longtext DEFAULT NULL,
  `id_owner` int(11) DEFAULT NULL,
  `id_medical_history` int(11) DEFAULT NULL,
  `id_appointment_history` int(11) DEFAULT NULL,
  `id_vet` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Vedos taulusta `pet`
--

INSERT INTO `pet` (`id_pet`, `name`, `birth_date`, `species`, `breed`, `notes`, `id_owner`, `id_medical_history`, `id_appointment_history`, `id_vet`) VALUES
(1, 'Max', '2019-05-12', 'Dog', 'Labrador Retriever', 'Has a history of eating cat food and vomiting', 1, 1, 1, 1),
(2, 'Bella', '2020-03-18', 'Cat', 'Siamese', NULL, 2, 2, 2, 2),
(3, 'Starry', '2021-07-04', 'Dog', 'Golden Retriever', 'Minor injury on left paw', 3, 3, 3, 3),
(4, 'Lucy', '2018-11-02', 'Dog', 'German Shepherd', 'Has a history of anxiety, handle gently while examining.', 4, 4, 4, 4),
(5, 'Oscar', '2017-12-05', 'Cat', 'British Shorthair', 'Very timid, hates vets', 5, 5, 5, 5),
(6, 'Milo', '2022-01-10', 'Cat', 'Maine Coon', NULL, 6, 6, 6, 6),
(7, 'Luna', '2020-09-20', 'Dog', 'Siberian Husky', NULL, 7, 7, 7, 7),
(8, 'Cooper', '2021-04-25', 'Turtle', NULL, 'Minor scratch on head from fighting a fellow turtle', 8, 8, 8, 8),
(9, 'Lola', '2022-06-15', 'Dog', 'French Bulldog', 'She is pregnant', 9, 9, 9, 9),
(10, 'Rocky', '2020-08-10', 'Cat', 'Mixed breed', NULL, 10, 10, 10, 10),
(12, 'Tarzan', '2020-11-06', 'Dog', 'Australian Shepherd', '', 14, NULL, NULL, 7);

-- --------------------------------------------------------

--
-- Rakenne taululle `surgeries`
--

CREATE TABLE `surgeries` (
  `id_surgeries` int(11) NOT NULL,
  `surgery_name` varchar(100) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `notes` varchar(200) DEFAULT NULL,
  `id_medical_history` int(11) DEFAULT NULL,
  `id_vet` int(11) DEFAULT NULL,
  `id_vet_tech` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Vedos taulusta `surgeries`
--

INSERT INTO `surgeries` (`id_surgeries`, `surgery_name`, `date`, `notes`, `id_medical_history`, `id_vet`, `id_vet_tech`) VALUES
(1, 'Spay', '2023-01-05', NULL, 1, 1, 1),
(2, 'Neuter', '2023-02-10', 'No complications', 2, 2, 2),
(3, 'Tumor Removal', '2023-03-15', NULL, 3, 3, 3),
(4, 'Leg Surgery', '2023-04-20', 'Recovery period: 6 weeks', 4, 4, 4),
(5, 'Dental Cleaning', '2023-05-25', NULL, 5, 5, 5),
(6, 'Orthopedic Surgery', '2023-06-30', 'Recovery period: 8 weeks', 6, 6, 6),
(7, 'Eye Surgery', '2023-07-05', 'Follow-up appointment in 2 weeks', 7, 7, 7),
(8, 'Lump Removal', '2023-08-10', NULL, 8, 8, 8),
(9, 'Hip Replacement', '2023-09-15', 'Post-operation physical therapy required', 9, 9, 9),
(10, 'Amputation', '2023-10-20', 'Owner notified about prosthetic options', 10, 10, 10);

-- --------------------------------------------------------

--
-- Rakenne taululle `vaccinations`
--

CREATE TABLE `vaccinations` (
  `id_vaccinations` int(11) NOT NULL,
  `vaccination_name` varchar(50) NOT NULL,
  `date` date NOT NULL,
  `notes` varchar(200) DEFAULT NULL,
  `id_medical_history` int(11) DEFAULT NULL,
  `id_vet` int(11) DEFAULT NULL,
  `id_vet_tech` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Vedos taulusta `vaccinations`
--

INSERT INTO `vaccinations` (`id_vaccinations`, `vaccination_name`, `date`, `notes`, `id_medical_history`, `id_vet`, `id_vet_tech`) VALUES
(1, 'Rabies', '2023-01-10', 'Annual vaccination', 1, 3, 2),
(2, 'Distemper', '2022-12-15', 'First vaccination', 2, 1, 4),
(3, 'Bordetella', '2023-02-20', 'Required for boarding', 3, 2, 1),
(4, 'Leptospirosis', '2023-03-05', 'Recommended for outdoor dogs', 4, 3, 2),
(5, 'Leukemia', '2022-11-25', 'Outdoor cat vaccination', 5, 4, 3),
(6, 'Parvovirus', '2023-04-12', 'Core vaccination', 6, 1, 4),
(7, 'Rhinotracheitis', '2023-06-08', 'Upper respiratory vaccination', 7, 2, 1),
(8, 'Lyme Disease', '2023-03-20', 'Tick-borne disease vaccination', 8, 3, 2),
(9, 'Influenza', '2022-10-05', 'Highly contagious respiratory infection', 9, 4, 3),
(10, 'Calicivirus', '2023-01-28', 'Common feline viral infection', 10, 1, 4);

-- --------------------------------------------------------

--
-- Rakenne taululle `vet`
--

CREATE TABLE `vet` (
  `id_vet` int(11) NOT NULL,
  `profession` varchar(20) DEFAULT NULL,
  `license` int(11) NOT NULL,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `employment_date` date NOT NULL,
  `phone` char(8) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `specializations` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Vedos taulusta `vet`
--

INSERT INTO `vet` (`id_vet`, `profession`, `license`, `first_name`, `last_name`, `employment_date`, `phone`, `email`, `specializations`) VALUES
(1, 'Veterinarian', 23456, 'Amy', 'Hudson', '2020-06-01', '000-0000', 'amy.hudson@example.invalid', 'Surgery, Internal Medicine'),
(2, 'Veterinarian', 234567, 'Emily', 'Smith', '2022-10-15', '000-0000', 'emily.smith@example.invalid', 'Dentistry'),
(3, 'Veterinarian', 345678, 'Michael', 'Johnson', '2021-08-20', '000-0000', 'michael.johnson@example.invalid', 'Dermatology, Oncology'),
(4, 'Veterinarian', 456789, 'Sarah', 'Davis', '2022-03-10', '000-0000', 'sarah.davis@example.invalid', 'Surgery, Cardiology'),
(5, 'Veterinarian', 567890, 'David', 'Wilson', '2022-06-01', '000-0000', 'david.wilson@example.invalid', 'Dermatology'),
(6, 'Veterinarian', 678901, 'Jessica', 'Thompson', '2021-12-05', '000-0000', 'jessica.thompson@example.invalid', 'Neurology'),
(7, 'Veterinarian', 789012, 'Brian', 'Miller', '2022-02-18', '000-0000', 'brian.miller@example.invalid', 'Surgery, Radiology'),
(8, 'Veterinarian', 890123, 'Amanda', 'Anderson', '2021-11-30', '000-0000', 'amanda.anderson@example.invalid', 'Surgery, Behavior'),
(9, 'Veterinarian', 901234, 'Daniel', 'Martinez', '2022-04-25', '000-0000', 'daniel.martinez@example.invalid', 'Emergency Medicine'),
(10, 'Veterinarian', 101234, 'Hannah', 'Miles', '2022-04-25', '000-0000', 'hannah.miles@example.invalid', 'Surgery, Dentistry');

-- --------------------------------------------------------

--
-- Rakenne taululle `vet_tech`
--

CREATE TABLE `vet_tech` (
  `id_vet_tech` int(11) NOT NULL,
  `profession` varchar(30) DEFAULT NULL,
  `license` int(11) NOT NULL,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `employment_date` date NOT NULL,
  `phone` char(8) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `specializations` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Vedos taulusta `vet_tech`
--

INSERT INTO `vet_tech` (`id_vet_tech`, `profession`, `license`, `first_name`, `last_name`, `employment_date`, `phone`, `email`, `specializations`) VALUES
(1, 'Veterinary Technician', 987654, 'Nina', 'Wells', '2022-10-15', '000-0000', 'nina.wells@example.invalid', 'Radiology'),
(2, 'Veterinary Technician', 246813, 'Daniel', 'Johnson', '2023-01-05', '000-0000', 'daniel.johnson@example.invalid', 'Emergency and Critical Care'),
(3, 'Veterinary Technician', 135792, 'Gina', 'Jones', '2023-03-20', '000-0000', 'gina.jones@example.invalid', 'Dentistry, Nutrition'),
(4, 'Veterinary Technician', 579246, 'Michael', 'Wilson', '2022-09-01', '000-0000', 'michael.wilson@example.invalid', 'Behavior'),
(5, 'Veterinary Technician', 864209, 'Jessica', 'Brown', '2023-02-10', '000-0000', 'jessica.brown@example.invalid', 'Anesthesia, Surgical Assistance'),
(6, 'Veterinary Technician', 123789, 'Matthew', 'Taylor', '2022-11-18', '000-0000', 'matthew.taylor@example.invalid', 'Emergency Medicine'),
(7, 'Veterinary Technician', 908172, 'Amanda', 'Thomas', '2023-04-25', '000-0000', 'amanda.thomas@example.invalid', 'Dental Care'),
(8, 'Veterinary Technician', 657483, 'Christopher', 'Robinson', '2022-12-08', '000-0000', 'christopher.robinson@example.invalid', 'Laboratory Technology'),
(9, 'Veterinary Technician', 394857, 'Megan', 'Clark', '2023-01-20', '000-0000', 'megan.clark@example.invalid', 'Neurology'),
(10, 'Veterinary Technician', 726384, 'Andrew', 'Walker', '2022-08-05', '000-0000', 'andrew.walker@example.invalid', 'Anesthesia, Surgical Assistance');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointment_history`
--
ALTER TABLE `appointment_history`
  ADD PRIMARY KEY (`id_appointment_history`),
  ADD KEY `id_appointment_history_vet_idx` (`id_vet`);

--
-- Indexes for table `diagnosis`
--
ALTER TABLE `diagnosis`
  ADD PRIMARY KEY (`id_diagnosis`),
  ADD KEY `fk_diagnosis_medical_history_idx` (`id_medical_history`),
  ADD KEY `fk_diagnosis_vet_idx` (`id_vet`);

--
-- Indexes for table `laboratory_tests`
--
ALTER TABLE `laboratory_tests`
  ADD PRIMARY KEY (`id_laboratory_tests`),
  ADD KEY `fk_laboratory_tests_medical_history_idx` (`id_medical_history`),
  ADD KEY `fk_laboratory_tests_vet_idx` (`id_vet`),
  ADD KEY `fk_laboratory_tests_vet_tech_idx` (`id_vet_tech`);

--
-- Indexes for table `medical_history`
--
ALTER TABLE `medical_history`
  ADD PRIMARY KEY (`id_medical_history`);

--
-- Indexes for table `owner`
--
ALTER TABLE `owner`
  ADD PRIMARY KEY (`id_owner`);

--
-- Indexes for table `pet`
--
ALTER TABLE `pet`
  ADD PRIMARY KEY (`id_pet`),
  ADD KEY `fk_pet_owner_idx` (`id_owner`),
  ADD KEY `fk_pet_medical_history_idx` (`id_medical_history`),
  ADD KEY `fk_pet_appointment_history_idx` (`id_appointment_history`),
  ADD KEY `fk_pet_vet_idx` (`id_vet`);

--
-- Indexes for table `surgeries`
--
ALTER TABLE `surgeries`
  ADD PRIMARY KEY (`id_surgeries`),
  ADD KEY `id_medical_history` (`id_medical_history`),
  ADD KEY `id_vet` (`id_vet`),
  ADD KEY `id_vet_tech` (`id_vet_tech`);

--
-- Indexes for table `vaccinations`
--
ALTER TABLE `vaccinations`
  ADD PRIMARY KEY (`id_vaccinations`),
  ADD KEY `fk_vaccinations_medical_history_idx` (`id_medical_history`),
  ADD KEY `fk_vaccinations_vet_idx` (`id_vet`),
  ADD KEY `fk_vaccinations_vet_tech_idx` (`id_vet_tech`);

--
-- Indexes for table `vet`
--
ALTER TABLE `vet`
  ADD PRIMARY KEY (`id_vet`),
  ADD UNIQUE KEY `license` (`license`);

--
-- Indexes for table `vet_tech`
--
ALTER TABLE `vet_tech`
  ADD PRIMARY KEY (`id_vet_tech`),
  ADD UNIQUE KEY `license` (`license`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointment_history`
--
ALTER TABLE `appointment_history`
  MODIFY `id_appointment_history` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `diagnosis`
--
ALTER TABLE `diagnosis`
  MODIFY `id_diagnosis` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `laboratory_tests`
--
ALTER TABLE `laboratory_tests`
  MODIFY `id_laboratory_tests` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `owner`
--
ALTER TABLE `owner`
  MODIFY `id_owner` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `pet`
--
ALTER TABLE `pet`
  MODIFY `id_pet` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `surgeries`
--
ALTER TABLE `surgeries`
  MODIFY `id_surgeries` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `vaccinations`
--
ALTER TABLE `vaccinations`
  MODIFY `id_vaccinations` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `vet`
--
ALTER TABLE `vet`
  MODIFY `id_vet` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `vet_tech`
--
ALTER TABLE `vet_tech`
  MODIFY `id_vet_tech` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Rajoitteet vedostauluille
--

--
-- Rajoitteet taululle `appointment_history`
--
ALTER TABLE `appointment_history`
  ADD CONSTRAINT `id_appointment_history_vet` FOREIGN KEY (`id_vet`) REFERENCES `vet` (`id_vet`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Rajoitteet taululle `diagnosis`
--
ALTER TABLE `diagnosis`
  ADD CONSTRAINT `fk_diagnosis_medical_history` FOREIGN KEY (`id_medical_history`) REFERENCES `medical_history` (`id_medical_history`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_diagnosis_vet` FOREIGN KEY (`id_vet`) REFERENCES `vet` (`id_vet`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Rajoitteet taululle `laboratory_tests`
--
ALTER TABLE `laboratory_tests`
  ADD CONSTRAINT `fk_laboratory_tests_medical_history` FOREIGN KEY (`id_medical_history`) REFERENCES `medical_history` (`id_medical_history`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_laboratory_tests_vet` FOREIGN KEY (`id_vet`) REFERENCES `vet` (`id_vet`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_laboratory_tests_vet_tech` FOREIGN KEY (`id_vet_tech`) REFERENCES `vet_tech` (`id_vet_tech`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Rajoitteet taululle `pet`
--
ALTER TABLE `pet`
  ADD CONSTRAINT `fk_pet_appointment_history` FOREIGN KEY (`id_appointment_history`) REFERENCES `appointment_history` (`id_appointment_history`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pet_medical_history` FOREIGN KEY (`id_medical_history`) REFERENCES `medical_history` (`id_medical_history`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pet_owner` FOREIGN KEY (`id_owner`) REFERENCES `owner` (`id_owner`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pet_vet` FOREIGN KEY (`id_vet`) REFERENCES `vet` (`id_vet`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Rajoitteet taululle `surgeries`
--
ALTER TABLE `surgeries`
  ADD CONSTRAINT `surgeries_ibfk_1` FOREIGN KEY (`id_medical_history`) REFERENCES `medical_history` (`id_medical_history`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `surgeries_ibfk_2` FOREIGN KEY (`id_vet`) REFERENCES `vet` (`id_vet`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `surgeries_ibfk_3` FOREIGN KEY (`id_vet_tech`) REFERENCES `vet_tech` (`id_vet_tech`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Rajoitteet taululle `vaccinations`
--
ALTER TABLE `vaccinations`
  ADD CONSTRAINT `fk_vaccinations_medical_history` FOREIGN KEY (`id_medical_history`) REFERENCES `medical_history` (`id_medical_history`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_vaccinations_vet` FOREIGN KEY (`id_vet`) REFERENCES `vet` (`id_vet`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_vaccinations_vet_tech` FOREIGN KEY (`id_vet_tech`) REFERENCES `vet_tech` (`id_vet_tech`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
