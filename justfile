# Default recipe
default:
    @just --list

# Start all services
up:
    docker compose up --build -d

# Stop all services
down:
    docker compose down

# View logs
logs:
    docker compose logs -f

# Run Claude Code benchmark (quick mode - 3 tasks, 5 iterations)
benchmark:
    docker compose exec mcpuniverse python -m pytest tests/benchmark/test_benchmark_repository_management_claude_code.py -v -s

# Run Claude Code benchmark (full mode - 10 tasks, 10 iterations)
benchmark-full:
    docker compose exec mcpuniverse env BENCHMARK_MODE=full python -m pytest tests/benchmark/test_benchmark_repository_management_claude_code.py -v -s

# Shell into the mcpuniverse container
shell:
    docker compose exec mcpuniverse bash
