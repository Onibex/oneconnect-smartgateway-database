# Onibex OneConnect — Database Platform

MariaDB schemas and seed data for the OneConnect platform. Part of the **Onibex OneConnect** platform.

## Role

MariaDB database platform assets (schemas and scripts) for the Onibex OneConnect platform.

## Build

```bash
docker build -t oneconnect-database .
```

The Dockerfile uses `COPY --chmod`, which needs **BuildKit**. BuildKit is the default builder of Docker Desktop
and of Docker Engine 23.0 and later. With an older engine, or with the legacy builder turned on
(`DOCKER_BUILDKIT=0`), the build stops at that step with `the --chmod option requires BuildKit`. Build with
BuildKit instead:

```bash
DOCKER_BUILDKIT=1 docker build -t oneconnect-database .
```

## Demo data

`sql/demo/04-builder-rows.sql` holds the sample rows of the docker-compose deployment: a workspace, the
"Default Local Kafka" connection, Ask SAP, SAP OTel Bridge and Kafka Connect. They are **not** loaded by
default, because on Kubernetes no Secret backs that connection. To load them on a fresh volume, set this
on the database container:

```yaml
environment:
  ONECONNECT_DEMO_DATA: "true"
```

## Deployment

Designed to run on **Kubernetes** as part of the OneConnect platform. See the documentation hub (below) for the Helm charts / manifests and configuration.

## Tech stack

- MariaDB

## Documentation

See the OneConnect documentation hub: https://github.com/onibex/oneconnect-docs

## License

Source-available under [LICENSE.md](LICENSE.md) — dual **PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0**. Read, study and evaluate freely; **commercial or production use requires a commercial license** (see [COMMERCIAL-LICENSE.md](COMMERCIAL-LICENSE.md) · `contact@onibex.com`). Third-party dependencies keep their own licenses — see [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

© 2026 Onibex, LLC — https://onibex.com
