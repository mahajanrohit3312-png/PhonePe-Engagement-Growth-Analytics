# 📱 PhonePe Peer Engagement & Transaction Growth Study

### 📌 Executive Summary (What This Project Does)
This project helps PhonePe’s Product and Growth teams answer two critical questions: **are users actually sending money to friends (Peer-to-Peer transfers) rather than just paying routine bills**, and **how fast is overall user spending accelerating from one quarter to the next?**

---

### ❓ The Business Problems (In Plain English)
1. **Separating Real Social Engagement from Routine Noise:** 
   PhonePe offers social payment features where friends can chat and send money directly to each other. However, the main database lumps all transaction types together—mixing casual peer-to-peer (P2P) transfers with everyday utility bills, mobile recharges, and shop purchases. The product team needed a clear way to filter out routine commercial activity to measure true social payment adoption.
2. **Measuring Growth Speed Without Slowing Down Reports:** 
   Investors and executives constantly track Quarter-on-Quarter (QoQ) growth speed to see if the platform is accelerating or slowing down. Traditional database reports struggle to compare one quarter's spending against the previous quarter across massive transaction logs without causing slow loading times.

---

### 🛠️ How We Solved It (Step-by-Step)
* **Step 1: Cleaning & Standardizing the Ecosystem Data (Python):** 
  Extracted multi-year Indian UPI transaction records, stripped out hidden text formatting errors, and standardized financial figures to two decimal places so every number was accurate before entering the database.
* **Step 2: Grouping Payment Types & Calculating Growth Speed (MySQL):** 
  * Built an **Automated Category Filter** that separates Peer-to-Peer money transfers from routine commercial payments, calculating the exact percentage share P2P holds in the overall ecosystem each year.
  * Built a **Quarterly Growth Speedometer** that looks backward from each quarter to the previous one, automatically calculating the exact percentage jump or drop in platform spending.
* **Step 3: Building an Executive Boardroom Dashboard (Power BI):** 
  Designed a clean, single-page control panel. Leadership can track quarterly growth curves and peak spending milestones on the left side, while monitoring P2P market share growth on the right.

---

### 💡 Key Findings (What the Data Revealed)
* **Massive Surge in Peer-to-Peer Adoption:** While commercial merchant payments still make up the largest overall slice of transactions (`77.14%`), Peer-to-Peer money transfers grew rapidly—jumping from just **0.54%** of total volume share in 2018 to **36.30%** by 2024.
* **Clear Seasonal Growth Waves:** Tracking Quarter-on-Quarter velocity revealed predictable spending surges during specific quarters, allowing leadership to pinpoint exact periods of rapid user adoption versus seasonal slowdowns.

---

### 🚀 Business Recommendations (Actionable Next Steps)
* **Double Down on Social Referral Rewards:** Since Peer-to-Peer transfers have scaled to over a third of total volume, PhonePe should introduce in-chat split-bill prompts and referral incentives to convert casual chat users into active P2P senders.
* **Time Marketing Campaigns Around Growth Waves:** Align major cashback promotions and merchant partnerships right before historically slower quarters to smooth out seasonal dips and maintain steady year-round transaction velocity.

---

### 📊 Executive Dashboard Preview
![PhonePe Dashboard](PhonePe_Dashboard_Preview.png)
