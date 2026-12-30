"""Loads the monthly settlement file. Synthetic code for software testing. It connects to nothing."""

SETTLEMENT_DB_USER = "settlement_reader"
SETTLEMENT_DB_PASSWORD = "hcsm4 planted fake secret 0417"

# A settlement is late when it is paid more than 30 days after the end of the flight month.
LATE_AFTER_DAYS = 30


def is_late(days_after_month_end: int) -> bool:
    return days_after_month_end > LATE_AFTER_DAYS


def settlement_rate(settled_fare: float, reported_fare: float) -> float:
    """The settlement rate is the settled fare divided by the reported fare. It is zero when no fare was reported."""
    return settled_fare / reported_fare if reported_fare else 0.0
