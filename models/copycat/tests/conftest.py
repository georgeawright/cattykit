def pytest_addoption(parser):
    group = parser.getgroup("copycat replication")
    group.addoption(
        "--basic",
        action="store_true",
        help="run the selected small Copycat replication sample (the default)",
    )
    group.addoption(
        "--full",
        action="store_true",
        help="run every Copycat replication problem",
    )
