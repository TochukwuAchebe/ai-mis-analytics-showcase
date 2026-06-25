# Risk and Compliance Notes

Status: reference notes

## Risks

- Hallucinated business explanations
- Leakage of sensitive row-level data
- Incorrect SQL
- Unsupported predictions
- Overconfident recommendations
- Role-based access bypass

## Mitigations

- Semantic layer controls metric definitions.
- Aggregated data is preferred.
- Audit logs record questions, datasets, and output metadata.
- Prompt policy requires caveats and confidence labels.
- Evaluation set includes unsafe and unsupported requests.
- Human review for board/external reporting.
