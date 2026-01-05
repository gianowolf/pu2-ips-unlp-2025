VENV=.venv
PY=$(VENV)/bin/python
PIP=$(VENV)/bin/pip

.PHONY: venv install kernel lab clean

venv:
	python3 -m venv $(VENV)

install: venv
	$(PIP) install --upgrade pip
	$(PIP) install -r requirements.txt

kernel: install
	$(PY) -m ipykernel install --user --name pu2-audiofx --display-name "PU2 AudioFX"

lab: install
	$(VENV)/bin/jupyter lab

clean:
	rm -rf data/out/*
