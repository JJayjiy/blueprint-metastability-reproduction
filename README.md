# Blueprint Metastability Reproduction

[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Go Version](https://img.shields.io/badge/go-1.20+-blue.svg)](https://golang.org/)
[![Docker](https://img.shields.io/badge/docker-required-blue.svg)](https://docker.com/)

A comprehensive reproduction environment for studying **Type 1 Metastability Failure** in distributed microservices systems using the Blueprint DSB Hotel application.

## 🎯 What is Metastability?

**Metastability** is a critical failure mode in distributed systems where a system becomes "stuck" in a degraded state and cannot recover, even after the original problem (high load) is removed. It's like a system that gets "trapped" in poor performance.

### The Three-Phase Test Pattern

1. **Phase 1 (Baseline):** 2,000 requests over 60s = 33 RPS
2. **Phase 2 (Trigger):** 10,000 requests over 30s = 333 RPS ← HIGH LOAD SPIKE  
3. **Phase 3 (Metastable):** 2,000 requests over 30s = 67 RPS ← System stuck in bad state

**Expected Result:** System should recover in Phase 3, but remains degraded due to metastability.

## 🚀 Quick Start

### Prerequisites

- **Go 1.20+** - [Install Go](https://golang.org/doc/install)
- **Docker** - [Install Docker](https://docker.com/get-started)
- **Protocol Buffers** - [Install protoc](https://grpc.io/docs/protoc-installation/)
- **Python 3.6+** (for analysis) - [Install Python](https://python.org/)

### One-Command Setup

```bash
# Clone and setup
git clone <this-repo-url>
cd blueprint-metastability-reproduction

# Install dependencies (macOS)
brew install go docker protobuf python3
pip3 install pandas numpy matplotlib

# Install dependencies (Ubuntu/Debian)
sudo apt update
sudo apt install golang-go docker.io docker-compose protobuf-compiler python3 python3-pip
pip3 install pandas numpy matplotlib
```

### Run Metastability Test

```bash
# 1. Compile the application
cd examples/dsb_hotel
go run wiring/main.go -w original -o build

# 2. Start services
cd build/docker
docker-compose up -d

# 3. Run the test
cd ../wlgen/wlgen_proc/cmplx_workload/workloadgen
./run_metastability_test.sh
```

## 📊 What You'll See

### Normal System Behavior
- **Phase 1:** Good performance (95%+ success rate)
- **Phase 2:** Degraded performance (60-80% success rate)  
- **Phase 3:** **Recovers** to good performance ✅

### Metastable System Behavior  
- **Phase 1:** Good performance (95%+ success rate)
- **Phase 2:** Degraded performance (60-80% success rate)
- **Phase 3:** **Stays degraded** (60-80% success rate) ❌ ← **This is metastability!**

## 🔍 Analysis Results

The test generates:
- **CSV files** with detailed timing data for every request
- **Analysis graphs** showing latency progression across phases
- **Success rate metrics** demonstrating the metastability pattern
- **Temporal breakdown** of when and why the system fails

## 🏗️ Architecture

The DSB Hotel application demonstrates metastability through:

### Microservices Architecture
- **Frontend Service** - HTTP API gateway
- **6 Backend Services** - Search, Geo, Rate, Profile, Reservation, Recommendation, User
- **6 MongoDB Instances** - One per service
- **3 Memcached Instances** - Caching layer
- **Jaeger** - Distributed tracing

### Request Amplification
At 333 RPS (Phase 2):
- **1,250 gRPC calls/sec** to backend services
- **4,830 database operations/sec** across 6 MongoDB instances  
- **4,000+ cache operations/sec** across 3 Memcached instances
- **System operates 60% over capacity**

### Root Causes
1. **Database Connection Pool Exhaustion**
2. **Cache Eviction Under Load** 
3. **Positive Feedback Loops**
4. **No Circuit Breakers or Load Shedding**

## 📈 Research Applications

This reproduction environment is valuable for:

- **Understanding** how microservices fail under load
- **Testing** resilience mechanisms (circuit breakers, load shedding)
- **Researching** distributed systems failure modes
- **Benchmarking** different architectural choices
- **Studying** metastability patterns in real systems

## 🛠️ Development

### Project Structure

```
├── examples/dsb_hotel/          # DSB Hotel application
│   ├── wiring/                  # Blueprint wiring specs
│   ├── workflow/                # Service implementations  
│   └── tests/                   # Unit tests
├── docs/                        # Documentation
├── scripts/                     # Analysis scripts
└── METASTABILITY_REPRODUCTION_GUIDE.md  # Detailed setup guide
```

### Adding New Tests

1. **Modify workload patterns** in `examples/dsb_hotel/wiring/build/wlgen/wlgen_proc/cmplx_workload/workloadgen/workload.go`
2. **Add new analysis scripts** in the analysis directory
3. **Create new wiring specs** for different topologies

### Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📚 Documentation

- **[Detailed Setup Guide](METASTABILITY_REPRODUCTION_GUIDE.md)** - Complete step-by-step instructions
- **[Blueprint Documentation](docs/manual/)** - Blueprint framework docs
- **[DSB Hotel README](examples/dsb_hotel/README.md)** - Application-specific docs

## 🆘 Troubleshooting

### Common Issues

**`go mod download` fails:**
```bash
go work sync
go mod download
```

**Docker services won't start:**
```bash
docker-compose down
docker-compose up -d
```

**Services not responding:**
```bash
# Check service health
curl http://localhost:9000/health
docker-compose logs
```

**Analysis scripts fail:**
```bash
pip3 install pandas numpy matplotlib
```

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **Blueprint Team** - For the excellent microservices framework
- **DeathStarBench** - For the original hotel reservation application
- **Research Community** - For advancing distributed systems understanding

## 📞 Support

- **Issues** - [GitHub Issues](https://github.com/your-org/blueprint-metastability-reproduction/issues)
- **Discussions** - [GitHub Discussions](https://github.com/your-org/blueprint-metastability-reproduction/discussions)
- **Documentation** - [Wiki](https://github.com/your-org/blueprint-metastability-reproduction/wiki)

---

**Note:** This reproduction environment is designed for research and educational purposes. The patterns observed are characteristic of distributed systems under extreme load and demonstrate important failure modes in microservice architectures.