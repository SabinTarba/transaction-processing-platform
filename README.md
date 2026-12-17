# Transaction Processing Platform

Four independent Spring Boot services, each with its own PostgreSQL database:

| Service | Responsibility | Local URL |
| --- | --- | --- |
| Transaction Service | Transaction lifecycle and persistence | `http://localhost:8081` |
| Payment Service | Payment orchestration | `http://localhost:8082` |
| Fraud Service | Risk validation | `http://localhost:8083` |
| Ledger Service | Accounting entries | `http://localhost:8084` |

The services use Spring Boot 4.0.0 and Java 21. Each exposes the Actuator health
endpoint at `/actuator/health`.

All services include Spring Kafka and are configured to connect to the local
Kafka broker. In Docker Compose, services use `kafka:9092`; tools running on
your PC can connect at `localhost:9094`. This scaffolds Kafka connectivity,
but application-specific topics, producers, and consumers still need to be
implemented.

## Run with Docker Compose

From the project root:

```powershell
docker compose up --build
```

Stop the containers with `Ctrl+C`, or run `docker compose down`. To also remove
the local database volumes, run `docker compose down --volumes`.

The database credentials in `docker-compose.yml` are development-only defaults;
replace them with managed secrets before using this setup outside local development.

## Develop with automatic restart

Spring Boot DevTools is included in each service. To run services from your IDE
with automatic restarts when compiled classes change, start only Kafka and the
databases in Docker. If the full Compose stack is already running, stop it
first; named database and Kafka volumes are retained:

```powershell
docker compose down
docker compose up -d kafka transaction-db payment-db fraud-db ledger-db
```

Then open a service folder in your IDE and run its main application class (or
run `mvn spring-boot:run` from that service folder). Enable automatic project
build in your IDE so DevTools can detect code changes and restart the app.
Local defaults use ports `8081`–`8084` for the apps, `5433`–`5436` for their
databases, and `9094` for Kafka.

When ready to test the container image, stop the IDE-run app and run
`docker compose up -d --build <service-name>` (for example,
`docker compose up -d --build ledger-service`).

Each service can also be built independently from its own directory with
`mvn test` or `mvn package`.
