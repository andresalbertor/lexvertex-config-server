# Thin wrapper — prefer building from repo root with backend/Dockerfile.
# Kept for local tooling that expects a Dockerfile beside the service.
FROM eclipse-temurin:21-jre-jammy
# wget: Docker healthcheck (readiness + JDBC Environment probe)
RUN apt-get update \
    && apt-get upgrade -y --no-install-recommends \
    && apt-get install -y --no-install-recommends wget \
    && rm -rf /var/lib/apt/lists/* \
    && groupadd --system app && useradd --system --gid app --no-create-home app
WORKDIR /app
COPY --chown=app:app build/libs/*.jar app.jar
USER app
EXPOSE 8888
ENTRYPOINT ["java", "-jar", "/app/app.jar"]