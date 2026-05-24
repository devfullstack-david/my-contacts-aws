<div align="center">
  
# 🚀 MyContacts Infrastructure (AWS) ☁️
*A Study Project for HCL & Cloud Management via Terraform*

![Terraform](https://img.shields.io/badge/terraform-%235835CC.svg?style=for-the-badge&logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-%23FF9900.svg?style=for-the-badge&logo=amazon-aws&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/postgresql-4169e1?style=for-the-badge&logo=postgresql&logoColor=white)
![CloudFront](https://img.shields.io/badge/Frontend-CloudFront-20232A?style=for-the-badge&logo=amazonaws&logoColor=FF9900)

</div>

---

## 📖 About The Project

This repository serves as a **study and practice environment** for learning **HCL (HashiCorp Configuration Language)** and managing cloud infrastructure using **Terraform**. 

To make this a realistic scenario, I used an AI-generated sample application called **MyContacts**, a simple yet functional contact management system.

---

## 🏗️ Deployment & Architecture

The deployment strategy for this project involves a mix of automated infrastructure provisioning via Terraform and some manual steps to complete the application setup:

- **🌐 Frontend:** The user interface is hosted and distributed via **Amazon CloudFront**. The frontend assets were manually uploaded to the origin using the `aws cli`.
- **⚙️ Backend API:** The backend API source code was pulled directly from GitHub. The deployment was automated using Terraform's `user_data` script during the server provisioning.
- **🗄️ Database:** The database is hosted on an Ubuntu instance running PostgreSQL. The table creation was performed manually via an SSH connection.

---

## 💾 Database Schema Setup

To set up the database, an SSH connection was established to the Ubuntu database instance, and the following PostgreSQL script was executed:

```sql
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Contacts table
CREATE TABLE contacts (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    landline_phone VARCHAR(50),
    mobile_phone VARCHAR(50),
    city VARCHAR(100),
    state VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Indexes for better performance
CREATE INDEX idx_contacts_user_id ON contacts(user_id);
CREATE INDEX idx_users_email ON users(email);
```

---

## ⚠️ Security Disclaimer

> [!WARNING]  
> **This is strictly a study project.**  
> Strict security standards and best practices were not fully implemented. For instance, some database and API information was left exposed. 
> 
> In a real-world, production-ready environment, I am aware that sensitive values (like credentials and API keys) should be securely managed and injected using Terraform environment variables (`TF_VAR_`), AWS Secrets Manager, or other secure vault solutions instead of hardcoding them.

---
<div align="center">
  <i>Built with 💡 as a learning journey into Infrastructure as Code.</i>
</div>
