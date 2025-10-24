---
name: Metastability Issue
about: Report issues with metastability reproduction or analysis
title: '[METASTABILITY] '
labels: metastability, bug
assignees: ''
---

## Metastability Issue Description
Describe the specific metastability issue you're experiencing.

## Test Configuration
- **Phase 1:** [e.g. 2K requests over 60s]
- **Phase 2:** [e.g. 10K requests over 30s] 
- **Phase 3:** [e.g. 2K requests over 30s]

## Expected vs Actual Results

### Expected Results
- Phase 1: Normal performance (95%+ success rate)
- Phase 2: Performance degradation (60-80% success rate)
- Phase 3: **Should recover** but doesn't (metastability)

### Actual Results
- Phase 1: [Your results]
- Phase 2: [Your results]
- Phase 3: [Your results]

## Performance Metrics
- **Success Rate:** [e.g. 95% → 60% → 60%]
- **Average Latency:** [e.g. 50ms → 2000ms → 2000ms]
- **P99 Latency:** [e.g. 500ms → 10000ms → 10000ms]

## System Configuration
- **OS:** [e.g. Ubuntu 20.04]
- **Memory:** [e.g. 16GB]
- **CPU:** [e.g. 8 cores]
- **Docker Resources:** [e.g. 8GB memory limit]

## Error Messages
```
Paste any error messages here
```

## Logs
```
Paste relevant logs here
```

## Analysis Files
If you have CSV files or analysis results, please attach them or describe the patterns you see.

## Troubleshooting Attempted
- [ ] Checked Docker services are running
- [ ] Verified all prerequisites are installed
- [ ] Tried different load patterns
- [ ] Checked system resources
- [ ] Reviewed the detailed setup guide

## Additional Context
Add any other context about the metastability issue here.

## Checklist
- [ ] I have followed the setup guide
- [ ] I have provided performance metrics
- [ ] I have included error messages/logs
- [ ] I have described the expected vs actual behavior
