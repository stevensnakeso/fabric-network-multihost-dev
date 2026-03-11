#!/bin/bash
docker-compose -f experiment/ca.orgE.example.com.yaml up -d --force-recreate

sleep 5

 /home/lab/fabric-network-multihost/registerOrgE.sh


scp -r organizations/ root@manager:/home/lab/fabric-network-multihost/

scp -r /home/lab/fabric-network-multihost/organizations/peerOrganizations/orgE.example.com root@peer1.orgE.example.com:/home/lab/fabric-network-multihost/organizations/peerOrganizations/

scp -r /home/lab/fabric-network-multihost/organizations/peerOrganizations/orgE.example.com root@peer2.orgE.example.com:/home/lab/fabric-network-multihost/organizations/peerOrganizations/

