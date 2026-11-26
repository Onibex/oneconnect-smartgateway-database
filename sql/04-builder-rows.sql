
USE `prd_builder`;

-- Default workspace for the producer/consumer pair shipped in docker-deployment (workspace 00/01).
-- Matches ONECONNECT_WORKSPACE_ID in docker-deployment/dockerdeploy/variables.env
-- SAPPROPERTIES_CLIENT/SAPPROPERTIES_ENVIRONMENT below must stay in sync with variables.env.
INSERT INTO `prd_builder`.`workspace`
    (`workspace_id`, `company_email`, `environment`, `kafka_address`, `partition_number`, `replicas`, `retention`,
     `topic_prefix`, `limits_cpu`, `limits_memory`, `one_connect_password`, `one_connect_user`, `requests_cpu`, `requests_memory`)
VALUES
    ('f8ed9779-1aed-461d-a321-4ac1be5df6ac', 'poc@onibex.com', 'DEV', 'kafka:29092', 1, 1, 604800000,
     'ONECONNECT_DEFAULT', '100m', '800Mi', NULL, NULL, '50m', '300Mi')
ON DUPLICATE KEY UPDATE workspace_id = workspace_id;

-- Kafka connection details for the default workspace (points at the local Kafka shipped in docker-compose).
INSERT INTO `prd_builder`.`work_space_kafka_configuration`
    (`id`, `connection_key`, `connection_secret`, `deployment_type`, `kafka_address`, `partition_number`, `replicas`,
     `retention`, `schema_registry_password`, `schema_registry_url`, `security_protocol`, `workspace_id`)
VALUES
    ('9d9f5a29-f223-4fb2-9c9f-bd5061cf76ca', NULL, NULL, 'ONPREMISE', 'kafka:29092', 1, 1, 604800000,
     NULL, 'http://schema-registry:8081', 'NO_SECURITY', 'f8ed9779-1aed-461d-a321-4ac1be5df6ac')
ON DUPLICATE KEY UPDATE id = id;

-- Kafka secret backing the default Ask SAP connector (local Kafka, no auth).
INSERT INTO `prd_builder`.`kafka_secret`
    (`id`, `company_email`, `secret_name`, `display_name`, `description`, `deployment_type`, `created_at`, `updated_at`)
VALUES
    ('03b4cda0-68b7-4532-8869-1917bcca618c', 'poc@onibex.com', 'default-local-kafka', 'Default Local Kafka',
     'Default local Kafka broker credentials (no auth, docker-compose)', 'ONPREMISE', NOW(), NULL)
ON DUPLICATE KEY UPDATE id = id;

-- Default Ask SAP connector, companion of the workspace above.
-- Matches ASKSAP_ID in docker-deployment/dockerdeploy/variables.env
INSERT INTO `prd_builder`.`ask_sap`
    (`ask_sap_id`, `topic_prefix`, `one_connect_password`, `one_connect_user`, `environment`, `company_email`,
     `kafka_secret_id`, `workspace_id`, `requests_memory`, `requests_cpu`, `limits_memory`, `limits_cpu`)
VALUES
    ('294d0737-902e-4258-9f3f-270bb83920bd', 'ONECONNECT_DEFAULT', NULL, NULL, 'DEV', 'poc@onibex.com',
     '03b4cda0-68b7-4532-8869-1917bcca618c', 'f8ed9779-1aed-461d-a321-4ac1be5df6ac', '300Mi', '50m', '800Mi', '100m')
ON DUPLICATE KEY UPDATE ask_sap_id = ask_sap_id;

-- Kafka topic configuration for the default Ask SAP connector.
INSERT INTO `prd_builder`.`ask_sap_kafka_configuration`
    (`id`, `ask_sap_id`, `partition_number`, `replicas`, `retention`, `deployment_type`)
VALUES
    ('3ada8234-9389-49be-b9af-43c8fafb0337', '294d0737-902e-4258-9f3f-270bb83920bd', 1, 1, 604800000, 'ONPREMISE')
ON DUPLICATE KEY UPDATE id = id;

-- Default SAP OTel Bridge, companion of the workspace above.
-- Matches SAPOTELBRIDGE_ID in docker-deployment/dockerdeploy/variables.env
INSERT INTO `prd_builder`.`sap_otel_bridge`
    (`id`, `username`, `name`, `workspace_id`)
VALUES
    ('e0adbd63-83df-4ce3-814c-e84ac8f2e235', 'sap-otel-bridge', 'Default SAP OTel Bridge', 'f8ed9779-1aed-461d-a321-4ac1be5df6ac')
ON DUPLICATE KEY UPDATE id = id;

-- Default Kafka Connect deployment for the workspace above, pointing at the static kafka-connect
-- container shipped in docker-compose.yaml. Unlike production, this deployment is NOT created by the
-- builder's KubeKafkaConnectService (there's no Kubernetes API to call in docker-compose) - it's just
-- seeded here so the frontend shows it as already configured. Creating/editing individual connectors
-- through the UI will still fail locally: KafkaConnectService reads bootstrap/SASL info from a
-- Kubernetes Secret (https://kubernetes.default.svc/...) which doesn't exist here.
INSERT INTO `prd_builder`.`kafka_connect_deployment`
    (`id`, `workspace_id`, `kafka_secret_id`, `company_email`, `deployment_name`, `service_url`, `status`, `created_at`, `updated_at`)
VALUES
    ('1cfd2ec1-8a6c-4b89-a8db-b6ed80000b5d', 'f8ed9779-1aed-461d-a321-4ac1be5df6ac', '03b4cda0-68b7-4532-8869-1917bcca618c',
     'poc@onibex.com', 'connect-f8ed9779-1aed-461d-a321-4ac1be5df6ac', 'http://kafka-connect:8083', 'ACTIVE', NOW(), NULL)
ON DUPLICATE KEY UPDATE id = id;
