# Contributing to Blueprint Metastability Reproduction

Thank you for your interest in contributing to this project! This document provides guidelines for contributing to the metastability reproduction environment.

## 🎯 How to Contribute

### Reporting Issues

1. **Bug Reports** - Use the [Bug Report template](.github/ISSUE_TEMPLATE/bug_report.md)
2. **Metastability Issues** - Use the [Metastability Issue template](.github/ISSUE_TEMPLATE/metastability_issue.md)
3. **Feature Requests** - Use the [Feature Request template](.github/ISSUE_TEMPLATE/feature_request.md)

### Code Contributions

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/amazing-feature`)
3. **Commit** your changes (`git commit -m 'Add amazing feature'`)
4. **Push** to the branch (`git push origin feature/amazing-feature`)
5. **Open** a Pull Request

## 🏗️ Development Setup

### Prerequisites
- Go 1.20+
- Docker
- Protocol Buffers
- Python 3.6+

### Local Development

```bash
# Clone your fork
git clone https://github.com/your-username/blueprint-metastability-reproduction.git
cd blueprint-metastability-reproduction

# Set up Go workspace
go work sync
go mod download

# Run tests
cd examples/dsb_hotel/tests
go test -v

# Compile application
cd ../wiring
go run main.go -w original -o build
```

## 📝 Code Style Guidelines

### Go Code
- Follow standard Go formatting (`gofmt`)
- Use meaningful variable and function names
- Add comments for public functions
- Write unit tests for new functionality

### Python Code
- Follow PEP 8 style guidelines
- Use type hints where appropriate
- Add docstrings for functions and classes
- Write tests for analysis scripts

### Documentation
- Update README.md for significant changes
- Add inline comments for complex logic
- Update setup guides for new dependencies

## 🧪 Testing

### Unit Tests
```bash
# Run Go unit tests
cd examples/dsb_hotel/tests
go test -v

# Run Python analysis tests
python -m pytest tests/
```

### Integration Tests
```bash
# Run full metastability test
./run_metastability_test.sh
```

### Test Coverage
- Aim for >80% test coverage
- Test both success and failure scenarios
- Include edge cases in test suites

## 📊 Analysis Contributions

### New Analysis Scripts
- Place in appropriate analysis directory
- Include comprehensive documentation
- Provide example usage
- Add to CI/CD pipeline if applicable

### Performance Improvements
- Benchmark before and after changes
- Document performance impact
- Consider memory usage and CPU utilization

## 🐛 Bug Fixes

### Before Submitting
1. **Reproduce** the bug locally
2. **Identify** the root cause
3. **Test** your fix thoroughly
4. **Update** documentation if needed

### Bug Fix Checklist
- [ ] Bug is reproducible
- [ ] Root cause is identified
- [ ] Fix is implemented
- [ ] Tests are added/updated
- [ ] Documentation is updated
- [ ] No regression tests fail

## 🚀 Feature Development

### New Features
- **Research Value** - How does this advance metastability understanding?
- **Usability** - Is it easy to use and understand?
- **Documentation** - Is it well-documented?
- **Testing** - Are there comprehensive tests?

### Feature Checklist
- [ ] Feature addresses a real need
- [ ] Implementation is well-designed
- [ ] Tests are comprehensive
- [ ] Documentation is complete
- [ ] Backward compatibility is maintained

## 📚 Documentation

### README Updates
- Update setup instructions for new dependencies
- Add new analysis tools to the documentation
- Include troubleshooting information

### Code Documentation
- Document complex algorithms
- Explain metastability concepts
- Provide usage examples

## 🔍 Review Process

### Pull Request Requirements
- [ ] Code follows style guidelines
- [ ] Tests pass locally
- [ ] Documentation is updated
- [ ] No breaking changes (or clearly documented)
- [ ] CI/CD pipeline passes

### Review Criteria
- **Functionality** - Does it work as intended?
- **Code Quality** - Is the code clean and maintainable?
- **Testing** - Are there adequate tests?
- **Documentation** - Is it well-documented?
- **Performance** - Does it impact performance?

## 🎯 Research Contributions

### Metastability Research
- **New Failure Patterns** - Document new metastability patterns
- **Analysis Methods** - Improve analysis techniques
- **Mitigation Strategies** - Test resilience mechanisms
- **Benchmarking** - Compare different architectures

### Academic Contributions
- **Citations** - Properly cite relevant research
- **Methodology** - Document experimental methodology
- **Results** - Share analysis results and insights
- **Reproducibility** - Ensure results are reproducible

## 📞 Getting Help

### Community Support
- **GitHub Discussions** - For questions and ideas
- **GitHub Issues** - For bug reports and feature requests
- **Pull Requests** - For code contributions

### Documentation
- **Setup Guide** - [METASTABILITY_REPRODUCTION_GUIDE.md](METASTABILITY_REPRODUCTION_GUIDE.md)
- **Blueprint Docs** - [docs/manual/](docs/manual/)
- **API Documentation** - [pkg.go.dev](https://pkg.go.dev/github.com/blueprint-uservices/blueprint)

## 🏆 Recognition

Contributors will be recognized in:
- **README.md** - Contributor list
- **Release Notes** - Feature acknowledgments
- **Research Papers** - Academic contributions

## 📄 License

By contributing, you agree that your contributions will be licensed under the MIT License.

---

Thank you for contributing to metastability research and distributed systems understanding!
