import json
import os
from google.cloud import firestore

# Initialize Firestore client
db = firestore.Client(project=os.environ.get('PROJECT_ID'))
COLLECTION = 'items'


def main(request):
    """
    Main HTTP Cloud Function entry point.
    Handles CRUD operations for items.
    """
    # Enable CORS
    if request.method == 'OPTIONS':
        headers = {
            'Access-Control-Allow-Origin': '*',
            'Access-Control-Allow-Methods': 'GET, POST, PUT, DELETE',
            'Access-Control-Allow-Headers': 'Content-Type',
            'Access-Control-Max-Age': '3600'
        }
        return ('', 204, headers)

    headers = {
        'Access-Control-Allow-Origin': '*',
        'Content-Type': 'application/json'
    }

    try:
        # Parse request path
        path = request.path.strip('/')
        parts = path.split('/')
        
        # Route requests
        if request.method == 'GET' and len(parts) == 1:
            # GET /items - List all items
            return (json.dumps(list_items()), 200, headers)
        
        elif request.method == 'POST' and len(parts) == 1:
            # POST /items - Create item
            data = request.get_json()
            return (json.dumps(create_item(data)), 201, headers)
        
        elif request.method == 'GET' and len(parts) == 2:
            # GET /items/:id - Get single item
            item_id = parts[1]
            item = get_item(item_id)
            if item:
                return (json.dumps(item), 200, headers)
            else:
                return (json.dumps({'error': 'Item not found'}), 404, headers)
        
        elif request.method == 'PUT' and len(parts) == 2:
            # PUT /items/:id - Update item
            item_id = parts[1]
            data = request.get_json()
            updated = update_item(item_id, data)
            if updated:
                return (json.dumps(updated), 200, headers)
            else:
                return (json.dumps({'error': 'Item not found'}), 404, headers)
        
        elif request.method == 'DELETE' and len(parts) == 2:
            # DELETE /items/:id - Delete item
            item_id = parts[1]
            if delete_item(item_id):
                return (json.dumps({'message': 'Item deleted'}), 200, headers)
            else:
                return (json.dumps({'error': 'Item not found'}), 404, headers)
        
        else:
            return (json.dumps({'error': 'Not found'}), 404, headers)
    
    except Exception as e:
        return (json.dumps({'error': str(e)}), 500, headers)


def list_items():
    """List all items from Firestore."""
    items = []
    docs = db.collection(COLLECTION).stream()
    for doc in docs:
        item = doc.to_dict()
        item['id'] = doc.id
        items.append(item)
    return {'items': items, 'count': len(items)}


def get_item(item_id):
    """Get a single item by ID."""
    doc_ref = db.collection(COLLECTION).document(item_id)
    doc = doc_ref.get()
    if doc.exists:
        item = doc.to_dict()
        item['id'] = doc.id
        return item
    return None


def create_item(data):
    """Create a new item."""
    if not data or 'name' not in data:
        raise ValueError('name is required')
    
    doc_ref = db.collection(COLLECTION).document()
    item = {
        'name': data['name'],
        'description': data.get('description', ''),
        'created_at': firestore.SERVER_TIMESTAMP
    }
    doc_ref.set(item)
    
    # Return created item
    item['id'] = doc_ref.id
    return item


def update_item(item_id, data):
    """Update an existing item."""
    doc_ref = db.collection(COLLECTION).document(item_id)
    doc = doc_ref.get()
    
    if not doc.exists:
        return None
    
    update_data = {}
    if 'name' in data:
        update_data['name'] = data['name']
    if 'description' in data:
        update_data['description'] = data['description']
    
    update_data['updated_at'] = firestore.SERVER_TIMESTAMP
    
    doc_ref.update(update_data)
    
    # Return updated item
    updated_doc = doc_ref.get()
    item = updated_doc.to_dict()
    item['id'] = item_id
    return item


def delete_item(item_id):
    """Delete an item."""
    doc_ref = db.collection(COLLECTION).document(item_id)
    doc = doc_ref.get()
    
    if not doc.exists:
        return False
    
    doc_ref.delete()
    return True

