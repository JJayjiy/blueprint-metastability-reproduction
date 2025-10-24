# Quick Setup Guide

This is a condensed setup guide for getting the metastability reproduction environment running quickly.

## 🚀 One-Command Setup (macOS)

```bash
# Install dependencies
brew install go docker protobuf python3
pip3 install pandas numpy matplotlib

# Clone and setup
git clone <repo-url>
cd blueprint-metastability-reproduction
go work sync
go mod download
```

## 🚀 One-Command Setup (Ubuntu/Debian)

```bash
# Install dependencies
sudo apt update
sudo apt install golang-go docker.io docker-compose protobuf-compiler python3 python3-pip
pip3 install pandas numpy matplotlib

# Clone and setup
git clone <repo-url>
cd blueprint-metastability-reproduction
go work sync
go mod download
```

## ⚡ Quick Test

```bash
# 1. Compile
cd examples/dsb_hotel
go run wiring/main.go -w original -o build

# 2. Start services
cd build/docker
docker-compose up -d
sleep 60

# 3. Run test
cd ../wlgen/wlgen_proc/cmplx_workload/workloadgen
chmod +x run_metastability_test.sh
./run_metastability_test.sh
```

## 🔍 Verify Success

You should see:
- **Phase 1:** 95%+ success rate
- **Phase 2:** 60-80% success rate (degradation)
- **Phase 3:** 60-80% success rate (metastability - should recover but doesn't!)

## 📊 Results

Check the generated files:
- `metastability_test_*/` - CSV data and analysis
- `metastability_type1_complete_analysis.png` - Visualization

## 🆘 Troubleshooting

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
curl http://localhost:9000/health
docker-compose logs
```

## 📚 Full Documentation

For detailed setup instructions, see [METASTABILITY_REPRODUCTION_GUIDE.md](METASTABILITY_REPRODUCTION_GUIDE.md).

## 🎯 What This Tests

This reproduces **Type 1 Metastability Failure** - a critical distributed systems failure mode where systems get "stuck" in degraded performance even after load is reduced.

**Research Value:** Understanding how microservices fail under load and testing resilience mechanisms.
