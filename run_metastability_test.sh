#!/bin/bash

# Metastability Test Automation Script
# DSB Hotel Application - Type 1 Metastability Failure

set -e  # Exit on any error

echo "🚀 Starting Metastability Reproduction Test"
echo "============================================="

# Configuration
FRONTEND_ADDR="localhost:9000"
OUTPUT_DIR="metastability_test_$(date +%Y%m%d_%H%M%S)"
PHASE1_DURATION="60s"
PHASE2_DURATION="30s" 
PHASE3_DURATION="30s"
PHASE1_TPUT=2000
PHASE2_TPUT=10000
PHASE3_TPUT=2000

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check prerequisites
check_prerequisites() {
    print_status "Checking prerequisites..."
    
    # Check if Docker is running
    if ! docker info > /dev/null 2>&1; then
        print_error "Docker is not running. Please start Docker and try again."
        exit 1
    fi
    
    # Check if services are running
    if ! curl -s http://localhost:9000/health > /dev/null 2>&1; then
        print_error "Hotel services are not running. Please start them first:"
        echo "  cd build/docker && docker-compose up -d"
        exit 1
    fi
    
    print_success "Prerequisites check passed"
}

# Create output directory
create_output_dir() {
    mkdir -p "$OUTPUT_DIR"
    print_status "Created output directory: $OUTPUT_DIR"
}

# Run Phase 1: Baseline
run_phase1() {
    print_status "Starting Phase 1: Baseline (${PHASE1_TPUT} requests over ${PHASE1_DURATION})"
    
    ./wlgen_proc \
        -outfile="$OUTPUT_DIR/metastability_type1_phase1.csv" \
        -duration="$PHASE1_DURATION" \
        -tput=$PHASE1_TPUT \
        -frontend_service.http.dial_addr=$FRONTEND_ADDR
    
    print_success "Phase 1 completed - Baseline load"
}

# Run Phase 2: Trigger
run_phase2() {
    print_status "Starting Phase 2: Trigger (${PHASE2_TPUT} requests over ${PHASE2_DURATION})"
    print_warning "This will create a high load spike that may trigger metastability"
    
    ./wlgen_proc \
        -outfile="$OUTPUT_DIR/metastability_type1_phase2T.csv" \
        -duration="$PHASE2_DURATION" \
        -tput=$PHASE2_TPUT \
        -frontend_service.http.dial_addr=$FRONTEND_ADDR
    
    print_success "Phase 2 completed - High load spike"
}

# Run Phase 3: Metastable State
run_phase3() {
    print_status "Starting Phase 3: Metastable State (${PHASE3_TPUT} requests over ${PHASE3_DURATION})"
    print_warning "If metastability occurred, performance should remain degraded"
    
    ./wlgen_proc \
        -outfile="$OUTPUT_DIR/metastability_type1_phase3T.csv" \
        -duration="$PHASE3_DURATION" \
        -tput=$PHASE3_TPUT \
        -frontend_service.http.dial_addr=$FRONTEND_ADDR
    
    print_success "Phase 3 completed - Metastable state"
}

# Analyze results
analyze_results() {
    print_status "Analyzing results..."
    
    # Check if analysis script exists
    if [ -f "analyze_metastability.py" ]; then
        python3 analyze_metastability.py \
            "$OUTPUT_DIR/metastability_type1_phase1.csv" \
            "$OUTPUT_DIR/metastability_type1_phase2T.csv" \
            "$OUTPUT_DIR/metastability_type1_phase3T.csv"
        
        # Move generated files to output directory
        mv metastability_type1_complete_analysis.png "$OUTPUT_DIR/" 2>/dev/null || true
        
        print_success "Analysis completed - Check $OUTPUT_DIR for results"
    else
        print_warning "Analysis script not found. Manual analysis required."
    fi
}

# Generate summary report
generate_summary() {
    print_status "Generating summary report..."
    
    cat > "$OUTPUT_DIR/test_summary.md" << EOF
# Metastability Test Summary
Generated: $(date)

## Test Configuration
- **Phase 1:** ${PHASE1_TPUT} requests over ${PHASE1_DURATION} (Baseline)
- **Phase 2:** ${PHASE2_TPUT} requests over ${PHASE2_DURATION} (Trigger)
- **Phase 3:** ${PHASE3_TPUT} requests over ${PHASE3_DURATION} (Metastable)

## Files Generated
- \`metastability_type1_phase1.csv\` - Phase 1 data
- \`metastability_type1_phase2T.csv\` - Phase 2 data  
- \`metastability_type1_phase3T.csv\` - Phase 3 data
- \`metastability_type1_complete_analysis.png\` - Analysis graph (if available)

## Expected Results
- **Phase 1:** Normal performance (95%+ success rate)
- **Phase 2:** Performance degradation (60-80% success rate)
- **Phase 3:** Continued degradation (60-80% success rate) - **This indicates metastability!**

## Analysis
Use the CSV files to analyze:
1. Success rates across phases
2. Latency patterns (average and P99)
3. Error rates and types
4. Temporal progression of performance

## Next Steps
1. Review the analysis graph
2. Examine CSV data for patterns
3. Compare Phase 1 vs Phase 3 performance
4. Look for evidence of metastability (Phase 3 should recover but doesn't)
EOF

    print_success "Summary report generated: $OUTPUT_DIR/test_summary.md"
}

# Main execution
main() {
    echo "🎯 Metastability Test - DSB Hotel Application"
    echo "=============================================="
    echo ""
    
    # Check if we're in the right directory
    if [ ! -f "wlgen_proc" ]; then
        print_error "wlgen_proc not found. Please run this script from the workload generator directory:"
        echo "  cd build/wlgen/wlgen_proc/cmplx_workload/workloadgen"
        exit 1
    fi
    
    check_prerequisites
    create_output_dir
    
    echo ""
    print_status "Starting three-phase metastability test..."
    echo ""
    
    # Run all phases
    run_phase1
    echo ""
    run_phase2  
    echo ""
    run_phase3
    echo ""
    
    # Analyze results
    analyze_results
    echo ""
    
    # Generate summary
    generate_summary
    echo ""
    
    print_success "Metastability test completed!"
    echo ""
    echo "📊 Results available in: $OUTPUT_DIR"
    echo "📈 Check the analysis graph and CSV files for metastability patterns"
    echo ""
    echo "🔍 Key indicators of metastability:"
    echo "   - Phase 3 performance should recover but doesn't"
    echo "   - Latency remains high in Phase 3"
    echo "   - Success rate stays degraded in Phase 3"
    echo ""
    echo "📚 See METASTABILITY_REPRODUCTION_GUIDE.md for detailed analysis instructions"
}

# Run main function
main "$@"
