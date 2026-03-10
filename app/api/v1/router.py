from fastapi import APIRouter

from app.core.config import settings

api_router = APIRouter()


@api_router.get("/health", tags=["system"])
async def health_check() -> dict[str, str]:
    """
    Standard health check endpoint for orchestrators (Docker/K8s).
    """
    return {"status": "ok", "service": settings.PROJECT_NAME}


@api_router.get("/meta", tags=["system"])
async def get_metadata() -> dict[str, str]:
    """
    Reflects service metadata from configuration.
    """
    return {
        "name": settings.PROJECT_NAME,
        "version": settings.VERSION,
        "api_prefix": settings.API_V1_STR,
    }
