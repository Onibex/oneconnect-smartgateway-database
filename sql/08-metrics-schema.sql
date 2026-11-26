

-- Dumping database structure for prd_metrics
CREATE DATABASE IF NOT EXISTS `prd_metrics`;
USE `prd_metrics`;

-- Dumping structure for table prd_metrics.email_add
CREATE TABLE IF NOT EXISTS `prd_metrics`.`email_add` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(255) DEFAULT NULL,
  `workspace_id` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB ;

-- Data exporting was unselected.

-- Dumping structure for table prd_metrics.key_words
CREATE TABLE IF NOT EXISTS `prd_metrics`.`key_words` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name_keyword` varchar(255) DEFAULT NULL,
  `value_keyword` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB ;

-- Data exporting was unselected.

-- Dumping structure for table prd_metrics.logs_consumer
CREATE TABLE IF NOT EXISTS `prd_metrics`.`logs_consumer` (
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
) ENGINE=InnoDB ;

-- Data exporting was unselected.

-- Dumping structure for table prd_metrics.logs_producer
CREATE TABLE IF NOT EXISTS `prd_metrics`.`logs_producer` (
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
) ENGINE=InnoDB AUTO_INCREMENT=4 ;

-- Data exporting was unselected.

-- Dumping structure for table prd_metrics.metric
CREATE TABLE IF NOT EXISTS `prd_metrics`.`metric` (
  `created_date` varchar(255) NOT NULL,
  `workspace_id` varchar(100) NOT NULL,
  `api_error_rate` bigint DEFAULT NULL,
  `apis_avg_latency` bigint DEFAULT NULL,
  `last_update_ts` datetime(6) DEFAULT NULL,
  `processed_data` bigint DEFAULT NULL,
  `requests` bigint DEFAULT NULL,
  PRIMARY KEY (`created_date`,`workspace_id`)
) ENGINE=InnoDB ;

-- Data exporting was unselected.

-- Dumping structure for table prd_metrics.topic_metric
CREATE TABLE IF NOT EXISTS `prd_metrics`.`topic_metric` (
  `created_date` varchar(255) NOT NULL,
  `topic_name` varchar(100) NOT NULL,
  `workspace_id` varchar(100) NOT NULL,
  `last_update_ts` datetime(6) DEFAULT NULL,
  `message_errors` bigint DEFAULT NULL,
  `message_processed` bigint DEFAULT NULL,
  PRIMARY KEY (`created_date`,`topic_name`,`workspace_id`)
) ENGINE=InnoDB ;


