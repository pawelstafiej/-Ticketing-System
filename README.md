# 🎫 Support Ticketing System

![Ruby](https://img.shields.io/badge/Ruby-3.x-CC342D?style=for-the-badge&logo=ruby&logoColor=white)
![Rails](https://img.shields.io/badge/Rails-7.x-CC0000?style=for-the-badge&logo=rubyonrails&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-14.x-316192?style=for-the-badge&logo=postgresql&logoColor=white)
![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)

> **A comprehensive web-based Helpdesk application** designed to manage support requests, track task statuses, and facilitate communication between Clients and the Support Team. The project emphasizes high performance, security, and a modern user interface.

---

## 📖 Table of Contents
1. [Main Features](#-main-features)
2. [System Architecture](#-system-architecture)
3. [Detailed Tech Stack](#-detailed-tech-stack)
4. [Installation & Setup](#-installation--setup)
5. [Roadmap](#-roadmap)
6. [License & Contact](#-license)

---

## ✨ Main Features

The system is designed to handle the entire lifecycle of a support ticket.

| Module | Feature Description |
| :--- | :--- |
| **Ticket Management** | Create, edit, and close tickets with attachment support. |
| **Status Control** | Automated and manual state transitions (e.g., *New* ➔ *In Progress* ➔ *Pending* ➔ *Resolved*). |
| **Priority System** | Task categorization by urgency (Low, Medium, High, Critical). |
| **Communication** | Threaded comment system visible to clients, plus internal notes (for agents only). |
| **Roles & Permissions** | Isolated views for roles: `Customer` (sees only their tickets), `Agent` (handles queues), and `Admin` (manages the system). |
| **SLA Module** | Calculates Target Response Time based on the defined ticket priority. |

---

## 🏗 System Architecture

The application relies on a classic Model-View-Controller (MVC) design pattern enriched with modern server-side rendering and asynchronous processing. 

Business logic is strictly isolated in the models, authorization policies control access to the views, and resource-intensive tasks (like sending emails or generating reports) are offloaded to background queues to maintain a snappy user experience.

---

## 🛠 Detailed Tech Stack

The project utilizes the Ruby ecosystem and modern frontend tooling to minimize client-side logic while maintaining full interactivity (SPA-like approach).

### 🗄️ Database & Modeling
| Technology / Gem | Role & Justification |
| :--- | :--- |
| **SQLite** | Primary relational database. Chosen for its zero-configuration setup, portability, and simplicity. It stores the entire database as a single cross-platform file, making it incredibly easy for new developers to spin up the project without needing to configure or host a separate database server. |
| **AASM** | State Machine that controls the ticket lifecycle. It guarantees logically correct transitions between statuses (e.g., from *Open* to *Closed*). |
| **Discard** | Provides a "Soft Delete" mechanism. Deleted tickets or users disappear from the UI but remain in the database for audit recovery purposes. |

### 🔒 Security & Business Logic
| Technology / Gem | Role & Justification |
| :--- | :--- |
| **Devise** | The industry standard for authentication in Ruby. Secures the login process, registration, and safe password resets. |
| **Pundit** | Implements Role-Based Access Control (RBAC). It defines exactly what resources a specific user role can view or modify. |
| **Sidekiq + Redis** | `Sidekiq` handles background jobs, while `Redis` serves as the in-memory data store for these queues. Used for sending asynchronous email notifications without blocking the UI. |

### 🎨 Frontend & UX
| Technology / Gem | Role & Justification |
| :--- | :--- |
| **Hotwire (Turbo + Stimulus)** | Enables rapid rendering and partial page updates (e.g., adding a new comment) without full page reloads and without the overhead of complex JS frameworks. |
| **Tailwind CSS** | A utility-first CSS framework ensuring rapid UI development that is highly customizable and fully responsive (Mobile-first). |
| **Ransack & Pagy** | `Ransack` provides a powerful filtering and search engine in the Agent Dashboard, while `Pagy` ensures extremely fast pagination of large data sets. |

---

## 🚀 Installation & Setup

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/Your-Profile/support-ticketing-system.git](https://github.com/Your-Profile/support-ticketing-system.git)
   cd support-ticketing-system