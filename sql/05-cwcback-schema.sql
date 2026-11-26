

-- Dumping database structure for prd_cwcback
CREATE DATABASE IF NOT EXISTS `prd_cwcback`;
USE `prd_cwcback`;

-- Dumping structure for table prd_cwcback.configuration
CREATE TABLE IF NOT EXISTS `prd_cwcback`.`configuration` (
  `id` int NOT NULL AUTO_INCREMENT,
  `config_name` varchar(255) NOT NULL,
  `config_value` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `config_active` tinyint(1) DEFAULT '1',
  `beggin_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4;

-- Data exporting was unselected.

-- Dumping structure for table prd_cwcback.region_catalog
CREATE TABLE IF NOT EXISTS `prd_cwcback`.`region_catalog` (
  `id` int NOT NULL,
  `region_name` varchar(255) NOT NULL,
  `region_code` varchar(255) NOT NULL,
  `image_src` varchar(45) DEFAULT NULL,
  `light_image_src` varchar(255) DEFAULT NULL,
  `dark_image_src` varchar(45) DEFAULT NULL,
  `region_url` varchar(255) DEFAULT NULL,
  `region_port` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `disabled` varchar(45) DEFAULT NULL,
  `workspace_created` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Data exporting was unselected.

-- Dumping structure for table prd_cwcback.sap_env_catalog
CREATE TABLE IF NOT EXISTS `prd_cwcback`.`sap_env_catalog` (
  `id` int NOT NULL AUTO_INCREMENT,
  `env_name` varchar(255) NOT NULL,
  `env_code` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4;

