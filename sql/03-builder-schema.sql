
-- Dumping database structure for prd_builder
CREATE DATABASE IF NOT EXISTS `prd_builder`;
USE `prd_builder`;

-- Dumping structure for table prd_builder.workspace
CREATE TABLE IF NOT EXISTS `prd_builder`.`workspace` (
  `workspace_id` varchar(255) NOT NULL,
  `company_email` varchar(255) DEFAULT NULL,
  `environment` varchar(255) DEFAULT NULL,
  `kafka_address` varchar(255) DEFAULT NULL,
  `partition_number` int DEFAULT NULL,
  `replicas` int DEFAULT NULL,
  `retention` bigint DEFAULT NULL,
  `topic_prefix` varchar(255) NOT NULL,
  `limits_cpu` varchar(255) DEFAULT NULL,
  `limits_memory` varchar(255) DEFAULT NULL,
  `one_connect_password` varchar(255) DEFAULT NULL,
  `one_connect_user` varchar(255) DEFAULT NULL,
  `requests_cpu` varchar(255) DEFAULT NULL,
  `requests_memory` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`workspace_id`),
  UNIQUE KEY `UKgo5q842qbet0ntlnujaoi9bs9` (`topic_prefix`,`company_email`),
  UNIQUE KEY `UKpir7nmp3wxkwyvtjdm220l1bf` (`topic_prefix`,`company_email`,`environment`)
) ENGINE=InnoDB ;

-- Data exporting was unselected.

-- Dumping structure for table prd_builder.work_space_kafka_configuration
CREATE TABLE IF NOT EXISTS `prd_builder`.`work_space_kafka_configuration` (
  `id` varchar(255) NOT NULL,
  `connection_key` varchar(255) DEFAULT NULL,
  `connection_secret` varchar(255) DEFAULT NULL,
  `deployment_type` varchar(255) DEFAULT NULL,
  `kafka_address` varchar(255) DEFAULT NULL,
  `partition_number` int DEFAULT NULL,
  `replicas` int DEFAULT NULL,
  `retention` bigint DEFAULT NULL,
  `schema_registry_password` varchar(255) DEFAULT NULL,
  `schema_registry_url` varchar(255) DEFAULT NULL,
  `security_protocol` varchar(255) DEFAULT NULL,
  `workspace_id` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_e74k97th64ps2y1fkbev3xhtw` (`workspace_id`)
) ENGINE=InnoDB ;

CREATE TABLE IF NOT EXISTS `prd_builder`.`workspace_access` (
  `id` varchar(255) NOT NULL,
  `workspace_id` varchar(255) NOT NULL,
  `user_email` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_workspace_id` (`workspace_id`),
  CONSTRAINT `fk_workspace_access_workspace`
    FOREIGN KEY (`workspace_id`)
    REFERENCES `prd_builder`.`workspace` (`workspace_id`)
    ON DELETE CASCADE
) ENGINE=InnoDB ;
-- Data exporting was unselected.

-- Dumping structure for table prd_builder.kafka_secret
-- (mirrors com.onibex.oneconnect.builder.app.kafka.secret.model.KafkaSecret - Hibernate ddl-auto=update
-- would create this automatically once the builder app starts, but it must exist upfront so the seed
-- rows in 04-builder-rows.sql can be inserted during MySQL's own init, before builder ever runs)
CREATE TABLE IF NOT EXISTS `prd_builder`.`kafka_secret` (
  `id` varchar(255) NOT NULL,
  `company_email` varchar(255) NOT NULL,
  `secret_name` varchar(255) NOT NULL,
  `display_name` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `deployment_type` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_kafka_secret_email_name` (`company_email`,`secret_name`)
) ENGINE=InnoDB ;

-- Dumping structure for table prd_builder.ask_sap
-- (mirrors com.onibex.oneconnect.builder.domain.asksap.model.AskSap)
CREATE TABLE IF NOT EXISTS `prd_builder`.`ask_sap` (
  `ask_sap_id` varchar(255) NOT NULL,
  `topic_prefix` varchar(255) NOT NULL,
  `one_connect_password` varchar(255) DEFAULT NULL,
  `one_connect_user` varchar(255) DEFAULT NULL,
  `environment` varchar(255) DEFAULT NULL,
  `company_email` varchar(255) DEFAULT NULL,
  `kafka_secret_id` varchar(255) NOT NULL,
  `workspace_id` varchar(255) NOT NULL,
  `requests_memory` varchar(255) DEFAULT NULL,
  `requests_cpu` varchar(255) DEFAULT NULL,
  `limits_memory` varchar(255) DEFAULT NULL,
  `limits_cpu` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ask_sap_id`),
  UNIQUE KEY `UK_ask_sap_prefix_email_env` (`topic_prefix`,`company_email`,`environment`)
) ENGINE=InnoDB ;

-- Dumping structure for table prd_builder.ask_sap_kafka_configuration
-- (mirrors com.onibex.oneconnect.builder.domain.asksap.model.AskSapKafkaConfiguration)
CREATE TABLE IF NOT EXISTS `prd_builder`.`ask_sap_kafka_configuration` (
  `id` varchar(255) NOT NULL,
  `ask_sap_id` varchar(255) NOT NULL,
  `partition_number` int DEFAULT NULL,
  `replicas` int DEFAULT NULL,
  `retention` bigint DEFAULT NULL,
  `deployment_type` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_ask_sap_kafka_configuration_ask_sap_id` (`ask_sap_id`)
) ENGINE=InnoDB ;

-- Dumping structure for table prd_builder.sap_otel_bridge
-- (mirrors com.onibex.oneconnect.builder.domain.opentelemetrybridge.model.SapOtelBridge)
CREATE TABLE IF NOT EXISTS `prd_builder`.`sap_otel_bridge` (
  `id` varchar(255) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `workspace_id` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB ;

-- Dumping structure for table prd_builder.kafka_connect_deployment
-- (mirrors com.onibex.oneconnect.builder.app.kafka.connector.model.KafkaConnectDeployment)
CREATE TABLE IF NOT EXISTS `prd_builder`.`kafka_connect_deployment` (
  `id` varchar(255) NOT NULL,
  `workspace_id` varchar(255) NOT NULL,
  `kafka_secret_id` varchar(255) NOT NULL,
  `company_email` varchar(255) NOT NULL,
  `deployment_name` varchar(255) NOT NULL,
  `service_url` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_kafka_connect_deployment_workspace_id` (`workspace_id`),
  UNIQUE KEY `UK_kafka_connect_deployment_name` (`deployment_name`)
) ENGINE=InnoDB ;

-- Dumping structure for table prd_builder.kafka_connector
-- (mirrors com.onibex.oneconnect.builder.app.kafka.connector.model.KafkaConnector - created here too
-- so ddl-auto=update has nothing left to add on top of the seeded tables)
CREATE TABLE IF NOT EXISTS `prd_builder`.`kafka_connector` (
  `id` varchar(255) NOT NULL,
  `connector_name` varchar(255) NOT NULL,
  `workspace_id` varchar(255) NOT NULL,
  `kafka_secret_id` varchar(255) NOT NULL,
  `company_email` varchar(255) NOT NULL,
  `connector_class` varchar(255) NOT NULL,
  `tasks_max` varchar(255) NOT NULL,
  `topics_regex` varchar(1000) DEFAULT NULL,
  `topics` varchar(1000) DEFAULT NULL,
  `status` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_kafka_connector_name` (`connector_name`)
) ENGINE=InnoDB ;