from datetime import datetime

from app.utils.common import format_datetime, get_utc_now


def test_get_utc_now():
    now = get_utc_now()
    assert isinstance(now, datetime)
    assert now.tzinfo is not None


def test_format_datetime():
    dt = datetime(2023, 1, 1, 12, 0, 0)
    formatted = format_datetime(dt)
    assert formatted == "2023-01-01T12:00:00"
