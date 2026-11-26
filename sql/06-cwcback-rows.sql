
-- Dumping data for table prd_cwcback.configuration: ~4 rows (approximately)
INSERT INTO `prd_cwcback`.`configuration` (`id`, `config_name`, `config_value`, `created_at`, `updated_at`, `config_active`, `beggin_at`) VALUES
	(1, 'WEB_UPDATE_DATE', '05/29/2023 22:30:00 GMT-0600', NULL, NULL, 1, NULL),
	(2, 'WEB_UPDATE_DATE', '10/29/2023 22:30:00 GMT-0600', NULL, NULL, 1, NULL),
	(5, 'WEB_UPDATE_DATE', NULL, NULL, NULL, 1, NULL),
	(6, 'WEB_UPDATE_DATE', '10/29/2023 22:30:00 GMT-0600', NULL, NULL, 1, NULL)ON DUPLICATE KEY UPDATE
    id = id;

-- Dumping data for table prd_cwcback.region_catalog: ~2 rows (approximately)
INSERT INTO `prd_cwcback`.`region_catalog` (`id`, `region_name`, `region_code`, `image_src`, `light_image_src`, `dark_image_src`, `region_url`, `region_port`, `created_at`, `updated_at`, `disabled`, `workspace_created`) VALUES
	(1, 'US-EAST', 'USA-EAST', '', 'us-east-light.svg', 'us-east-dark.svg', 'http://0.0.0.0', '9000', '2023-07-19 15:43:47', NULL, '0', 1),
	(3, 'EUROPE', 'EURO', '', 'eu-light.svg', 'eu-dark.svg', 'http://0.0.0.0', '9000', '2023-07-19 15:43:47', NULL, '1', 0) ON DUPLICATE KEY UPDATE
    id = id;

-- Dumping data for table prd_cwcback.sap_env_catalog: ~4 rows (approximately)
INSERT INTO `prd_cwcback`.`sap_env_catalog` (`id`, `env_name`, `env_code`, `created_at`, `updated_at`) VALUES
	(1, 'Sandbox', 'SBX', '2023-07-19 15:43:47', NULL),
	(2, 'Development', 'DEV', '2023-07-19 15:43:47', NULL),
	(3, 'Quality', 'QAS', '2023-07-19 15:43:47', NULL),
	(4, 'Pre-Production', 'PRE', '2023-07-19 15:43:47', NULL),
    (5, 'Production', 'PRD', '2023-07-19 15:43:47', NULL)	ON DUPLICATE KEY UPDATE
    id = id;


