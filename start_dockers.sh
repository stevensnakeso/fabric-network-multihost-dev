#!/bin/bash
cd /home/lab/fabric-network-multihost
docker-compose -f ./experiment/peer0.orgE.example.com.yaml up  -d --force-recreate

docker-compose -f ./experiment/peer1.orgS.example.com.yaml up -d --force-recreate

docker-compose -f ./experiment/peer2.orgG.example.com.yaml up -d --force-recreate
