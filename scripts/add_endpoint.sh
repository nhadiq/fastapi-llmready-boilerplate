#!/bin/bash

# Check if an endpoint name is provided
if [ -z "$1" ]; then
  echo "Usage: $0 <endpoint_name>"
  exit 1
fi

ENDPOINT_NAME=$1
ENDPOINT_FILE="app/api/v1/endpoints/${ENDPOINT_NAME}.py"
SCHEMA_FILE="app/schemas/${ENDPOINT_NAME}.py"
API_ROUTER_FILE="app/api/v1/api.py"

# Capitalize first letter for class names (Snake case to Pascal case)
CAP_ENDPOINT_NAME=$(echo "$ENDPOINT_NAME" | awk -F'_' '{for(i=1;i<=NF;i++) $i=toupper(substr($i,1,1)) substr($i,2)}1' OFS='')


# Create endpoint file
echo "Creating endpoint file: $ENDPOINT_FILE"
cat <<EOF > "$ENDPOINT_FILE"
from fastapi import APIRouter
from app.schemas import ${ENDPOINT_NAME} as schemas

router = APIRouter()

@router.get("/", response_model=schemas.${CAP_ENDPOINT_NAME}Response)
def read_${ENDPOINT_NAME}():
    return {"message": "Hello from ${ENDPOINT_NAME}"}
EOF

# Create schema file
echo "Creating schema file: $SCHEMA_FILE"
cat <<EOF > "$SCHEMA_FILE"
from pydantic import BaseModel

class ${CAP_ENDPOINT_NAME}Response(BaseModel):
    message: str
EOF

# Update API router
echo "Updating API router: $API_ROUTER_FILE"
if ! grep -q "from app.api.v1.endpoints import $ENDPOINT_NAME" "$API_ROUTER_FILE"; then
    TEMP_FILE=$(mktemp)

    # Insert import at line 2
    sed "2i\\
from app.api.v1.endpoints import $ENDPOINT_NAME" "$API_ROUTER_FILE" > "$TEMP_FILE"

    # Append include_router
    echo "api_router.include_router(${ENDPOINT_NAME}.router, prefix=\"/${ENDPOINT_NAME}\", tags=[\"${ENDPOINT_NAME}\"])" >> "$TEMP_FILE"

    mv "$TEMP_FILE" "$API_ROUTER_FILE"
else
    echo "Endpoint seems to be already registered in api.py"
fi

echo "Endpoint '$ENDPOINT_NAME' created successfully!"
