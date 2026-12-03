# Run a single-node Apache Kafka broker in KRaft mode for message testing.
FROM apache/kafka:4.4.0

# Replace the bundled JRE until Apache Kafka ships the fixed Temurin build.
# https://kafka.apache.org/blog/2026/11/19/mitigating-cve-2026-114938-java4shell-in-apache-kafka-deployments/
USER 0:0
RUN rm -r /opt/java/openjdk && apk upgrade --no-cache
COPY --from=eclipse-temurin:25-jre-alpine-3.24 /opt/java/openjdk /opt/java/openjdk
USER 1000:1000

# Verify the client scripts are in place.
RUN java -version \
 && test -f /opt/kafka/bin/kafka-broker-api-versions.sh \
 && test -f /opt/kafka/bin/kafka-topics.sh \
 && test -f /opt/kafka/bin/kafka-console-producer.sh \
 && test -f /opt/kafka/bin/kafka-console-consumer.sh

EXPOSE 9092
