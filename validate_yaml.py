#!/usr/bin/env python3
import yaml
import sys

try:
    with open('.gitlab-ci.yml', 'r') as file:
        yaml.safe_load(file)
    print("✓ YAML syntax is valid")
    sys.exit(0)
except yaml.YAMLError as e:
    print(f"✗ YAML syntax error: {e}")
    sys.exit(1)
except FileNotFoundError:
    print("✗ .gitlab-ci.yml file not found")
    sys.exit(1)
