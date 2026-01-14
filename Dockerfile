FROM rabbitmq:4.2.2-management

# 1. Copiamos la configuración y las definiciones
COPY rabbitmq.conf /etc/rabbitmq/rabbitmq.conf
COPY definitions.json /etc/rabbitmq/definitions.json

# 2. Ajustamos permisos (RabbitMQ corre como usuario rabbitmq:999)
USER root
RUN chown rabbitmq:rabbitmq /etc/rabbitmq/rabbitmq.conf /etc/rabbitmq/definitions.json
USER rabbitmq
