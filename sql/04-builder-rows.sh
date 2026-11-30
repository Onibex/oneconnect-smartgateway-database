#!/bin/bash
# SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
# Copyright (c) 2026 Onibex, LLC. All rights reserved.
#
# Part of Onibex OneConnect.
# Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
# Commercial licenses: contact@onibex.com - see LICENSE.md.
#
# Demo rows for the docker-compose deployment (sql/demo/04-builder-rows.sql): a sample workspace,
# the "Default Local Kafka" connection, Ask SAP, SAP OTel Bridge and Kafka Connect.
# They are NOT loaded by default: on Kubernetes no Secret backs that connection, so every workspace
# or Ask SAP that reuses it gets pods stuck in CreateContainerConfigError.
# Set ONECONNECT_DEMO_DATA=true on the database container to load them.
#
# The MariaDB entrypoint sources this file (it is copied with mode 0644), so docker_process_sql
# and mysql_note come from the entrypoint, exactly as for the *.sql files.

if [ "${ONECONNECT_DEMO_DATA:-false}" = "true" ]; then
	mysql_note "ONECONNECT_DEMO_DATA=true: loading demo rows"
	docker_process_sql < /opt/oneconnect/demo/04-builder-rows.sql
else
	mysql_note "Skipping demo rows (set ONECONNECT_DEMO_DATA=true to load them)"
fi
