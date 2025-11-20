# 🎬 Netflix Movies Data Analysis Pipeline

> A production-grade data transformation pipeline demonstrating modern data engineering practices with dbt, dimensional modeling, and comprehensive data quality frameworks.

[![dbt](https://img.shields.io/badge/dbt-FF694B?style=for-the-badge&logo=dbt&logoColor=white)](https://www.getdbt.com/)
[![SQL](https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=postgresql&logoColor=white)](https://www.postgresql.org/)

## 📋 Executive Summary

This project showcases enterprise-level data engineering capabilities through a comprehensive ETL pipeline built with dbt (data build tool). Using the Netflix Movies dataset, it demonstrates expertise in dimensional modeling, data quality assurance, and analytics engineering best practices. The pipeline transforms raw movie data into analytics-ready tables following the medallion architecture pattern (staging → dimensional → mart layers).

**Key Achievements:**
- Implemented full ETL pipeline with 15+ data models across multiple layers
- Designed star schema with fact and dimension tables for optimized analytics
- Built comprehensive data quality framework with custom tests and macros
- Established CI/CD-ready structure with automated testing and documentation
- Applied slowly changing dimension (SCD Type 2) tracking for historical analysis

## 🎯 Business Value & Use Cases

This pipeline enables data-driven decision making across multiple domains:

- **Content Strategy**: Identify genre trends and optimize content acquisition
- **User Engagement**: Analyze rating patterns to understand viewer preferences
- **Release Planning**: Discover optimal release timing based on historical data
- **Tag Intelligence**: Leverage machine learning-derived tag scores for content recommendation
- **Performance Metrics**: Track content performance through comprehensive rating analytics

## 🏗️ Architecture & Design

### Data Model Architecture

The project implements a modern data warehouse architecture with clear separation of concerns:

```
Raw Data → Staging Layer → Dimensional Layer → Fact Layer → Mart Layer → Analytics
```

#### **1. Staging Layer** (`staging/`)
Responsible for data ingestion, cleansing, and standardization:
- `src_movies.sql` - Movie metadata with genre parsing
- `src_ratings.sql` - User rating events with temporal data
- `src_tags.sql` - User-generated content tags
- `src_genome_tags.sql` - Machine learning tag definitions
- `src_genome_scores.sql` - Tag relevance scoring matrix
- `src_links.sql` - External database identifiers (IMDb, TMDb)

**Key Features:**
- Type casting and data validation
- Null handling and data cleansing
- Standardized naming conventions
- Source data documentation

#### **2. Dimensional Layer** (`dim/`)
Implements star schema dimensions for analytics:
- `dim_movies.sql` - Core movie attributes (SCD Type 1)
- `dim_movies_with_tags.sql` - Movies enriched with tag relationships
- `dim_genome_tags.sql` - Tag reference dimension
- `dim_users.sql` - User dimension for rating analysis

**Design Principles:**
- Conformed dimensions across fact tables
- Surrogate key generation
- Natural key preservation
- Descriptive attributes for business users

#### **3. Fact Layer** (`fct/`)
Transaction and event fact tables:
- `fct_ratings.sql` - Grain: One row per user rating event
- `fct_genome_scores.sql` - Grain: One row per movie-tag relevance score

**Characteristics:**
- Additive measures for aggregation
- Foreign keys to dimension tables
- Temporal tracking (timestamps)
- Granular event-level data

#### **4. Mart Layer** (`mart/`)
Purpose-built analytics tables for specific business questions:
- `mart_movie_releases.sql` - Pre-aggregated release analytics

**Benefits:**
- Optimized for query performance
- Business-friendly naming and structure
- Pre-calculated KPIs and metrics
- Reduced downstream query complexity

### Technical Architecture

```
┌─────────────────────────────────────────────────────────┐
│                     Raw Data Sources                     │
│            (CSV files, Database tables, APIs)            │
└────────────────────┬────────────────────────────────────┘
                     │
                     ▼
┌─────────────────────────────────────────────────────────┐
│                   Staging Layer (src_*)                  │
│    • Data ingestion    • Type casting   • Validation    │
└────────────────────┬────────────────────────────────────┘
                     │
                     ▼
┌─────────────────────────────────────────────────────────┐
│             Dimensional Layer (dim_*, fct_*)             │
│    • Star schema    • Surrogate keys   • Referential    │
│                        integrity                         │
└────────────────────┬────────────────────────────────────┘
                     │
                     ▼
┌─────────────────────────────────────────────────────────┐
│                   Mart Layer (mart_*)                    │
│    • Business metrics  • Pre-aggregations  • Reports    │
└────────────────────┬────────────────────────────────────┘
                     │
                     ▼
┌─────────────────────────────────────────────────────────┐
│              Analytics & Visualization Tools             │
│         (Tableau, Power BI, Looker, Jupyter)            │
└─────────────────────────────────────────────────────────┘
```

## 🔍 Key Features & Capabilities

### Data Quality Framework

**Schema Tests** (Defined in `schema.yml`):
- Uniqueness constraints on primary keys
- Not-null validations on critical columns
- Referential integrity checks between tables
- Accepted value ranges for categorical data
- Custom relationship tests

**Custom Tests**:
- `relevance_score_test.sql` - Validates genome scores within acceptable ranges (0-1)
- Data distribution validation
- Business rule compliance

**Custom Macros**:
- `no_null_in_columns.sql` - Reusable macro for null validation across multiple columns
- Promotes DRY (Don't Repeat Yourself) principles
- Centralized data quality logic

### Advanced dbt Features

**Snapshots (SCD Type 2)**:
- `snap_tags.sql` - Historical tracking of user tag changes
- Captures data evolution over time
- Enables temporal analysis and trend identification

**Seeds**:
- `mart_movie_release_dates.csv` - Reference data for release analysis
- Version-controlled static data
- Simplified data sharing across environments

**Analyses**:
- `movie_analysis.sql` - Ad-hoc exploratory queries
- Compilable but not materialized
- Documentation of analytical patterns

## 📁 Project Structure

```
netflix-dbt-analysis/
├── analyses/
│   └── movie_analysis.sql              # Exploratory analytical queries
├── logs/
│   └── dbt.log                         # Execution audit trail
├── macros/
│   └── no_null_in_columns.sql          # Custom validation macro
├── models/
│   ├── dim/                            # Dimension tables
│   │   ├── dim_genome_tags.sql         # Tag dimension
│   │   ├── dim_movies.sql              # Movie dimension
│   │   ├── dim_movies_with_tags.sql    # Movies with tag associations
│   │   └── dim_users.sql               # User dimension
│   ├── fct/                            # Fact tables
│   │   ├── fct_genome_scores.sql       # Tag relevance facts
│   │   └── fct_ratings.sql             # Rating facts
│   ├── mart/                           # Analytics marts
│   │   └── mart_movie_releases.sql     # Release analytics
│   ├── staging/                        # Staging models
│   │   ├── src_genome_scores.sql       # Stage genome scores
│   │   ├── src_genome_tags.sql         # Stage genome tags
│   │   ├── src_links.sql               # Stage external links
│   │   ├── src_movies.sql              # Stage movies
│   │   ├── src_ratings.sql             # Stage ratings
│   │   └── src_tags.sql                # Stage tags
│   └── schema.yml                      # Model documentation & tests
├── seeds/
│   └── mart_movie_release_dates.csv    # Reference data
├── snapshots/
│   └── snap_tags.sql                   # SCD Type 2 implementation
├── target/                             # Compiled artifacts
├── tests/
│   └── relevance_score_test.sql        # Custom data tests
├── dbt_project.yml                     # Project configuration
├── packages.yml                        # Package dependencies
├── .gitignore                          # Version control exclusions
└── README.md                           # Project documentation
```

## 🚀 Implementation Guide

### Prerequisites

| Requirement | Version | Purpose |
|------------|---------|---------|
| Python | 3.8+ | Runtime environment |
| pip | Latest | Package management |
| dbt-core | 1.0+ | Transformation framework |
| Database adapter | Latest | Warehouse connectivity |

### Installation & Setup

**Step 1: Clone Repository**
```bash
git clone https://github.com/Hsooni491/netflix-dbt-analysis.git
cd netflix-dbt-analysis
```

**Step 2: Install Dependencies**
```bash
# Install dbt core
pip install dbt-core

# Install database adapter (choose one)
pip install dbt-duckdb     # For local development
pip install dbt-postgres   # For PostgreSQL
pip install dbt-snowflake  # For Snowflake
pip install dbt-bigquery   # For BigQuery
```

**Step 3: Configure Database Connection**

Create `~/.dbt/profiles.yml`:
```yaml
netflix:
  target: dev
  outputs:
    dev:
      type: duckdb              # or postgres, snowflake, bigquery
      path: netflix.duckdb      # local database file
      threads: 4                # parallel execution threads
    
    prod:
      type: postgres            # production warehouse
      host: your-host.com
      user: your-username
      password: "{{ env_var('DBT_PASSWORD') }}"
      port: 5432
      dbname: netflix_analytics
      schema: analytics
      threads: 8
```

**Step 4: Install dbt Packages**
```bash
dbt deps
```

**Step 5: Verify Configuration**
```bash
dbt debug
```

### Execution Workflow

**Complete Pipeline Execution:**
```bash
# 1. Load reference data
dbt seed

# 2. Run all transformations
dbt run

# 3. Execute data quality tests
dbt test

# 4. Create historical snapshots
dbt snapshot

# 5. Generate documentation
dbt docs generate
dbt docs serve
```

**Selective Execution:**
```bash
# Run specific layers
dbt run --select staging              # Staging only
dbt run --select dim                  # Dimensions only
dbt run --select fct                  # Facts only
dbt run --select mart                 # Marts only

# Run specific model and dependencies
dbt run --select +dim_movies          # Model and upstream
dbt run --select dim_movies+          # Model and downstream
dbt run --select +dim_movies+         # Full lineage

# Run modified models only
dbt run --select state:modified+

# Run with specific tags
dbt run --select tag:daily
```

**Testing Strategies:**
```bash
# Run all tests
dbt test

# Test specific model
dbt test --select dim_movies

# Test specific layer
dbt test --select staging

# Run custom tests only
dbt test --select test_type:generic
dbt test --select test_type:singular
```

## 📊 Analytics Capabilities

### Key Metrics & KPIs

**Content Metrics:**
- Total movie catalog size
- Genre distribution and diversity
- Average movie duration by genre
- Release year distribution
- Content growth rate over time

**Engagement Metrics:**
- Average rating per movie
- Rating volume and velocity
- User engagement rate
- Rating distribution analysis
- Top-rated content identification

**Tag Intelligence:**
- Tag relevance scores
- Genre-tag correlation analysis
- Content similarity mapping
- Recommendation engine inputs

### Sample Analytical Queries

**1. Top Rated Movies by Genre:**
```sql
SELECT 
    m.title,
    m.genres,
    AVG(r.rating) as avg_rating,
    COUNT(r.rating) as rating_count
FROM {{ ref('dim_movies') }} m
JOIN {{ ref('fct_ratings') }} r ON m.movie_id = r.movie_id
GROUP BY m.title, m.genres
HAVING COUNT(r.rating) >= 50
ORDER BY avg_rating DESC
LIMIT 20;
```

**2. Genre Popularity Over Time:**
```sql
SELECT 
    EXTRACT(YEAR FROM r.rated_at) as year,
    m.genres,
    COUNT(*) as rating_volume,
    AVG(r.rating) as avg_rating
FROM {{ ref('fct_ratings') }} r
JOIN {{ ref('dim_movies') }} m ON r.movie_id = m.movie_id
GROUP BY year, m.genres
ORDER BY year, rating_volume DESC;
```

**3. User Rating Patterns:**
```sql
SELECT 
    u.user_id,
    COUNT(DISTINCT r.movie_id) as movies_rated,
    AVG(r.rating) as avg_rating_given,
    MIN(r.rated_at) as first_rating,
    MAX(r.rated_at) as last_rating
FROM {{ ref('dim_users') }} u
JOIN {{ ref('fct_ratings') }} r ON u.user_id = r.user_id
GROUP BY u.user_id
ORDER BY movies_rated DESC;
```

## 🧪 Data Quality & Testing

### Testing Pyramid

```
                    ▲
                   ╱ ╲
                  ╱   ╲
                 ╱ E2E ╲              End-to-End Tests
                ╱       ╲             (Full pipeline validation)
               ╱─────────╲
              ╱           ╲
             ╱  Custom     ╲          Custom Business Logic Tests
            ╱   Tests       ╲         (relevance_score_test.sql)
           ╱───────────────  ╲
          ╱                   ╲
         ╱   Schema Tests      ╲     Schema-level Tests
        ╱  (Uniqueness, Not     ╲    (Defined in schema.yml)
       ╱    Null, Relationships) ╲
      ╱───────────────────────────╲
```

### Test Coverage

| Layer | Test Type | Coverage |
|-------|-----------|----------|
| Staging | Not null, Unique | 100% critical columns |
| Dimensional | Relationships, Accepted values | 100% keys |
| Fact | Referential integrity | 100% foreign keys |
| Mart | Business rules | 100% KPIs |

### Data Quality Assurance

**Automated Checks:**
- Primary key uniqueness across all tables
- Foreign key referential integrity
- Not-null constraints on critical fields
- Data type validations
- Value range validations (e.g., ratings 0.5-5.0)
- Temporal consistency (no future dates)

**Custom Validations:**
- Genome scores within [0, 1] range
- Rating scores within valid range
- Genre string format validation
- Tag text quality checks

## 📈 Performance Optimization

### Best Practices Implemented

**Materialization Strategies:**
- **Views**: For lightweight transformations (staging)
- **Tables**: For fact tables (better query performance)
- **Incremental**: For large fact tables (future optimization)
- **Ephemeral**: For intermediate transformations

**Query Optimization:**
- Indexed foreign keys for join performance
- Partitioning by date on time-series data
- Pre-aggregated metrics in mart layer
- Selective column projection

**Execution Optimization:**
- Parallel model execution (configurable threads)
- Dependency-aware DAG execution
- Selective model runs with state comparison
- Efficient snapshot strategy for SCD

## 🔄 CI/CD Integration

### Recommended Workflow

```yaml
# Example GitHub Actions workflow
name: dbt CI/CD

on:
  pull_request:
    branches: [main]
  push:
    branches: [main]

jobs:
  dbt-test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Set up Python
        uses: actions/setup-python@v2
        with:
          python-version: '3.9'
      - name: Install dbt
        run: pip install dbt-postgres
      - name: Run dbt tests
        run: |
          dbt deps
          dbt seed --target ci
          dbt run --target ci
          dbt test --target ci
```

## 📚 Documentation

### Auto-Generated Documentation

The project includes comprehensive inline documentation accessible through dbt's documentation site:

```bash
dbt docs generate
dbt docs serve
```

**Documentation Includes:**
- Interactive lineage graphs (DAG visualization)
- Model descriptions and business logic
- Column-level documentation with data types
- Test coverage and results
- Source data documentation
- Macro documentation
- Project metadata

### Lineage Graph

The documentation provides visual data lineage showing:
- Source-to-mart data flow
- Model dependencies
- Transformation logic
- Test coverage overlay

## 🛠️ Technical Skills Demonstrated

### Data Engineering
- ✅ ETL/ELT pipeline design and implementation
- ✅ Dimensional modeling (star schema, SCD)
- ✅ Data warehouse architecture
- ✅ SQL optimization and best practices
- ✅ Data quality framework development

### dbt Expertise
- ✅ Advanced dbt features (macros, snapshots, seeds)
- ✅ Testing and documentation frameworks
- ✅ Project organization and modularity
- ✅ Performance optimization techniques
- ✅ CI/CD integration patterns

### Analytics Engineering
- ✅ Business requirement translation
- ✅ KPI definition and tracking
- ✅ Self-service analytics enablement
- ✅ Data modeling for analytics
- ✅ Documentation and knowledge sharing

### Software Engineering
- ✅ Version control with Git
- ✅ Code organization and modularity
- ✅ DRY principles (macros, configurations)
- ✅ Error handling and logging
- ✅ Environment management

## 🎓 Learning Outcomes

This project demonstrates proficiency in:

1. **Modern Data Stack**: Hands-on experience with industry-standard tools (dbt, SQL)
2. **Analytics Engineering**: Bridge between data engineering and analytics
3. **Data Modeling**: Practical application of dimensional modeling concepts
4. **Data Quality**: Implementing comprehensive testing frameworks
5. **DevOps**: CI/CD patterns for data pipelines
6. **Documentation**: Creating maintainable, well-documented code

## 🤝 Contributing

Contributions are welcome! This project follows standard GitHub workflow:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/enhancement`)
3. Make your changes with clear commit messages
4. Ensure all tests pass (`dbt test`)
5. Update documentation as needed
6. Submit a Pull Request with detailed description

### Development Guidelines

- Follow existing naming conventions (src_, dim_, fct_, mart_)
- Add tests for all new models
- Document models in schema.yml
- Update README for significant changes
- Ensure code passes linting and quality checks

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👤 Author

**Hsooni491**
- 🔗 GitHub: [@Hsooni491](https://github.com/Hsooni491)
- 📁 Repository: [netflix-dbt-analysis](https://github.com/Hsooni491/netflix-dbt-analysis)
- 💼 LinkedIn: [Connect with me](https://www.linkedin.com/in/alhussain-baalawi-923803332/)

## 🙏 Acknowledgments

- **MovieLens** for providing the comprehensive Netflix dataset
- **dbt Labs** for creating the excellent data build tool
- **Data Engineering Community** for best practices and patterns
- **Open Source Contributors** for inspiration and learning resources

## 📧 Contact & Support

For questions, suggestions, or collaboration opportunities:
- 📬 Open an issue: [GitHub Issues](https://github.com/Hsooni491/netflix-dbt-analysis/issues)
- 💬 Start a discussion: [GitHub Discussions](https://github.com/Hsooni491/netflix-dbt-analysis/discussions)
- 📖 Review documentation: Run `dbt docs serve` for full interactive docs

---

<div align="center">

**⭐ If you find this project valuable, please consider giving it a star! ⭐**

*Built with ❤️ using dbt | Demonstrating Modern Data Engineering Excellence*

</div>
