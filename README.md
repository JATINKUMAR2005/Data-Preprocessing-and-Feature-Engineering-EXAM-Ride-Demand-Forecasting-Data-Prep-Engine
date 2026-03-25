# 🚗 Ride Demand Forecasting – Data Prep Engine

> **Practical Exam | Red & White Skill Education**  
> Exam Type: Practical · Duration: 6 Hours  
> Student: **Jatin Kumar** · Program: BTech Data Science – AI & ML

---

## 🎯 Objective

Build a complete **data preprocessing and feature engineering pipeline** that transforms raw ride-hailing data into a clean, encoded, and model-ready dataset for:
- Ride demand forecasting
- Surge pricing prediction
- Cancellation modelling

---

## 📂 Repository Structure

```
ride-demand-data-prep/
│
├── main.ipynb                        # ✅ Fully executed notebook (all 8 sections)
├── final_prepared_rides_dataset.csv  # ✅ Model-ready output dataset
├── Summary_Report.docx               # ✅ Theory + Observations (max 1 page)
├── README.md                         # ✅ This file
│
├── riders.csv                        # Input: Rider demographics
├── trips.json                        # Input: Trip booking logs
└── city_zones.sql                    # Input: City zone attributes
```

---

## 📊 Datasets

| Dataset | Format | Rows | Description |
|---|---|---|---|
| `riders.csv` | CSV | 308 | Rider demographics – age, gender, city, membership, signup date, rating, trips, cancellations |
| `trips.json` | JSON | 2,010 | Trip logs – distance, duration, fare, payment mode, zone, datetime, surge flag, status |
| `city_zones.sql` | SQL | 13 (raw) | Zone attributes – population density, traffic index, avg speed, zone type, traffic level |

---

## 🔧 Pipeline – 8 Steps

### ✅ Step 1 – Data Understanding & Loading
- Load CSV with `pandas`, JSON with `json` + DataFrame, SQL via `sqlite3` in-memory
- Display first 5 rows, `.info()` summary, missing value counts
- Check: duplicates (rider_id, trip_id, full-row), invalid entries (age < 10, negative fare, zero-distance billed)

### ✅ Step 2 – Data Cleaning
| Issue | Count | Action |
|---|---|---|
| Duplicate riders | 8 | Drop by `rider_id` |
| Duplicate trips | 10 | Drop by `trip_id` |
| Duplicate zones | 3 rows | Drop full duplicates |
| Age < 10 | 5 riders | Remove |
| Negative fare | 8 trips | Remove |
| Zero-distance billed | 6 trips | Remove |
| Numeric NULLs (riders) | age=17, rating=18 | `SimpleImputer(mean)` |
| Categorical NULLs (riders) | gender/city/membership/zone | `SimpleImputer(most_frequent)` |
| Trip multivariate NULLs | distance/duration/fare | `KNNImputer(k=5)` |
| Zone NULLs | traffic_index/speed/level | `SimpleImputer(mean/most_frequent)` |
| Mixed date formats | 15 rows in signup_date | `pd.to_datetime(format='mixed', dayfirst=True)` |

### ✅ Step 3 – Outlier Handling
| Column | Method | Action |
|---|---|---|
| `fare_amount` | Z-Score (>\|3\|) | Remove |
| `distance_km` | Z-Score (>\|3\|) | Remove |
| `duration_min` | IQR (1.5×IQR fence) | Remove |
| `fare_amount` | Winsorization (1st–99th pct) | Clip extremes |

### ✅ Step 4 – Data Transformation
- **Datetime**: Extract `hour`, `day_of_week`, `month` from `ride_datetime`
- **Label Encode**: `gender` → integer codes
- **One-Hot Encode**: `payment_mode`, `zone` → binary columns
- **Ordinal Encode**: `traffic_level` → Low=0, Medium=1, High=2
- **Binning**: `total_trips` → `freq_bin` (Low / Med / High)
- **Log transform**: `fare_amount`, `distance_km` → `log_fare`, `log_distance`
- **Sqrt transform**: `duration_min` → `sqrt_duration`

