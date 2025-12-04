FROM grafana/grafana:11.1.0

# Instalar plugin WebSocket datasource
RUN grafana-cli plugins install marcusolsson-websocket-datasource

# Railway usa esta porta
EXPOSE 3000

# Usuário root é necessário para alguns ambientes Railway
USER root

# Iniciar Grafana normalmente
CMD [ "/run.sh" ]
