#!/bin/bash

# hack to mock git commands as part of action.yaml so that we could simulate dags only deploy scenario without making any additional commits

# Check if the script was invoked with "git diff"
if [[ "$1" == "diff" ]]; then
  echo "e2e-setup/astro-project/dags/exampledag.py"
  # Airflow does not read this file, so it must not turn an inferred deploy into an image deploy
  echo "e2e-setup/astro-project/README.md"
elif [[ "$1" == "fetch" ]]; then
  echo "Handling git fetch, doing nothing"
elif [[ "$1" == "cat-file" ]]; then
  echo "Handling git cat-file, doing nothing"
else
  echo "Error: git mock script isn't configured to handle $1" >&2
  exit 1
fi
