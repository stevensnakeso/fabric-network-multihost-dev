#!/bin/bash
cd /home/lab/fabric-network-multihost/
export CORE_PEER_TLS_ENABLED=true
export CORE_PEER_LOCALMSPID="OrgEMSP"
export CORE_PEER_TLS_ROOTCERT_FILE=${PWD}/organizations/peerOrganizations/orgE.example.com/peers/peer0.orgE.example.com/tls/ca.crt
export CORE_PEER_MSPCONFIGPATH=${PWD}/organizations/peerOrganizations/orgE.example.com/users/Admin@orgE.example.com/msp
export CORE_PEER_ADDRESS=peer0.orgE.example.com:7051
export ORDERER_CA=${PWD}/organizations/ordererOrganizations/example.com/orderers/orderer0.example.com/msp/tlscacerts/tlsca.example.com-cert.pem
export FABRIC_CFG_PATH=$PWD

peer lifecycle chaincode install fabcar.tar.gz

#

export CORE_PEER_TLS_ENABLED=true
export CORE_PEER_LOCALMSPID="OrgSMSP"
export CORE_PEER_TLS_ROOTCERT_FILE=${PWD}/organizations/peerOrganizations/orgS.example.com/peers/peer1.orgS.example.com/tls/ca.crt
export CORE_PEER_MSPCONFIGPATH=${PWD}/organizations/peerOrganizations/orgS.example.com/users/Admin@orgS.example.com/msp
export CORE_PEER_ADDRESS=peer1.orgS.example.com:8051
export ORDERER_CA=${PWD}/organizations/ordererOrganizations/example.com/orderers/orderer0.example.com/msp/tlscacerts/tlsca.example.com-cert.pem
export FABRIC_CFG_PATH=$PWD

peer lifecycle chaincode install fabcar.tar.gz

#

export CORE_PEER_TLS_ENABLED=true
export CORE_PEER_LOCALMSPID="OrgGMSP"
export CORE_PEER_TLS_ROOTCERT_FILE=${PWD}/organizations/peerOrganizations/orgG.example.com/peers/peer2.orgG.example.com/tls/ca.crt
export CORE_PEER_MSPCONFIGPATH=${PWD}/organizations/peerOrganizations/orgG.example.com/users/Admin@orgG.example.com/msp
export CORE_PEER_ADDRESS=peer2.orgG.example.com:9051
export ORDERER_CA=${PWD}/organizations/ordererOrganizations/example.com/orderers/orderer0.example.com/msp/tlscacerts/tlsca.example.com-cert.pem
export FABRIC_CFG_PATH=$PWD

peer lifecycle chaincode install fabcar.tar.gz

