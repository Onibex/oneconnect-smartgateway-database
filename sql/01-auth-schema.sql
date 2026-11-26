

-- Dumping database structure for prd_auth
CREATE DATABASE IF NOT EXISTS `prd_auth`;
USE `prd_auth`;

-- Dumping structure for table prd_auth.change_password_token
CREATE TABLE IF NOT EXISTS `prd_auth`.`change_password_token` (
  `id` varchar(255) NOT NULL,
  `creation_date` datetime(6) NOT NULL,
  `is_used` bit(1) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB ;

-- Data exporting was unselected.



-- Data exporting was unselected.

-- Dumping structure for table prd_auth.pre_sign_up
CREATE TABLE IF NOT EXISTS `prd_auth`.`pre_sign_up` (
  `id` varchar(255) NOT NULL,
  `companyname` varchar(50) DEFAULT NULL,
  `creation_date` datetime(6) NOT NULL,
  `deployment_type` varchar(100) DEFAULT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `is_used` bit(1) NOT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `phone` varchar(25) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `country_name` varchar(100) DEFAULT NULL,
  `status_account` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_cdr5nx8oedpv3tjmsloli3bna` (`username`)
) ENGINE=InnoDB ;

-- Data exporting was unselected.

-- Dumping structure for table prd_auth.role
CREATE TABLE IF NOT EXISTS `prd_auth`.`role` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` enum('ROLE_ADMIN','ROLE_USER') DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 ;

-- Data exporting was unselected.

-- Dumping structure for table prd_auth.user
CREATE TABLE IF NOT EXISTS `prd_auth`.`user` (
  `id` varchar(255) NOT NULL,
  `password` varchar(120) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_sb8bbouer5wak8vyiiy4pf2bx` (`username`)
) ENGINE=InnoDB ;

-- Data exporting was unselected.

-- Dumping structure for table prd_auth.personal_details
CREATE TABLE IF NOT EXISTS `prd_auth`.`personal_details` (
  `id` varchar(255) NOT NULL,
  `companyname` varchar(25) DEFAULT NULL,
  `deployment_type` varchar(100) DEFAULT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `phone` varchar(25) DEFAULT NULL,
  `user_id` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_logk64mqqjtmqsom7okhaxe2w` (`user_id`),
  CONSTRAINT `FK3h01y83b5b3861hs53ml1sotn` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB ;

-- Data exporting was unselected.


-- Dumping structure for table prd_auth.user_roles
CREATE TABLE IF NOT EXISTS `prd_auth`.`user_roles` (
  `user_id` varchar(255) NOT NULL,
  `role_id` int NOT NULL,
  PRIMARY KEY (`user_id`,`role_id`),
  KEY `FKrhfovtciq1l558cw6udg0h0d3` (`role_id`),
  CONSTRAINT `FK55itppkw3i07do3h7qoclqd4k` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`),
  CONSTRAINT `FKrhfovtciq1l558cw6udg0h0d3` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`)
) ENGINE=InnoDB ;

-- Data exporting was unselected.

-- Dumping structure for table prd_auth.workspace
CREATE TABLE IF NOT EXISTS `prd_auth`.`workspace` (
  `workspace_id` varchar(255) NOT NULL,
  `company_email` varchar(255) DEFAULT NULL,
  `environment` varchar(255) DEFAULT NULL,
  `kafka_address` varchar(255) DEFAULT NULL,
  `partition_number` int DEFAULT NULL,
  `replicas` int DEFAULT NULL,
  `retention` bigint DEFAULT NULL,
  `topic_prefix` varchar(255) NOT NULL,
  PRIMARY KEY (`workspace_id`),
  UNIQUE KEY `UKgo5q842qbet0ntlnujaoi9bs9` (`topic_prefix`,`company_email`)
) ENGINE=InnoDB ;


