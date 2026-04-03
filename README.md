# README

Support Ticket Management System

Technical Architecture & Features
 
 This application is built with a focus on scalability, maintainability, and a seamless user experience. Below is a detailed breakdown of the technologies and logic governing the system. 

 1. Database & Data Modeling
  The system utilizes PostgreSQL as its primary relational database, chosen for its reliability and advanced indexing capabilities.
    - Relational Structure: The core consists of Users, Tickets, Comments, and Attachments.
    - State Management: Ticket statuses and priorities are handled using ActiveRecord Enums, ensuring data integrity and providing readable scopes (e.g., Ticket.urgent.open).
    - Audit Trail: Every change to a ticket is logged in an Activities table, providing a full history of status transitions and ownership changes.
 2. Core Dependencies (Ruby Gems)
  The project leverages the Ruby ecosystem's most trusted libraries to handle complex logic:
    - Authentication & Security: Devise: Manages user sessions, registration, and secure password recovery.
        Pundit: Implements Role-Based Access Control (RBAC). It ensures that Customers can only view their own tickets, while Agents and Admins have broader access.
    - Bussiness Logic
        - AASM (State Machines): Controls the ticket lifecycle. It defines valid transitions (e.g., a ticket cannot go from "Resolved" to "In Progress" without being "Reopened").
        - Discard: Implements "soft deletes," allowing records to be recovered if accidentally removed
    - Efficiency & Search
        - Ransack: Powers the advanced filtering system on the agent dashboard.
        - Pagy: A high-performance pagination gem used to handle thousands of tickets without slowing down the UI.
        - Sidekiq: Processes background jobs like sending notification emails and generating weekly reports.
 3. Frontend & User Experience
  The Hotwire stack is utilized (standard in modern Rails) to create a "Single Page App" feel without the complexity of heavy JavaScript frameworks.
    - Turbo Streams: Used to push real-time updates to the dashboard. When a new ticket is created, it appears on the Agent's screen instantly without a page refresh.
    - Stimulus JS: Handles small, client-side interactions like auto-expanding textareas or dynamic dropdowns.
    - Tailwind CSS: A utility-first CSS framework used for a clean, professional, and fully responsive User Interface.
 4. Key Functional Modules
    - Module --- Technical Implementation
    - SLA Engine --- Background logic that calculates "Time To Resolution" based on bussiness hours and priority.
    - Action Mailer --- Integrated email system that notifies users of status changes and allows replying to tickets via email
    - Active Storage --- Handles secure file uploads for logs, screenshots, and PDFs, integrated with AWS S3 for production
    - Dashboard Analytics --- Aggregated queries that provide a bird's-eye view of ticket volume, average resolution time, and agent performance.


Future Technical Roadmap
    - API Layer: Implementing a RESTful API with Jbuilder for mobile app integration.
    - Full-Text Search: Moving from basic SQL filters to Elasticsearch for faster searching across thousands of ticket descriptions.
    - AI Auto-Tagging: Integration with a machine learning model to automatically categorize tickets based on their description.
