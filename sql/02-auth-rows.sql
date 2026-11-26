

-- Dumping data for table prd_auth.role: ~2 rows (approximately)
INSERT INTO `prd_auth`.`role` (`id`, `name`) VALUES
	(1, 'ROLE_USER'),
	(2, 'ROLE_ADMIN') ON DUPLICATE KEY UPDATE
    id = id;

-- Dumping data for table prd_auth.user: ~35 rows (approximately)
INSERT INTO `prd_auth`.`user` (`id`, `password`, `username`) VALUES
	('9d6d654e-0516-4f8f-92d0-bb679dd0757f', '$2a$10$lAiwvdb1Er0cWWHiVFy9d.jj2WIhziUEmf5kXHq3E9bQRg3EZMFhC', 'administrator@oneconnect.com'),
	('9d6d654e-0516-4f8f-92d0', '$2a$10$lAiwvdb1Er0cWWHiVFy9d.jj2WIhziUEmf5kXHq3E9bQRg3EZMFhC', 'poc@onibex.com')ON DUPLICATE KEY UPDATE
    id = id,
	username = username;

-- Dumping data for table prd_auth.user_roles: ~35 rows (approximately)
INSERT INTO `prd_auth`.`user_roles` (`user_id`, `role_id`) VALUES
	('9d6d654e-0516-4f8f-92d0-bb679dd0757f', 2),
	('9d6d654e-0516-4f8f-92d0', 1)ON DUPLICATE KEY UPDATE
    user_id = user_id,
	role_id = role_id;

-- Dumping data for table prd_auth.personal_details
INSERT INTO `prd_auth`.`personal_details` (`id`, `companyname`, `deployment_type`, `first_name`, `last_name`, `phone`, `user_id`) VALUES
	('9d6d654e-0516-4f8f-92d0', 'ONIBEX', NULL, 'ONIBEX', 'POC', '0000000', '9d6d654e-0516-4f8f-92d0') ON DUPLICATE KEY UPDATE
    id = id,
    user_id=user_id;

-- Dumping data for table prd_auth.pre_sign_up
INSERT INTO `prd_auth`.`pre_sign_up` (`id`, `companyname`, `creation_date`, `deployment_type`, `first_name`, `is_used`, `last_name`, `phone`, `username`, `country_name`, `status_account`) VALUES
	('9d6d654e-0516-4f8f-92d0', 'POC', '2024-05-17 02:56:29.878000', 'Cloud', 'Onibex', 1, 'DEMO', '0000000000', 'poc@onibex.com', 'USA', 'ACTIVE')ON DUPLICATE KEY UPDATE
    id = id,
	username = username;

