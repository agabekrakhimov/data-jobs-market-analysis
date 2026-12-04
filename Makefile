# Workflow for src/data_generator.py and src/analysis.py.
PYTHON ?= python3
export MPLBACKEND := Agg
export PYTHONPATH := src

.ONESHELL:
.SHELLFLAGS = -ec
.PHONY: install lint test run

install:
	$(PYTHON) -m pip install -r requirements.txt

lint:
	$(PYTHON) -m compileall -q src

test:
	$(PYTHON) - <<'PY'
	from data_generator import generate_dataset

	df = generate_dataset(200)
	required = {
	    "job_id",
	    "role",
	    "experience_level",
	    "country",
	    "salary_usd",
	    "remote_type",
	    "company_size",
	    "industry",
	    "skills",
	    "posting_date",
	    "year",
	    "month",
	}
	missing = required - set(df.columns)
	assert len(df) == 200, len(df)
	assert not missing, sorted(missing)
	assert df["salary_usd"].between(30_000, 350_000).all()
	assert df["posting_date"].is_monotonic_increasing
	assert set(df["remote_type"]) <= {"Remote", "Hybrid", "On-site"}
	print("ok: %d rows" % len(df))
	PY

run:
	$(PYTHON) src/data_generator.py
	$(PYTHON) src/analysis.py
