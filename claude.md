# MCP Universe - Fork for MCP Gateway Testing

## Project Overview

This is a fork of the original MCP Universe repository, specifically created to test and evaluate an MCP gateway implementation.

## Project Goals

### 1. Initial Testing Phase
- **Objective**: Run repository management tests using direct Anthropic API access
- **Approach**: Use personal Anthropic API key to establish baseline performance
- **Test Suite**: Repository management benchmark (34 GitHub-related tasks)
- **Models**: Testing with Claude 4.5 models (Sonnet, Opus, Haiku)

### 2. MCP Gateway Integration Phase
- **Objective**: Test the same benchmarks through an MCP gateway
- **Approach**: Configure the gateway URL and route requests through it
- **Purpose**: Validate gateway functionality and performance

### 3. Comparison & Analysis Phase
- **Objective**: Compare direct API vs. gateway performance
- **Metrics to Compare**:
  - Test pass/fail rates
  - Response times
  - Token usage
  - Cost efficiency
  - Error rates
  - Overall reliability

## Current Status

**Phase**: Initial Setup
**Next Step**: Run repository management tests with direct Anthropic API

## Implementation Plan

### Step 1: Direct Anthropic API Testing (Current)
Detailed implementation plan saved at: `REPO_MANAGEMENT_TEST_PLAN.md`

**Summary**:
1. Configure `.env` with `ANTHROPIC_API_KEY` and GitHub credentials
2. Update `mcpuniverse/benchmark/configs/test/repository_management.yaml`:
   - Change `type: openai` → `type: claude`
   - Set `model_name` to Claude 4.5 variant
3. Run benchmark: `pytest tests/benchmark/test_benchmark_repository_management.py`
4. Collect baseline metrics and results

### Step 2: MCP Gateway Testing (Planned)
1. Configure MCP gateway URL in environment
2. Update configuration to route through gateway
3. Run the same benchmark suite
4. Collect gateway performance metrics

### Step 3: Comparison Analysis (Planned)
1. Compare direct API vs. gateway results
2. Document performance differences
3. Identify optimization opportunities
4. Generate comprehensive comparison report

## Repository Structure

Key files and directories:
- `REPO_MANAGEMENT_TEST_PLAN.md` - Detailed test execution plan
- `mcpuniverse/benchmark/configs/test/` - Benchmark configurations
- `tests/benchmark/` - Benchmark test suites
- `log/` - Test execution logs and reports
- `.env` - Environment configuration (not committed)

## Reference Documentation

### Previous Work
- **OpenRouter Migration Plan**: `/Users/hev/.claude/plans/soft-swimming-snowflake.md`
  - Documents previous effort to consolidate LLM providers
  - Not currently active for this fork

### Claude 4.5 Models
| Model | API Name | Use Case |
|-------|----------|----------|
| Sonnet 4.5 | `claude-sonnet-4-5-20250929` | Balanced performance/cost |
| Opus 4.5 | `claude-opus-4-5-20251101` | Maximum capability |
| Haiku 4.5 | `claude-haiku-4-5` | Speed/cost optimization |

## Testing Methodology

### Baseline Testing (Direct API)
- **Provider**: Anthropic (direct API)
- **Authentication**: `ANTHROPIC_API_KEY`
- **Configuration**: `type: claude` in YAML config
- **Benchmark**: Repository management (34 tasks)

### Gateway Testing (Upcoming)
- **Provider**: MCP Gateway
- **Authentication**: Gateway-specific credentials
- **Configuration**: Gateway URL + model routing
- **Benchmark**: Same 34 repository management tasks

### Comparison Metrics
1. **Functional Metrics**
   - Task success rate
   - Correctness of outputs
   - Error handling

2. **Performance Metrics**
   - Request latency
   - Total execution time
   - Throughput

3. **Cost Metrics**
   - Token usage
   - API costs
   - Resource utilization

4. **Reliability Metrics**
   - Error rates
   - Retry counts
   - Failure patterns

## Next Steps

1. ✅ Create implementation plan (REPO_MANAGEMENT_TEST_PLAN.md)
2. ⏳ Set up environment (.env file)
3. ⏳ Run baseline tests with direct Anthropic API
4. ⏳ Document baseline results
5. ⏳ Configure MCP gateway
6. ⏳ Run gateway tests
7. ⏳ Generate comparison analysis
8. ⏳ Document findings and recommendations

---

**Last Updated**: 2025-12-07
**Primary Contact**: [Your contact info]
**Original Repository**: [Link to upstream MCP-Universe]
