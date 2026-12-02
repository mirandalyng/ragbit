# CI / CD

# Setup 

## Install ruff to your dev packages - go to the root of your repo and run 

```bash
uv add --dev ruff
```

```bash 
uv run ruff check . 

uv run ruff format --check .
````

```bash
uv run ruff  ckeck . --fix
```

## Also add pre-commit to your pyproject.toml and the following 

```toml
[dependency-groups]
dev = ["ruff>=0.17.6", "pre-commit"] **pre commit**

[tool.ruff]
line-length = 100
target-version = "py313"

[tool.ruff.lint]
select = [
    "E",  # pycodestyle errors, E501 line too long, E711 comparison to None
    "F",  # pyflakes, F401 - imported but unused, F841 - local variable assigned but not used
    "I",  # import sorting
    "B",  # bugbear - design problems
    "UP", # pyupgrade - modernize code
]
```

## Then to install pre-commit 
```bash
uv sync --all-packages
```

## Now add the rules to .pre-commit-config.yaml in the root 
and install the pre-commit hooks 

**.pre-commit-config.yaml**
```python 

repos:
  - repo: https://github.com/astral-sh/ruff-pre-commit
    rev: v0.17.6 # use the version you have in uv.lock
    hooks:
      - id: ruff-check # linting
        args: [--fix, --exit-non-zero-on-fix]
      - id: ruff-format # formatting (optional, remove if you don't use ruff format)
```

```bash
uv run pre-commit install
```


## see .git 
- pilla inte här 
```bash
cd .git 
ls 
cd hooks 
ls
```


## Workflow 
- create yaml 
- 
## Set up källor: 

Startsida: https://docs.astral.sh/ruff/

Tutorial: https://docs.astral.sh/ruff/tutorial/ är bäst 
att börja med. Där går de igenom hur man installerar och kör ruff check och ruff format.

Konfiguration: https://docs.astral.sh/ruff/configuration/ förklarar pyproject.toml, select, exclude och per-file-ignores.

Regler: https://docs.astral.sh/ruff/rules/ listar alla regelkoder, till exempel F401 och E402, med förklaring och exempel.

Formatering: https://docs.astral.sh/ruff/formatter/ beskriver ruff format och hur det skiljer sig från Black.

Editor-integration: https://docs.astral.sh/ruff/editors/ visar hur du får ruff att köra automatiskt i VS Code, vilket ni redan har en .vscode/settings.json för.


