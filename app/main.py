import sys
from collections.abc import AsyncGenerator
from contextlib import asynccontextmanager

import structlog
from fastapi import FastAPI
from starlette.middleware.cors import CORSMiddleware

from app.api.v1.router import api_router
from app.core.config import settings
from app.logging.middleware import RequestLoggingMiddleware
from app.logging.setup import configure_logging
from app.repositories.mock import repo


@asynccontextmanager
async def lifespan(app: FastAPI) -> AsyncGenerator[None, None]:
    """
    Lifespan context manager for startup and shutdown events.
    In a microservice, this is where we guard against 'Ghost Nodes'.
    """
    # ── Startup ──
    # Check critical dependencies
    is_reachable = await repo.ping()
    if not is_reachable:
        structlog.get_logger().error("Critical dependency unreachable. Shutting down.")
        sys.exit(1)

    structlog.get_logger().info("Microservice started successfully", project=settings.PROJECT_NAME)

    yield

    # ── Shutdown ──
    structlog.get_logger().info("Microservice shutting down")


def create_app() -> FastAPI:
    """Application factory for FastAPI."""
    configure_logging()
    application = FastAPI(
        title=settings.PROJECT_NAME,
        version=settings.VERSION,
        lifespan=lifespan,
        root_path=settings.ROOT_PATH,
    )

    # Register Request Logging & Correlation ID Middleware
    application.add_middleware(RequestLoggingMiddleware)

    # Set up CORS (allow-all by default in template, restrict in specialization)
    application.add_middleware(
        CORSMiddleware,
        allow_origins=["*"],
        allow_credentials=True,
        allow_methods=["*"],
        allow_headers=["*"],
    )

    # Include API Router
    application.include_router(api_router, prefix=settings.API_V1_STR)

    return application


app = create_app()
