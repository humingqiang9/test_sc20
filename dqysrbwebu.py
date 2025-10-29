from fastapi import FastAPI
import uvicorn
from pydantic import BaseModel
from typing import Optional
import uuid

app = FastAPI()

# Define a request model
class PostRequest(BaseModel):
    name: str
    description: Optional[str] = None
    value: Optional[int] = None

# Define a response model
class PostResponse(BaseModel):
    id: str
    message: str
    received_data: PostRequest

@app.post("/data", response_model=PostResponse)
async def create_item(item: PostRequest):
    """
    POST endpoint that accepts data and returns a response with a unique ID
    """
    # Generate a unique ID for the request
    unique_id = str(uuid.uuid4())
    
    # Process the received data
    response_data = PostResponse(
        id=unique_id,
        message="Data received successfully",
        received_data=item
    )
    
    return response_data

# Health check endpoint
@app.get("/health")
async def health_check():
    return {"status": "healthy"}

if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)