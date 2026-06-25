from pathlib import Path


def test_queries_are_read_only():
    for path in Path("queries").glob("*.sql"):
        sql = path.read_text().lower()
        assert "delete " not in sql
        assert "update " not in sql
        assert "insert " not in sql
        assert "drop " not in sql


def test_mock_dataset_exists():
    assert Path("data/mock_mis_data.csv").exists()
