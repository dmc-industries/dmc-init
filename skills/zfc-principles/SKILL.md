---
description: |
  This skill should be used when the user asks about "ZFC", "Zero Framework Cognition",
  "architecture principles", "AI orchestration", "thin shell architecture", "what code
  should AI write vs application code", "delegation to AI", or discusses separating
  reasoning from orchestration. Provides guidance on building applications that delegate
  all reasoning to AI while maintaining deterministic orchestration shells.
---

# Zero Framework Cognition (ZFC) Principles

## Core Principle

> **This application is pure orchestration that delegates ALL reasoning to external AI.**

Build a "thin, safe, deterministic shell" around AI reasoning with strong guardrails and observability. The application handles IO and policy; AI handles decisions.

## The Mental Model

Think of your application as a **conductor**, not a **musician**:
- Conductor: coordinates, enforces timing, ensures policy compliance
- Musicians (AI): make the creative/reasoning decisions

Your code should never "think" - it should only orchestrate.

## What's Allowed (ZFC-Compliant)

### IO and Plumbing
- Read/write files, list directories, parse JSON
- Persist to stores, watch events, index documents
- Network calls, serialization/deserialization

### Structural Safety Checks
- Schema validation, required fields verification
- Path traversal prevention, timeout enforcement
- Cancellation handling, input sanitization

### Policy Enforcement
- Budget caps, rate limits, confidence thresholds
- "Don't run without approval" gates
- Permission checks, audit logging

### Mechanical Transforms
- Parameter substitution (`${param}` replacement)
- Compilation, formatting
- Rendering AI-provided data

### State Management
- Lifecycle tracking, progress monitoring
- Mission journaling, escalation policy execution
- Session state, workflow coordination

## What's Forbidden (ZFC-Violations)

### Ranking/Scoring/Selection
❌ Any algorithm that chooses among alternatives based on heuristics or weights
```python
# VIOLATION: Code is making a judgment call
def select_best_approach(approaches):
    return max(approaches, key=lambda a: a.complexity_score)
```

### Plan/Composition/Scheduling
❌ Decisions about dependencies, ordering, parallelization, retry policies
```python
# VIOLATION: Code decides execution order
if task.is_critical:
    run_first(task)
```

### Semantic Analysis
❌ Inferring complexity, scope, file dependencies
❌ Determining "what should be done next"
```python
# VIOLATION: Code interprets meaning
if "urgent" in task.description.lower():
    priority = "high"
```

### Heuristic Classification
❌ Keyword-based routing, fallback decision trees
❌ Domain-specific rules embedded in code
```python
# VIOLATION: Hardcoded domain logic
if file.endswith(".test.ts"):
    category = "test"
```

### Quality Judgment
❌ Opinionated validation beyond structural safety
❌ Recommendations like "test-first recommended"
```python
# VIOLATION: Code has opinions
if coverage < 80:
    warn("Consider adding more tests")
```

## The Correct Flow

```
1. GATHER RAW CONTEXT (IO only)
   ↓ User intent, project files, constraints, mission state

2. CALL AI FOR DECISIONS
   ↓ Classification, selection, composition
   ↓ Ordering, validation, next steps

3. VALIDATE STRUCTURE
   ↓ Schema conformance, safety checks
   ↓ Policy enforcement

4. EXECUTE MECHANICALLY
   → Run AI's decisions without modification
```

## Practical Examples

### Good: Delegating a Decision
```python
# Ask AI to classify, then mechanically route
classification = await ai.classify(task)
handlers[classification.type].execute(task)  # No judgment in routing
```

### Bad: Making the Decision
```python
# Code decides based on keywords
if "bug" in task.title:
    return bug_handler
elif "feature" in task.title:
    return feature_handler
```

### Good: Structural Validation
```python
# Schema check - no judgment, just structure
if not task.get("id") or not task.get("title"):
    raise ValidationError("Missing required fields")
```

### Bad: Semantic Validation
```python
# Code interprets quality
if len(task.description) < 50:
    raise ValidationError("Description too brief")
```

## Why ZFC Matters

1. **Consistency** - AI reasoning is coherent; scattered heuristics aren't
2. **Maintainability** - No "magic rules" buried in code
3. **Adaptability** - AI improves; hardcoded rules don't
4. **Debuggability** - All decisions trace to AI calls
5. **Testability** - Orchestration is deterministic and mockable

## Integration with BEADS

ZFC and BEADS are complementary:
- **BEADS** = workflow discipline (how you work)
- **ZFC** = architecture discipline (how you build)

When building tools for BEADS workflows, apply ZFC: the `bd` CLI does orchestration, AI does reasoning about what work to prioritize or how to structure issues.
