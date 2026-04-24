# Dockerfile for Quarkus + GraalVM native image + SSH access
FROM quay.io/quarkus/quarkus-micro-image:2.0 AS build

# Build stage: copy project and build native image
COPY . /project
WORKDIR /project
RUN ./mvnw package -Pnative -Dnative-image.docker-build=true

# Runtime stage: use latest GraalVM and OpenSSH
FROM ghcr.io/graalvm/native-image-community:latest AS runtime
RUN microdnf install -y openssh-server && \
    mkdir /var/run/sshd && \
    echo 'root:quarkus' | chpasswd && \
    sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

WORKDIR /work
COPY --from=build /project/target/*-runner /work/application
EXPOSE 8080 2222

# Start SSH and the Quarkus app
CMD /usr/sbin/sshd && ./application
