from abc import ABC, abstractmethod
from typing import Any, Generic, TypeVar

T = TypeVar("T")

class BaseService(ABC, Generic[T]):
    """
    Abstract Base Class for all business logic services.
    Encapsulates orchestration between repositories, external clients, and transformers.
    """

    @abstractmethod
    async def execute(self, *args: Any, **kwargs: Any) -> T:
        """Main entrypoint for the service logic."""
        raise NotImplementedError
