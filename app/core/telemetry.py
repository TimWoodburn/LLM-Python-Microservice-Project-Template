import functools
import time
from collections.abc import Callable
from contextlib import contextmanager
from typing import Any, TypeVar

from app.logging.setup import get_logger

log = get_logger(__name__)

F = TypeVar("F", bound=Callable[..., Any])

def monitor(func: F) -> F:
    """
    Decorator to measure and log the execution time of a function.

    Usage:
        @monitor
        def heavy_computation():
            ...
    """
    @functools.wraps(func)
    def wrapper(*args: Any, **kwargs: Any) -> Any:
        start_time = time.perf_counter()
        try:
            result = func(*args, **kwargs)
            return result
        finally:
            duration_ms = round((time.perf_counter() - start_time) * 1000, 2)
            log.info(
                "performance_metric",
                func_name=func.__name__,
                duration_ms=duration_ms,
                type="decorator"
            )
    return wrapper  # type: ignore

@contextmanager
def timer(block_name: str) -> Any:
    """
    Context manager to measure and log the execution time of a code block.

    Usage:
        with timer("data_parsing"):
            ...
    """
    start_time = time.perf_counter()
    try:
        yield
    finally:
        duration_ms = round((time.perf_counter() - start_time) * 1000, 2)
        log.info(
            "performance_metric",
            block_name=block_name,
            duration_ms=duration_ms,
            type="context_manager"
        )
