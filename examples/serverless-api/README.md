# Serverless API Example

Build a REST API using Cloud Functions and Firestore.

## 📋 Overview

This example demonstrates:
- HTTP Cloud Functions
- CRUD operations with Firestore
- RESTful API design
- JSON responses
- Error handling

## 🏗️ Architecture

```
Client → Cloud Function (API) → Firestore
```

## 📡 API Endpoints

- `GET /items` - List all items
- `GET /items/:id` - Get single item
- `POST /items` - Create item
- `PUT /items/:id` - Update item
- `DELETE /items/:id` - Delete item

## 🚀 Deployment

### 1. Install Dependencies

```bash
cd examples/serverless-api/function
pip install -r requirements.txt
```

### 2. Deploy with Terraform

```bash
cd examples/serverless-api
terraform init
terraform plan
terraform apply
```

### 3. Test API

```bash
# Get function URL from output
FUNCTION_URL=$(terraform output -raw function_url)

# Create item
curl -X POST $FUNCTION_URL/items \
  -H "Content-Type: application/json" \
  -d '{"name": "Test Item", "description": "A test"}'

# List items
curl $FUNCTION_URL/items

# Get specific item
curl $FUNCTION_URL/items/{item_id}

# Update item
curl -X PUT $FUNCTION_URL/items/{item_id} \
  -H "Content-Type: application/json" \
  -d '{"name": "Updated Item"}'

# Delete item
curl -X DELETE $FUNCTION_URL/items/{item_id}
```

## 📁 File Structure

```
serverless-api/
├── main.tf              # Terraform configuration
├── variables.tf         # Variables
├── outputs.tf          # Outputs
├── function/           # Cloud Function code
│   ├── main.py         # API implementation
│   ├── requirements.txt
│   └── firestore.py    # Firestore helper
└── README.md
```

## 💡 Features

### CORS Support
Handles cross-origin requests for web clients.

### Input Validation
Validates request data before processing.

### Error Handling
Returns appropriate HTTP status codes and error messages.

### Firestore Integration
Uses Firestore for persistent storage.

## 🔒 Security

To add authentication:

```python
def require_auth(func):
    def wrapper(request):
        token = request.headers.get('Authorization')
        # Verify token
        return func(request)
    return wrapper

@require_auth
def protected_endpoint(request):
    # Your code here
```

## 🧹 Cleanup

```bash
terraform destroy
```

## 📚 Learn More

- [Cloud Functions Documentation](https://cloud.google.com/functions/docs)
- [Firestore Documentation](https://cloud.google.com/firestore/docs)

