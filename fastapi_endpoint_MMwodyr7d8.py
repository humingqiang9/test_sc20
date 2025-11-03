from fastapi import FastAPI
import uvicorn
from pydantic import BaseModel
from typing import Optional
import random
import string

app = FastAPI()

class Item(BaseModel):
    name: str
    description: Optional[str] = None
    price: float
    tax: Optional[float] = None

@app.post("/items/")
async def create_item(item: Item):
    """
    FastAPI endpoint that accepts a POST request with item data
    """
    item_dict = item.dict()
    if item.tax:
        price_with_tax = item.price + item.tax
        item_dict.update({"price_with_tax": price_with_tax})
    
    # Generate a random ID for the item
    random_id = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    item_dict["id"] = random_id
    
    return item_dict

@app.get("/")
async def root():
    return {"message": "FastAPI POST endpoint is working!"}

if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)
