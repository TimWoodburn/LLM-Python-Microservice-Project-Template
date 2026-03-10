from abc import ABC, abstractmethod
from typing import Any


class BaseRepository(ABC):
    """
    Abstract base class for the Repository Pattern.
    Ensures that domain logic is decoupled from storage implementation.
    """

    @abstractmethod
    async def ping(self) -> bool:
        """Check if the storage backend is reachable."""
        pass

    @abstractmethod
    async def get_all(self) -> list[Any]:
        """Retrieve all items."""
        pass
