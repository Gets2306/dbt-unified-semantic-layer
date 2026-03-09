# Unified Reporting Semantic Layer using dbt

## Overview

In enterprise reporting ecosystems, transformation logic is often fragmented across upstream datamarts, legacy ETL systems, and BI tools. This leads to inconsistent metric definitions and duplicated business logic.

This project demonstrates the implementation of a centralized semantic layer using dbt and MetricFlow to unify transformation logic and standardize business metrics for downstream BI tools.

---

## Architecture Approach

The solution centralizes:

- Conformed dimensions
- Fact modeling
- Declarative metric definitions
- Time-based aggregation using a date spine

All metric logic is moved out of BI dashboards and governed within the semantic layer.

---

## Project Structure

- `core_models/`
  - `DIMENSION/`
  - `FACT/`
- `semantic_layer/`
  - `semantic_definition/`
  - `metricflow_time_spine.sql`

---

## Key Capabilities

- Dimensional modeling (star schema)
- Reusable semantic models
- Centralized metric governance
- Time spine implementation
- BI-tool agnostic reporting layer

---

## Technologies Used

- dbt
- MetricFlow
- SQL
- Semantic Layer Architecture
- Dimensional Modeling

---

## Running the Project

Install dbt:
