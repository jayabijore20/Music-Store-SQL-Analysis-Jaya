# Music Store SQL Analysis (PostgreSQL)

## 📌 Project Overview
This project performs **data analysis on a Music Store database** using **PostgreSQL**.  
The goal is to extract valuable business insights such as identifying top customers, most popular genres, and high-revenue locations by running analytical SQL queries.

The dataset contains details about **albums, artists, customers, invoices, employees, tracks, genres, media types, and playlists**.

---

## 🎯 Objectives
To answer key business questions, such as:
1. Who is the **senior-most employee** based on job title?
2. Which **countries** have the most invoices?
3. What are the **top 3 invoice totals**?
4. Which **city** has the highest sum of invoice totals (best customers)?
5. Who is the **best customer** based on total spending?
6. Return **email, first name, last name, and genre** of all Rock music listeners (alphabetical by email).
7. Find the **top 10 rock bands** by track count.
8. List **tracks longer than the average song length**, ordered from longest to shortest.
9. Show how much **each customer spent on each artist**.
10. Determine the **most popular genre for each country** (based on purchases).
11. Identify the **top-spending customer for each country**.

---

## 🗂 Dataset Structure

The database contains the following tables:
- **Album**
- **Album2**
- **Artist**
- **Customer**
- **Invoice**
- **InvoiceLine**
- **Employee**
- **Track**
- **Genre**
- **MediaType**
- **PlaylistTrack**
- **Playlist**

---

## 🗺 Database Schema
> The schema includes relationships between:
- `Album` → `Artist`
- `Track` → `Album`, `Genre`, `MediaType`
- `InvoiceLine` → `Track`, `Invoice`
- `Invoice` → `Customer`
- `Customer` → `Employee` (Support Rep)

(* database schema diagram in the music-store data zip file *)

---

## 🛠 Tools & Technologies Used
- **PostgreSQL** – SQL database & query execution
- **pgAdmin / DBeaver** – Query editor & database management
- **GitHub** – Project version control & sharing

---

## 📜 Key Queries & Insights

Inside SQL project file

---  

## 🚀 How to Run This Project

Open pgAdmin or your preferred SQL client.

Import the Music Store database.

Open queries.sql and run the queries one by one.

Check the outputs and compare with expected results in outputs/ folder.

---
## 👩‍💻 Author
Jaya Bijore
Aspiring Data Analyst | SQL Developer | Power BI | Python

---
## 📜 License
This project is open-source and free to use for learning purposes.




