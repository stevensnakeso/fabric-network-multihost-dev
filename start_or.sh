#!/bin/bash

cd /home/lab/fabric-network-multihost/

docker-compose -f experiment/orderer0.example.com.yaml up -d --force-recreate
