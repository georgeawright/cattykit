.PHONY: replication replication-full unit tests

replication:
	uv run python -m pytest tests/replication --basic

replication-full:
	uv run python -m pytest -s tests/replication --full

unit:
	uv run python -m pytest tests/unit

tests:
	uv run python -m pytest tests
