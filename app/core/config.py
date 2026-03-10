from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    model_config = SettingsConfigDict(
        env_file=".env",
        env_file_encoding="utf-8",
        case_sensitive=True,
    )

    # Core Settings
    PROJECT_NAME: str = "LLM-Python-Microservice"
    VERSION: str = "0.8.0"
    API_V1_STR: str = "/api/v1"

    # Infrastructure Settings
    LOG_LEVEL: str = "INFO"
    LOG_FORMAT: str = "json"  # "pretty" or "json"

    # Gateway Settings
    ROOT_PATH: str = ""

    # Example Mock Storage Setting
    MOCK_DB_REACHABLE: bool = True


settings = Settings()
