
# 🚲 Cyclistic Bike-Share Analysis: Converting Casual Riders into Annual Members

**Author:** Rebecca Otaruo

**Project:** Google Data Analytics Capstone Project

**Tools Used:** Google Sheets | SQL (BigQuery) | Tableau Public | Google Slides

**Live Interactive Dashboards:** [View on Tableau Public](https://public.tableau.com/app/profile/rebecca.otaruo/viz/CyclisticBikeShareAnalysisGoogleCapstoneProject/cyclisticBike-ShareAnalysis)

---

## 📌 1. Business Task

Cyclistic, a Chicago-based bike-share company, wants to maximize annual memberships. The objective of this analysis is to understand how Casual riders and Annual Members use Cyclistic bikes differently and identify opportunities to convert Casual riders into Annual Members.

**Key Question:** How do Annual Members and Casual riders use Cyclistic bikes differently, and how can these insights help develop targeted marketing strategies to convert Casual riders into Annual Members?

## 🧹 2. Data Source & Preparation

- **Dataset:** 12 months of historical trip data (April 2020 – March 2021) provided by Motivate International Inc., totaling 3,478,810 valid rides.

- **Data Cleaning & Transformation:**
  - Removed duplicate records, null values, and invalid trips (negative or zero ride durations).
  - Calculated `ride_length` (in minutes) and extracted `day_of_week`, `month`, `season`, and `start_hour` for behavioral segmentation.
  - Split the August dataset into four parts because of its large size, making it easier to process.
  - Aggregated monthly, daily, hourly, and bike-type summaries for visualization in Tableau.

- **SQL Data Integration (BigQuery):**
  - Uploaded the cleaned monthly datasets into BigQuery.
  - Used SQL `UNION ALL` to combine the monthly datasets into one master table named `all_trips`, containing 3,478,810 rides for the overall analysis.

## 🛠️ 3. Tools Used

- **Google Sheets:** Data cleaning, preparation and analysis.
- **SQL (BigQuery):** Combining datasets, querying and analysis.
- **Tableau Public:** Data visualization and interactive dashboards.
- **Google Slides:** Project presentation.

## 📊 4. Key Findings

- **Rider Split:** Annual Members accounted for 58.98% (2.05 million) of total rides, while Casual riders accounted for 41.02% (1.43 million).
- **Trip Duration:** Casual riders averaged approximately 45 minutes per trip, nearly three times longer than Annual Members (approximately 16 minutes).
- **Weekly Patterns:** Casual ridership was stronger on weekends, peaking on Saturday with 658,110 rides, while Annual Members rode more consistently throughout weekdays.
- **Seasonality:** Ridership increased during the summer months and peaked in August, with 619,481 rides, before declining during the winter months.
- **Hourly & Bike Preferences:** Overall ridership peaked at 5 PM (17:00) for both rider groups. Docked bikes were the most popular bike type for both groups.

## 📈 5. Interactive Dashboards

Explore the interactive Tableau dashboards to view the visual analysis of Cyclistic bike-share usage.

[**View Interactive Dashboards on Tableau Public**](https://public.tableau.com/app/profile/rebecca.otaruo/viz/CyclisticBikeShareAnalysisGoogleCapstoneProject/cyclisticBike-ShareAnalysis)

### Dashboard 1: Cyclistic Bike Share Analysis

![Cyclistic Dashboard 1](Cyclistic_dashboard_1.png)

### Dashboard 2: Riding Patterns and Preferences

![Cyclistic Dashboard 2](Cyclistic_dashboard_2.png)

## 💡 6. Top 3 Data-Driven Recommendations

**1. Target Marketing During Peak Summer Months (July–August)**

- Ridership increases during summer months, especially in August. Launch targeted marketing efforts to attract Casual riders during this period.

**2. Promote Membership at Docking Stations and During Peak Riding Times**

- Both rider groups record their highest activity around 5 PM. Use in-app notifications and promotions at popular docking stations, especially during peak hours and weekends, to reach Casual riders and offer attractive membership deals to encourage them.

**3. Promote the Benefits of Annual Membership**

- Casual riders have a longer average trip duration (45 minutes). Use targeted in-app messages and promotional advertising to highlight the cost savings and convenience of annual membership.

## 📄 7. Project Presentation

[View Cyclistic Project Presentation (PDF)](Cyclistic_Presentation.pdf)

[View Cyclistic Analysis Documentation (PDF)](Cyclistic_Bike_Share_Analysis_Documentation.pdf)

[View SQL Queries](Cyclistic_bigquery_analysis.sql)

## 📬 8. Contact

**Name:** Rebecca Otaruo

**Email:** otaruorebecca@gmail.com

**LinkedIn:** [Connect with me on LinkedIn](https://www.linkedin.com/in/rebecca-otaruo)





