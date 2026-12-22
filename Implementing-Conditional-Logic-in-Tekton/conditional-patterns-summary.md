# Tekton Conditional Logic Patterns Summary

## When Expressions Operators

### Equality Operators
- **in**: Value must be in the specified list
- **notin**: Value must NOT be in the specified list

### Usage Examples

#### 1. Environment-based Conditions
```yaml
when:
- input: "$(params.environment)"
  operator: in
  values: ["prod", "production"]
```

#### 2. Boolean Parameter Conditions
```yaml
when:
- input: "$(params.skip-tests)"
  operator: in
  values: ["false"]
```

#### 3. Multiple Condition Logic (AND)
```yaml
when:
- input: "$(params.environment)"
  operator: in
  values: ["prod"]
- input: "$(params.security-scan)"
  operator: in
  values: ["clean"]
```

#### 4. Pattern Matching
```yaml
when:
- input: "$(params.branch-name)"
  operator: in
  values: ["hotfix/*", "fix/*"]
```

## Best Practices

1. **Use descriptive parameter names** for clarity
2. **Combine multiple conditions** for complex logic
3. **Provide default values** for optional parameters
4. **Test all conditional paths** thoroughly
5. **Document conditional logic** in pipeline descriptions

## Common Patterns

### Feature Branch Workflow
- Skip certain tasks for feature branches
- Run additional validation for main branch

### Environment-specific Deployment
- Different deployment strategies per environment
- Additional security checks for production

### Conditional Testing
- Skip expensive tests in development
- Run full test suite for production deployments
