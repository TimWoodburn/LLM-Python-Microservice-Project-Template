from typing import Any

from app.core.config import settings
from app.repositories.base import BaseRepository


class MockRepository(BaseRepository):
    """
    A mock implementation of the repository for testing and initial template logic.
    """

    async def ping(self) -> bool:
        # Simulate a connection check driven by configuration
        return settings.MOCK_DB_REACHABLE

    async def get_all(self) -> list[Any]:
        return [{"id": 1, "name": "Mock Item"}]


# Global instance for Dependency Injection
repo = MockRepository()
