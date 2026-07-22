from pathlib import Path
import json

def test_report_exists():
    assert Path("/app/report.json").exists()

def test_report_keys():
    data=json.loads(Path("/app/report.json").read_text())
    assert "total_requests" in data
    assert "unique_ips" in data
    assert "top_path" in data
