# Task 4 - Local Latency Benchmark

Date: 19 November 2026
Environment: Local Docker deployment
LLM: Ollama qwen2.5:3b

## Health Endpoint
- Requests: 10
- Average latency: 2.69 ms
- Minimum latency: 2.13 ms
- Maximum latency: 4.76 ms

## RAG Query Endpoint
- Requests: 3
- Successful grounded queries: 3/3
- Average latency: 13,540.13 ms
- Minimum latency: 5,424.27 ms
- Maximum latency: 29,671.86 ms

## Notes
- Results are from a local test environment.
- RAG latency includes retrieval, reranking and LLM generation.
- Results are indicative and are not production performance guarantees.

---

## Latest Benchmark Run

Date: 26 December 2026
Environment: Local Docker deployment
LLM: Ollama qwen2.5:3b

### Health Endpoint
- Requests: 10
- Average latency: 2.65 ms
- Minimum latency: 2.37 ms
- Maximum latency: 3.47 ms

### RAG Query Endpoint
- Requests: 3
- Successful grounded queries: 3/3
- Average latency: 11,721.75 ms
- Minimum latency: 6,390.55 ms
- Maximum latency: 22,272.61 ms

### Notes
- Results are from a local test environment.
- RAG latency includes retrieval, reranking and LLM generation.
- All three benchmark queries produced successfully grounded answers.
- Results are indicative and are not production performance guarantees.
