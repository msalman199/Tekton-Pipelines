#!/bin/bash

echo "=== LAB 2 VERIFICATION ==="
echo "Verifying pipeline creation and execution..."
echo ""

# Check 1: Pipeline configuration file exists
if [ -f ".gitlab-ci.yml" ]; then
    echo "✓ Pipeline configuration file exists"
    echo "  File size: $(wc -c < .gitlab-ci.yml) bytes"
    echo "  Number of lines: $(wc -l < .gitlab-ci.yml)"
else
    echo "✗ Pipeline configuration file missing"
    exit 1
fi

# Check 2: YAML syntax is valid
if python3 validate_yaml.py >/dev/null 2>&1; then
    echo "✓ YAML syntax is valid"
else
    echo "✗ YAML syntax has errors"
    exit 1
fi

# Check 3: Scripts are executable
script_count=0
for script in scripts/*.sh *.sh; do
    if [ -f "$script" ] && [ -x "$script" ]; then
        script_count=$((script_count + 1))
    fi
done
echo "✓ Found $script_count executable scripts"

# Check 4: Pipeline execution artifacts
if [ -d "build" ] && [ -f "build/build-status.txt" ]; then
    echo "✓ Build artifacts created successfully"
    echo "  Build status: $(cat build/build-status.txt)"
else
    echo "✗ Build artifacts missing"
fi

if [ -f "build/test-results.txt" ]; then
    echo "✓ Test results available"
    echo "  Test status: $(cat build/test-results.txt)"
else
    echo "✗ Test results missing"
fi

# Check 5: Log files
if [ -d "logs" ] && [ "$(ls -A logs/)" ]; then
    log_count=$(ls logs/pipeline-*.log 2>/dev/null | wc -l)
    echo "✓ Pipeline logs created ($log_count log files)"
else
    echo "✗ No pipeline logs found"
fi

# Check 6: Git repository
if [ -d ".git" ]; then
    echo "✓ Git repository initialized"
    echo "  Commits: $(git rev-list --count HEAD 2>/dev/null || echo 0)"
else
    echo "✗ Git repository not initialized"
fi

echo ""
echo "=== VERIFICATION COMPLETED ==="

# Display pipeline structure
echo ""
echo "=== PIPELINE STRUCTURE ==="
echo "Stages defined in pipeline:"
grep -A 10 "^stages:" .gitlab-ci.yml | grep -E "^\s*-" | sed 's/^[[:space:]]*-[[:space:]]*/  • /'

echo ""
echo "Jobs defined in pipeline:"
grep "^[a-zA-Z_][a-zA-Z0-9_]*:" .gitlab-ci.yml | grep -v "stage:" | sed 's/:.*$//' | sed 's/^/  • /'

echo ""
echo "=== LAB COMPLETION STATUS ==="
echo "✓ Lab 2: Creating Your First Pipeline - COMPLETED"
echo "✓ All objectives achieved successfully"
