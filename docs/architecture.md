# Architecture

Status: reference architecture

## Data Flow

```mermaid
sequenceDiagram
  actor User
  participant UI
  participant API
  participant Policy as Policy/RBAC
  participant Semantic as Semantic layer
  participant Warehouse as Data warehouse
  participant LLM as AI explanation engine
  participant Audit
  User->>UI: Ask business question
  UI->>API: Submit query
  API->>Policy: Check role and data access
  API->>Semantic: Resolve metrics/entities
  Semantic->>Warehouse: Generate safe SQL
  Warehouse-->>Semantic: Aggregated results
  API->>LLM: Explain results with governed context
  API->>Audit: Log question, role, dataset, output metadata
  API-->>UI: Answer, chart data, caveats
```

## Guardrails

- Query only approved semantic-layer metrics.
- Return aggregated outputs by default.
- Log all user questions and generated query metadata.
- Never expose raw confidential records in AI prompts.
- Attach caveats to predictive or prescriptive recommendations.
