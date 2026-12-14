#!/bin/sh

docker start jrvs-psql
docker start jrvs-jupyter
docker logs jrvs-jupyter
docker network inspect jarvis-net
