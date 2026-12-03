# Mock HTTP services for integration tests with WireMock.
FROM wiremock/wiremock:latest

# Install the current Temurin 17 JRE until WireMock updates its stable image.
# https://adoptium.net/news/2026/11/temurin-november-2026-cspu-java4shell
RUN rm -r /opt/java/openjdk \
 && apt-get update \
 && apt-get upgrade -y \
 && rm -rf /var/lib/apt/lists/*
COPY --from=eclipse-temurin:17-jre-resolute /opt/java/openjdk /opt/java/openjdk

# Add a /demo stub that the smoke test uses to verify the admin API.
COPY mappings/demo.json /home/wiremock/mappings/demo.json

RUN java -version && test -f /home/wiremock/mappings/demo.json

EXPOSE 8080
