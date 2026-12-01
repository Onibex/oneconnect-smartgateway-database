# SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
# Copyright (c) 2026 Onibex, LLC. All rights reserved.
#
# Part of Onibex OneConnect.
# Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
# Commercial licenses: contact@onibex.com - see LICENSE.md.
#
# MariaDB 12.3 LTS (servidor compatible con MySQL; licencia GPLv2 como MySQL Community).
FROM mariadb:12.3.3

# SOC 2 (C-MC.2): parches del SO pendientes en la imagen oficial (Ubuntu 24.04); se quita gosu (solo se
# usa si el contenedor arranca como root, y aquí corre como el usuario mysql).
USER root
RUN apt-get update && apt-get upgrade -y && rm -rf /var/lib/apt/lists/*     && rm -f /usr/local/bin/gosu

# Copiamos todos los scripts al directorio de inicialización (mismo mecanismo que la imagen de MySQL)
COPY --chown=mysql:mysql ./sql/*.sql /docker-entrypoint-initdb.d/

# El entrypoint de MariaDB se encarga de ejecutarlos en orden alfabético
# durante la inicialización del contenedor si la base de datos está vacía.

# Datos de ejemplo del docker-compose (sql/demo): solo se cargan con ONECONNECT_DEMO_DATA=true.
# El .sh va con 0644 para que el entrypoint lo cargue con "source" y tenga docker_process_sql.
COPY --chown=mysql:mysql --chmod=0644 ./sql/*.sh /docker-entrypoint-initdb.d/
COPY --chown=mysql:mysql ./sql/demo/ /opt/oneconnect/demo/

# Corre como el usuario no-root de la imagen oficial (uid 999), igual que el
# securityContext del chart de Helm (SOC 2 C-MC.60).
USER mysql
