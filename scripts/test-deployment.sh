#!/bin/bash

# Cat AI Deployment Test Script
echo "🧪 Testing Cat AI Deployment..."

# Test local root path
echo "📍 Testing local root path..."
curl -s -o /dev/null -w "Root path: %{http_code}\n" http://localhost/

# Test local subpath
echo "📍 Testing local subpath..."
curl -s -o /dev/null -w "Subpath (/cat-ai/): %{http_code}\n" http://localhost/cat-ai/

# Test API endpoints
echo "📍 Testing API endpoints..."
curl -s -o /dev/null -w "API root: %{http_code}\n" http://localhost/api/
curl -s -o /dev/null -w "API subpath: %{http_code}\n" http://localhost/cat-ai/api/

# Test HTTPS endpoints locally
echo "📍 Testing local HTTPS..."
curl -k -s -o /dev/null -w "Local HTTPS: %{http_code}\n" https://localhost/cat-ai/

# Test HTTP to HTTPS redirect
echo "📍 Testing HTTP redirect..."
curl -s -o /dev/null -w "HTTP redirect: %{http_code}\n" http://myservices.eastus.cloudapp.azure.com/cat-ai/

# Test production HTTPS URLs (if accessible)
echo "📍 Testing production HTTPS URLs..."
curl -k -s -o /dev/null -w "Production HTTPS app: %{http_code}\n" https://myservices.eastus.cloudapp.azure.com/cat-ai/ || echo "Production HTTPS app: Connection failed"
curl -k -s -o /dev/null -w "Production HTTPS API: %{http_code}\n" https://myservices.eastus.cloudapp.azure.com/cat-ai/api/ || echo "Production HTTPS API: Connection failed"

echo "✅ Test complete!"
echo ""
echo "Expected results:"
echo "- Root path: 200"
echo "- Subpath (/cat-ai/): 200"
echo "- API endpoints: 403 or 200 (403 is normal without authentication)"
echo "- Production URLs: 200 (if server is accessible)"
