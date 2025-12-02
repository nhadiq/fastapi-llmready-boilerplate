from fastapi import APIRouter

from app.schemas import new_feature as schemas

router = APIRouter()


@router.get("/", response_model=schemas.NewFeatureResponse)
def read_new_feature():
    return {"message": "Hello from new_feature"}
