
-- Dumping database structure for prd_logs
CREATE DATABASE IF NOT EXISTS `prd_logs`;
USE `prd_logs`;

-- Dumping structure for table prd_logs.email_add
CREATE TABLE IF NOT EXISTS `prd_logs`.`email_add` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(255) DEFAULT NULL,
  `workspace_id` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=72 ;

-- Data exporting was unselected.

-- Dumping structure for table prd_logs.key_words
CREATE TABLE IF NOT EXISTS `prd_logs`.`key_words` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name_keyword` varchar(255) DEFAULT NULL,
  `value_keyword` varchar(255) DEFAULT NULL,
  `category_keyword` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 ;

-- Data exporting was unselected.

-- Dumping structure for table prd_logs.logs_consumer
CREATE TABLE IF NOT EXISTS `prd_logs`.`logs_consumer` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `end_of_batch` bit(1) DEFAULT NULL,
  `epoch_second` bigint DEFAULT NULL,
  `level` varchar(255) DEFAULT NULL,
  `logger_fqcn` varchar(255) DEFAULT NULL,
  `logger_name` varchar(255) DEFAULT NULL,
  `message` varchar(10000) DEFAULT NULL,
  `nano_of_second` bigint DEFAULT NULL,
  `oneconnect_workspace_id` varchar(100) NOT NULL,
  `thread` varchar(255) DEFAULT NULL,
  `thread_id` bigint DEFAULT NULL,
  `thread_priority` int DEFAULT NULL,
  `time_stamp` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8555 ;

-- Data exporting was unselected.

-- Dumping structure for table prd_logs.logs_producer
CREATE TABLE IF NOT EXISTS `prd_logs`.`logs_producer` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `end_of_batch` bit(1) DEFAULT NULL,
  `epoch_second` bigint DEFAULT NULL,
  `level` varchar(255) DEFAULT NULL,
  `logger_fqcn` varchar(255) DEFAULT NULL,
  `logger_name` varchar(255) DEFAULT NULL,
  `message` varchar(10000) DEFAULT NULL,
  `nano_of_second` bigint DEFAULT NULL,
  `oneconnect_workspace_id` varchar(100) NOT NULL,
  `thread` varchar(255) DEFAULT NULL,
  `thread_id` bigint DEFAULT NULL,
  `thread_priority` int DEFAULT NULL,
  `time_stamp` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6514678 ;


