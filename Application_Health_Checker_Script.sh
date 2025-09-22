#!/bin/bash


APP_URL="http://example.com"   # Replace with your app URL
STATUS=$(curl -s -o /dev/null -w "%{http_code}" $APP_URL)

if [ $STATUS -eq 200 ]; then
  echo "Application is UP"
else
  echo "Application is DOWN. HTTP status: $STATUS"
fi
