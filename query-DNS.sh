#!/usr/bin/env sh
#################
#This is a simple script to test DNS resolution using nslookup command
#on Linux -and possibly on Mac OS X- machines.
#The goal of this script is to examine the DNS resolution using MY_DNS_SERVER
#in comparison with other DNS servers shown in this script.
#Author: Walter Lopez <walter.lopez[at]microsoft.com>
#################

CONTAINER_REGISTRY="mcr.microsoft.com"
ANOTHER_CONTAINER_REGISTRY="registry.k8s.io"

echo ""
echo -n "Enter the IP address of your DNS server: "
read MY_DNS_SERVER

echo ""

echo "Identify this resource and its IP."
hostnamectl
ip a sh

echo ""

echo "Querying $CONTAINER_REGISTRY using Azure DNS server: "
nslookup $CONTAINER_REGISTRY 168.63.129.16
date

echo ""

echo "Querying $CONTAINER_REGISTRY using AKS cluster DNS Service IP: "
nslookup $CONTAINER_REGISTRY 10.0.0.10
date

echo ""

echo "Querying $CONTAINER_REGISTRY using my DNS server: "
nslookup $CONTAINER_REGISTRY $MY_DNS_SERVER
date

echo ""

echo "Querying $CONTAINER_REGISTRY using Google's DNS 8.8.8.8: "
nslookup $CONTAINER_REGISTRY 8.8.8.8
date

echo ""

echo "Querying $CONTAINER_REGISTRY using Cloudflare's DNS 1.1.1.1: "
nslookup $CONTAINER_REGISTRY 1.1.1.1
date

echo ""

echo "Querying $ANOTHER_CONTAINER_REGISTRY using my DNS server: "
nslookup $ANOTHER_CONTAINER_REGISTRY $MY_DNS_SERVER
date

echo ""

echo "Querying $ANOTHER_CONTAINER_REGISTRY using Azure DNS server: "
nslookup $ANOTHER_CONTAINER_REGISTRY 168.63.129.16
date

echo ""

echo "Querying $ANOTHER_CONTAINER_REGISTRY using Cloudflare's DNS 1.1.1.1: "
nslookup $ANOTHER_CONTAINER_REGISTRY 1.1.1.1
date

echo ""

echo "END."
