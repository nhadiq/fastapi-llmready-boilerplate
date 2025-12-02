from fastapi import APIRouter

from app.api.v1.endpoints import health, new_feature

api_router = APIRouter()
api_router.include_router(health.router, tags=["health"])
api_router.include_router(
    new_feature.router, prefix="/new_feature", tags=["new_feature"]
)
