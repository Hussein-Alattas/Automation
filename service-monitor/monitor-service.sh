#!/bin/bash

# The service we want to check, for example: ./monitor-service.sh nginx
serviceName=$1

# Stop if no service name was given
if [[ -z "${serviceName}" ]]; then
    echo "Usage: ./monitor-service.sh <service-name>"
    exit 1
fi

# Ask systemctl if the service is running
if systemctl is-active --quiet "${serviceName}"; then
    echo "Service ${serviceName} is up and running"
else
    echo "Service ${serviceName} is not running on host: $(hostname)"
fi
