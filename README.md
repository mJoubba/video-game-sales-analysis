# Video Game Sales Analysis

## Project Overview

This project explores a dataset of video game sales to understand trends in the gaming industry.

The goal is to analyze which games, genres, platforms, and publishers have generated the most sales over time.

The analysis was performed using PostgreSQL.

---

## Dataset

The dataset contains information about video game sales across multiple platforms and regions.

Main columns include:

- game_name
- platform
- release_year
- genre
- publisher
- global_sales

The dataset contains **16,598 games** spanning from **1980 to 2020**.

---

## Questions Explored

The analysis answers several questions:

- What are the top-selling video games?
- Which genres generate the most global sales?
- Which platforms dominate the market?
- How have video game sales evolved over time?
- Which publishers release the most games?
- Which platform dominates each year?

---

## SQL Skills Demonstrated

This project demonstrates several SQL techniques:

- GROUP BY and filtering
- Common Table Expressions (CTE)
- Window functions (`DENSE_RANK`)
- Ranking within groups
- Time-based analysis

---

## Project Structure
``` bash
video-game-sales-analysis
│
├── data
│   └── vgsales.csv
│
├── sql
│   ├── create_table.sql
│   ├── exploratory_queries.sql
│   └── analysis_queries.sql
│
└── results
    └── insights.md
```