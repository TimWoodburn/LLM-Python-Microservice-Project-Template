import pytest
from app.core.telemetry import monitor, timer
from unittest.mock import patch

@monitor
def sample_function(x, y):
    return x + y

def test_monitor_decorator():
    with patch("app.core.telemetry.log.info") as mock_log:
        result = sample_function(2, 3)
        assert result == 5
        
        # Verify that log.info was called
        mock_log.assert_called_once()
        args, kwargs = mock_log.call_args
        assert args[0] == "performance_metric"
        assert kwargs["func_name"] == "sample_function"
        assert "duration_ms" in kwargs
        assert kwargs["type"] == "decorator"

def test_timer_context_manager():
    with patch("app.core.telemetry.log.info") as mock_log:
        with timer("test_block"):
            # Simulate some work
            x = 0
            for i in range(100):
                x += i
        
        # Verify that log.info was called
        mock_log.assert_called_once()
        args, kwargs = mock_log.call_args
        assert args[0] == "performance_metric"
        assert kwargs["block_name"] == "test_block"
        assert "duration_ms" in kwargs
        assert kwargs["type"] == "context_manager"
