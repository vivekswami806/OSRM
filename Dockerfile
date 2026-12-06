FROM ghcr.io/project-osrm/osrm-backend:latest

RUN apt-get update && apt-get install -y wget && rm -rf /var/lib/apt/lists/*

COPY start.sh /start.sh
RUN chmod +x /start.sh

CMD ["/start.sh"]