### ✅ Step 5 – Feature Scaling
- **StandardScaler**: fare, distance, duration → mean≈0, std≈1
- **MinMaxScaler**: fare, distance, duration → [0, 1] range
- Before/after stats table (mean / std / min / max)

### ✅ Step 6 – Feature Construction
| Feature | Logic |
|---|---|
| `avg_ride_distance` | total distance / total trips (per rider) |
| `avg_ride_fare` | total fare / total trips (per rider) |
| `ride_cancellation_rate` | cancelled trips / total trips (per rider) |
| `is_peak_hour` | 1 if hour in [7–9] or [18–21], else 0 |
| `days_since_signup` | reference date (2025-01-01) − signup_date |
| `surge_flag_eng` | 1 if fare/km > 75th percentile threshold |

### ✅ Step 7 – Final Dataset
- Merge rider aggregates + zone attributes into riders_enriched
- Summary table: rows / missing / outliers / new features before vs after
- Export → `final_prepared_rides_dataset.csv`

### ⭐ Step 8 – Bonus Visualisations
- **Ride demand by hour** – bar chart with peak hours (7–9 AM, 6–9 PM) highlighted in red
- **Surge vs No-Surge patterns** – fare distribution, distance distribution, and day-of-week breakdown

---

## 📈 Results Summary

| Metric | riders.csv | trips.json | city_zones.sql |
|---|---|---|---|
| Rows before | 308 | 2,010 | 13 |
| Rows after | ~300 | ~1,870 | 10 |
| Missing before | 125 cells | 576 cells | 8 cells |
| Missing after | 0 | 0 | 0 |
| New features | 5 | 6 | 1 |

---

## 📋 Final Output Columns (`final_prepared_rides_dataset.csv`)

| Column | Source | Type | Description |
|---|---|---|---|
| `rider_id` | riders | ID | Unique rider identifier |
| `name` | riders | str | Rider name |
| `age` | riders | float | Age (imputed) |
| `gender` | riders | str | Gender (imputed) |
| `city` | riders | str | City (imputed) |
| `membership_type` | riders | str | Basic / Gold / Premium |
| `signup_date` | riders | datetime | Account creation date |
| `rating` | riders | float | Rider rating (imputed) |
| `total_trips` | riders | int | Lifetime trip count |
| `cancelled_rides` | riders | int | Lifetime cancellations |
| `preferred_zone` | riders | str | Preferred pickup zone |
| `gender_encoded` | engineered | int | Label-encoded gender |
| `freq_bin` | engineered | cat | Low / Med / High trip frequency |
| `days_since_signup` | engineered | int | Rider tenure in days |
| `avg_ride_distance` | engineered | float | Average km per trip |
| `avg_ride_fare` | engineered | float | Average fare per trip |
| `ride_cancellation_rate` | engineered | float | Cancellation rate [0–1] |
| `population_density` | zones | int | Zone population density |
| `traffic_index` | zones | float | Zone traffic index |
| `avg_speed_kmph` | zones | float | Zone average speed |
| `zone_type` | zones | str | Residential / Business / Mixed / Industrial |
| `traffic_level_enc` | engineered | float | 0=Low, 1=Medium, 2=High |

---

## 🛠️ Tech Stack

```
Python 3.x      pandas · numpy · matplotlib · seaborn
                scikit-learn (SimpleImputer, KNNImputer, scalers, encoders)
                scipy.stats · sqlite3 · json
```

---

## 🚀 How to Run

```bash
# Clone the repository
git clone https://github.com/JATINKUMAR2005/ride-demand-data-prep.git
cd ride-demand-data-prep

# Install dependencies
pip install pandas numpy matplotlib seaborn scikit-learn scipy jupyter

# Place input files in root directory:
#   riders.csv · trips.json · city_zones.sql

# Launch notebook
jupyter notebook main.ipynb
```

---

## 👤 Author

**Jatin Kumar**  
BTech Data Science – AI & ML | Red & White Skill Education  
GitHub: [JATINKUMAR2005](https://github.com/JATINKUMAR2005) · Portfolio: [jk-portfolio.lovable.app](https://jk-portfolio.lovable.app)

---

*Red & White Skill Education · Practical Exam · Data Preprocessing and Feature Engineering*
