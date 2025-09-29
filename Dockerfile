FROM docker.io/library/maven:3.9.9-eclipse-temurin-17 AS build-hapi-cli
WORKDIR /tmp/hapi-fhir-cli

# Copy POM files for dependency resolution
COPY pom.xml .
COPY hapi-fhir-cli-api/pom.xml hapi-fhir-cli-api/
COPY hapi-fhir-cli-app/pom.xml hapi-fhir-cli-app/
RUN mvn -ntp dependency:go-offline

# Copy source code and build
COPY hapi-fhir-cli-api/ hapi-fhir-cli-api/
COPY hapi-fhir-cli-app/ hapi-fhir-cli-app/
RUN mvn clean package -Dmaven.test.skip=true -DskipTests

COPY RemoveJrtFs.java .
RUN javac RemoveJrtFs.java

# Prepare CLI distribution
RUN mkdir -p /app/bin && \
    cp hapi-fhir-cli-app/target/hapi-fhir-cli.jar /app/bin/ && \
    cp hapi-fhir-cli-api/src/main/script/hapi-fhir-cli /app/bin/ && \
    cp hapi-fhir-cli-api/src/main/script/hapi-fhir-cli.cmd /app/bin/ && \
    chmod +x /app/bin/hapi-fhir-cli

########### HAPI FHIR CLI - lightweight image for CLI operations
# Usage examples:
# docker run --rm hapi-fhir-cli migrate-database -d POSTGRES_9_4 -n mydb -u jdbc:postgresql://host:5432/mydb -p mypassword
# docker run --rm hapi-fhir-cli --help
FROM gcr.io/distroless/java17-debian12:nonroot AS default

USER root
COPY --from=build-hapi-cli /tmp/hapi-fhir-cli/RemoveJrtFs.class .
RUN ["java", "RemoveJrtFs"]
# 65532 is the nonroot user's uid
# used here instead of the name to allow Kubernetes to easily detect that the container
# is running as a non-root (uid != 0) user.
USER 65532:65532
WORKDIR /app

# Copy CLI artifacts from build stage
COPY --chown=nonroot:nonroot --from=build-hapi-cli /app /app

# Set PATH to include the CLI scripts
ENV PATH="/app/bin:${PATH}"

# Default entrypoint that allows passing CLI commands and arguments
ENTRYPOINT ["java", "-jar", "/app/bin/hapi-fhir-cli.jar"]

# Default command for database migration (can be overridden)
CMD ["migrate-database", "-d", "POSTGRES_9_4"]