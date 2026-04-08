# Simple Hotel Management Database

## Project Overview

This is a fundamental database project designed to demonstrate core RDBMS concepts and performance optimization. Developed as a practical assignment for the course at UIT, it focuses on building a functional schema for hotel operations and testing it against a simulated large-scale dataset.

* **Scope:** Educational project focusing on Backend Database Logic.
* **Dataset:** 100,000+ simulated transaction records.

---

## Database Schema Design

The system follows a simple yet effective 6-table architecture to manage primary hotel workflows:
* PHONG (Room): Manages room details, pricing, and availability status.
* KHACHHANG (Customer): Stores unique guest identification and contact info.
* DICHVU (Service): Catalogs available hotel amenities and pricing.
* DATPHONG (Booking): The central transaction table linking guests to rooms.
* SUDUNG_DICHVU (Service Usage): Tracks service consumption per booking with a composite primary key.
* HOADON (Invoice): Manages financial records and payment statuses.

My ERD-Diagram:

![](image/erd_diagram.png)

### Integrity Constraints

Even as a simple system, it strictly enforces professional data standards:

* **Referential Integrity:** Robust Foreign Key (FK) relationships between bookings, customers, and rooms
* **Data Validation:** Ensures NgayTra > NgayNhan and positive values for all financial fields (GiaPhong, GiaDV, TongTien).
* **Unique Identification:** Guarantees non-duplicate records for Identity Cards (CMND), Emails, and Phone Numbers
* **Domain Constraints:** Pre-defined values for room status ('Trong', 'Da thue') and customer types ('Thuong', 'VIP').

---

## Data Engineering & Optimization

To go beyond a basic classroom exercise, this project implements:

* **High-Speed Ingestion:** Using BULK INSERT to efficiently load 100,000 rows from CSV sources.
* **Performance Benchmarking:** Analyzing query speeds on large tables using STATISTICS TIME.
* **Optimization Result:** Optimized search queries filtered by check-in time (NgayNhan) by implementing Non-Clustered Indexes, reducing response time from 107 ms to 62 ms (a 42% efficiency gain)

| Metric | Before Index (T1) | After Index (T2) | Improvement |
| :--- | :---: | :---: | :---: |
| **Elapsed Time** | **107 ms** | **62 ms** | **~42%** |
| **Strategy** | **Table Scan** | **Non-Clustered Index** | **-** |

Before:

![](image/time-T1.png)

After

![](image/time-T2.png)