#!/bin/bash
docker stop $(docker ps -aq) && docker rm $(docker ps -aq)
echo y | docker volume prune -a 
cd ~
cd /home/lab/fabric-network-multihost

cd  /home/lab/fabric-network-multihost/organizations/fabric-ca/orgE

rm -rf ca-cert.pem fabric-ca-server.db Issuer* msp tls-cert.pem

cd  /home/lab/fabric-network-multihost/organizations/fabric-ca/orgS

rm -rf ca-cert.pem fabric-ca-server.db Issuer* msp tls-cert.pem

cd  /home/lab/fabric-network-multihost/organizations/fabric-ca/orgG

rm -rf ca-cert.pem fabric-ca-server.db Issuer* msp tls-cert.pem

cd  /home/lab/fabric-network-multihost/organizations/fabric-ca/orgX

rm -rf ca-cert.pem fabric-ca-server.db Issuer* msp tls-cert.pem

cd  /home/lab/fabric-network-multihost/organizations/fabric-ca/orgLC

rm -rf ca-cert.pem fabric-ca-server.db Issuer* msp tls-cert.pem

cd  /home/lab/fabric-network-multihost/organizations/fabric-ca/ordererOrg/

rm -rf ca-cert.pem fabric-ca-server.db Issuer* msp tls-cert.pem


rm -rf /home/lab/fabric-network-multihost/organizations/ordererOrganizations/*
rm -rf /home/lab/fabric-network-multihost/organizations/peerOrganizations/*

rm -rf /home/lab/fabric-network-multihost/system-genesis-block/genesis.block
rm -rf /home/lab/fabric-network-multihost/channel-artifacts/*

tree /home/lab/fabric-network-multihost/system-genesis-block/
tree /home/lab/fabric-network-multihost/channel-artifacts
tree /home/lab/fabric-network-multihost/organizations/
