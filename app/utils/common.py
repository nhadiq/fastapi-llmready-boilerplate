from datetime import UTC, datetime


def get_utc_now() -> datetime:
    """Returns the current UTC timestamp."""
    return datetime.now(UTC)


def format_datetime(dt: datetime) -> str:
    """Formats a datetime object to ISO 8601 string."""
    return dt.isoformat()
