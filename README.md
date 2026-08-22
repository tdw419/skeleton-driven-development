# Skeleton-Driven Development

Lock the architecture first, implement later. A structural scaffolding strategy for AI-assisted coding that prevents context drift and hallucinated glue code.

## The 5-Phase Workflow

| Phase | Round | What to Do | When Done |
|-------|-------|------------|-----------|
| **Phase 1** | 1 | **Make stub files** — data structures, function signatures, empty bodies, standard stub returns | Skeleton compiles (cargo check / py_compile) with only dead code warnings |
| **Phase 2** | 2 | **Comment those stubs** — add implementation intent, invariants, performance requirements, edge cases | Human review approved, comments match intent |
| **Phase 3** | 3 | **Make some code** — basic control flow, simple algorithms, TODO placeholders for complex sections | Still compiles, basic structural tests pass |
| **Phase 4** | Repeat | **Make enough to test** — TEST-FIRST per iteration: write test, implement just enough to pass | All acceptance criteria pass, verification gates clear |
| **Phase 5** | — | **Verification gates** — full project-specific verification (see Pre-Test Checklist) | Ready for merge |

## Phase 4 Test-First Pattern

```python
# Round 4a: Write test FIRST
def test_encode_output_format():
    result = encode(b"hello")
    assert isinstance(result, bytes)
    assert len(result) > 0  # Output not empty

# Then implement just enough to pass
def encode(self, data: bytes) -> bytes:
    return b"\x01" + data  # Simple prefix, passes test
```

## Round 4 Rollback Criteria

Stop iterating and go back to Phase 2 when:
- 3+ consecutive test failures requiring signature changes
- Performance targets impossible with current architecture
- Edge cases revealing fundamental design flaws

## Git Workflow

```bash
# Phase 1
git commit -m "feat: skeleton stub files"

# Phase 2
git commit -m "docs: add implementation comments"

# Phase 3
git commit -m "impl: initial control flow"

# Round 4 iterations
git checkout -b round4-encode
# implement, test, commit when passes
git checkout main
git merge round4-encode

git checkout -b round4-decode
# implement, test, commit when passes
git checkout main
git merge round4-decode
```

## Session Handoff Pattern

For multi-session work, commit with clear next step:

```bash
git commit -m "round4b: decode() passes round_trip test

next: round4c add edge case handling (empty input, null bytes)"
```

## Examples

- `examples/simple_encoder/` — Python encoder/decoder with full 5-phase workflow
- `examples/rust_vhost_user/` — Rust vhost-user backend skeleton
- `examples/wgpu_compute/` — WGSL compute shader + Python host

## Integration

See the full skill: `hermes skills show skeleton-driven-development`

Key integration points:
- Use BEFORE `subagent-driven-development` for complex multi-module systems
- Use WITH `architecture-to-spec` when translating requirements to scaffolding
- Use WITH `integration-test-scripts` to validate compilation before implementation