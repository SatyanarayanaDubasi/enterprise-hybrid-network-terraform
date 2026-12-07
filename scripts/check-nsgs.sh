
#!/bin/bash

# Azure NSG Verification Script

RESOURCE_GROUP="rg-enterprise-hybrid-dev"

NSGS=(
  "nsg-hub-management-dev"
  "nsg-prod-web-dev"
  "nsg-prod-app-dev"
  "nsg-prod-db-dev"
  "nsg-dev-web-dev"
  "nsg-dev-app-dev"
)

echo "=========================================="
echo " Azure Network Security Group Audit"
echo " Resource Group: $RESOURCE_GROUP"
echo "=========================================="

# Check Azure authentication
if ! az account show >/dev/null 2>&1; then
    echo "ERROR: Azure CLI is not logged in."
    echo "Run: az login"
    exit 1
fi

for NSG in "${NSGS[@]}"; do

    echo ""
    echo "=========================================="
    echo "NSG: $NSG"
    echo "=========================================="

    # Check whether NSG exists
    if ! az network nsg show \
        --resource-group "$RESOURCE_GROUP" \
        --name "$NSG" >/dev/null 2>&1; then

        echo "STATUS: NOT FOUND"
        continue
    fi

    echo "STATUS: EXISTS"

    # Display NSG and subnet associations
    echo ""
    echo "--- Associated Subnets ---"

    az network nsg show \
        --resource-group "$RESOURCE_GROUP" \
        --name "$NSG" \
        --query "subnets[].id" \
        --output table

    # Display custom security rules
    echo ""
    echo "--- Custom Security Rules ---"

    az network nsg rule list \
        --resource-group "$RESOURCE_GROUP" \
        --nsg-name "$NSG" \
        --query "[].{
            Name:name,
            Priority:priority,
            Direction:direction,
            Access:access,
            Protocol:protocol,
            Source:sourceAddressPrefix,
            SourcePorts:sourcePortRange,
            Destination:destinationAddressPrefix,
            DestinationPorts:destinationPortRange
        }" \
        --output table

    # Display Azure default security rules
    echo ""
    echo "--- Azure Default Security Rules ---"

    az network nsg show \
        --resource-group "$RESOURCE_GROUP" \
        --name "$NSG" \
        --query "defaultSecurityRules[].{
            Name:name,
            Priority:priority,
            Direction:direction,
            Access:access,
            Source:sourceAddressPrefix,
            Destination:destinationAddressPrefix,
            DestinationPorts:destinationPortRange
        }" \
        --output table

done

echo ""
echo "=========================================="
echo " NSG Verification Completed"
echo "=========================================="

