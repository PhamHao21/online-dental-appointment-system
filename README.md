# 🦷 Online Dental Appointment System

A modern web application built with **SvelteKit** to streamline dental clinic operations, allowing patients to find dentists, explore services, and book appointments online.

## ✨ Key Features

- **Authentication:** Secure user login and registration with OTP verification.
- **Service Management:** Detailed catalog of dental services with descriptions and pricing.
- **Online Booking:** Flexible scheduling by selecting preferred dentists, services, and time slots.
- **Smart Diagnosis:** Automated service recommendations based on individual dental conditions.
- **Admin Dashboard:** Comprehensive management tools for administrators to track appointments and staff.

## 🛠 Tech Stack

- **Framework:** SvelteKit (Svelte 5), TailwindCSS.
- **Database:** PostgreSQL.
- **ORM:** Drizzle ORM (Type-safe database management).

## 🚀 Getting Started

### 1. Prerequisites

Ensure you have **Node.js** installed and a **PostgreSQL** database instance running.

### 2. Installation & Setup

- **Step 1:** Clone the repository and install dependencies:

  ```bash
  npm install
  ```

- **Step 2:** Environment Configuration:
  Create a .env file in the root directory and add your database connection string:
  DATABASE_URL="postgres://user:password@host:port/db-name"

- **Step 3:** Synchronize Database Schema:

```bash
npx drizzle-kit push
```

- **Step 4:** Run the development server:

```bash
 npm run dev
```

- **Step 5:** Enjoy your web^^
