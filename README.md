# Olist E-Commerce Sales & Seasonality BI (Talend + PostgreSQL + Power BI)

An end-to-end **Business Intelligence & Data Warehousing** project (Groupe 6) analyzing seasonal sales trends, customer geography, and product category performance on the Brazilian E-Commerce Olist dataset.

---

## 🎯 Objectives

- Design a **Star Schema Data Warehouse** (`DW_VENTES`) in PostgreSQL tailored for OLAP seasonality analysis.
- Build automated **ETL pipelines** in **Talend Open Studio** to extract, transform, and load dimensional (`d_client`, `d_produit`, `d_temps`) and fact (`f_saisonnalite`) tables.
- Execute analytical **SQL OLAP queries** (revenue trends, seasonality by category, geographic performance, average basket size).
- Deliver an interactive **Power BI dashboard** (`dashboard_ventes.pbix`) for executive reporting.

---

## ✨ Features & Architecture

- **Star Schema (`DW_VENTES`)**:
  - `f_saisonnalite`: Fact table containing unit price, quantity, shipping fees, and total order item amount.
  - `d_client`: Customer dimension (postal code, city, state, country).
  - `d_produit`: Product dimension (category, dimensions, weight).
  - `d_temps`: Time & seasonality dimension (year, quarter, month, season).
- **Talend Open Studio ETL Jobs** (`PROJET_BI_SAISONNALITE`):
  - `Load_D_CLIENT`
  - `Load_D_PRODUIT`
  - `Load_D_TEMPS`
  - `Load_F_SAISONNALITE`
- **OLAP SQL Queries** (`project BI/sql/queries.sql`) & **Power BI Report** (`project BI/powerbi/dashboard_ventes.pbix`).
- **Full Project Report**: `GROUPE_6/Rapport_BI_GROUPE_6.pdf`.

---

## 🛠️ Technologies & Tools

- **ETL**: Talend Open Studio for Data Integration (`TOS_DI 8.0.1`)
- **Database / Data Warehouse**: PostgreSQL 15+
- **BI & Visualization**: Microsoft Power BI Desktop
- **Query Language**: SQL (OLAP aggregations)

---

## 📂 Project Structure

```text
GROUPE_6/
├── Rapport_BI_GROUPE_6.pdf
└── Projet BI GROUPE 6/
    └── project BI/
        ├── datasets/
        │   └── sample/            # 50-row sample CSVs for quick inspection
        ├── etl/
        │   └── PROJET_BI_SAISONNALITE/   # Talend project, metadata & jobs
        ├── powerbi/
        │   └── dashboard_ventes.pbix
        ├── screenshots BI/        # Database, Talend & Power BI screenshots
        └── sql/
            ├── create_tables.sql
            └── queries.sql
```

---

## 📦 Dataset Setup (Olist Brazilian E-Commerce)

Full CSV datasets (~126 MB) are excluded from this repository to keep it lightweight. A small **50-row representative sample** is provided in `GROUPE_6/Projet BI GROUPE 6/project BI/datasets/sample/` for schema inspection.

To obtain the complete original dataset:
1. Download the **Brazilian E-Commerce Public Dataset by Olist** from Kaggle:  
   https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce
2. Extract the CSV files into:  
   `GROUPE_6/Projet BI GROUPE 6/project BI/datasets/`
3. **Attribution & License**: The Olist dataset is provided under the **Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International (CC BY-NC-SA 4.0)** license. Please respect its non-commercial and attribution terms when reusing the data.

---

## ⚙️ Configuration & Execution

1. **PostgreSQL Setup**:
   - Create a local PostgreSQL database named `DW_VENTES` (port `5432`) and create the star schema tables (`d_client`, `d_produit`, `d_temps`, `f_saisonnalite`).
2. **Talend ETL Configuration**:
   - Open `GROUPE_6/Projet BI GROUPE 6/project BI/etl/PROJET_BI_SAISONNALITE` in Talend Open Studio.
   - Update the `Connexion_PostgreSQL` metadata connection with your local PostgreSQL username and password (local credentials were intentionally cleared before publishing).
   - Update the input CSV file paths in `CSV_*` metadata / job components to point to your local `datasets/` folder.
   - Run the dimension jobs (`Load_D_CLIENT`, `Load_D_PRODUIT`, `Load_D_TEMPS`) followed by `Load_F_SAISONNALITE`.
3. **SQL & Power BI**:
   - Run analytical queries from `project BI/sql/queries.sql`.
   - Open `project BI/powerbi/dashboard_ventes.pbix` in Power BI Desktop and refresh the PostgreSQL data source.

---

## 📸 Screenshots

Screenshots of the PostgreSQL schema, Talend ETL jobs, and Power BI dashboards are available under `GROUPE_6/Projet BI GROUPE 6/project BI/screenshots BI/`.
