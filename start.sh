#!/bin/bash
set -e

DATA=/data
mkdir -p $DATA

if [ ! -f $DATA/map.osrm.mldgr ]; then
  echo "Downloading PBF..."
  wget -O $DATA/map.osm.pbf "$PBF_URL"

  echo "Extracting..."
  osrm-extract -p /opt/car.lua $DATA/map.osm.pbf

  echo "Partitioning..."
  osrm-partition $DATA/map.osrm

  echo "Customizing..."
  osrm-customize $DATA/map.osrm

  rm $DATA/map.osm.pbf
fi

echo "Starting OSRM..."
exec osrm-routed --algorithm mld --ip 0.0.0.0 --port ${PORT:-5000} $DATA/map.osrm
