FROM ghcr.io/project-osrm/osrm-backend:latest

WORKDIR /data
COPY map.osm.pbf /data/map.osm.pbf

RUN osrm-extract -p /opt/car.lua /data/map.osm.pbf && \
    osrm-partition /data/map.osrm && \
    osrm-customize /data/map.osrm && \
    rm /data/map.osm.pbf

CMD osrm-routed --algorithm mld --ip 0.0.0.0 --port ${PORT:-5000} /data/map.osrm
