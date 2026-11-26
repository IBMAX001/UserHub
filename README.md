# UserHub

**UserHub is a user management web application developed as a practical learning project to understand how modern enterprise applications are designed, developed, integrated, containerized and deployed.**

The primary goal is to gain hands-on experience with application architecture, backend development, database management, authentication, containerization, cloud infrastructure and DevOps practices.

Rather than focusing solely on building a functional application, UserHub serves as an evolving learning environment for exploring how different application components work together, from local development to production deployment.

## Project Objectives

- Understand how frontend, backend and database components communicate in a three-tier application.
- Explore application development and integration.
- Understand user authentication, authorization and data management.
- Gain practical experience with Microsoft Azure cloud services.
- Learn containerization and orchestration using Docker and Docker Compose.
- Understand reverse proxy configuration and web server management with Nginx.
- Practise infrastructure provisioning with Terraform.
- Explore application deployment and production environment management.

## Current Technology Stack

| Component | Technology |
|---|---|
| Frontend | React + Vite |
| Backend | Node.js + Express |
| Database | PostgreSQL |
| Authentication | JWT |
| Password Security | bcrypt |
| Containerization | Docker |
| Container Orchestration | Docker Compose |
| Web Server / Reverse Proxy | Nginx |
| Infrastructure as Code | Terraform (planned) |
| Cloud Platform | Microsoft Azure (planned) |

## Current Application Architecture

UserHub currently follows a three-tier architecture running locally through Docker Compose.

The application uses Nginx as the public entry point, serving the React production build and forwarding API requests to the Express backend. The backend communicates with PostgreSQL through the internal Docker network.

![UserHub Current Architecture](docs/images/userhub-architecture.png)

### Architecture Overview

**Frontend Layer**
- React application built with Vite.
- Optimized production build generated through a multi-stage Docker build.
- Nginx serves the static frontend files.
- Nginx forwards API requests to the backend through reverse proxy configuration.

**Backend Layer**
- Node.js and Express REST API.
- Handles user registration and authentication.
- Implements JWT-based authentication and protected routes.
- Connects to PostgreSQL for user data management.

**Database Layer**
- PostgreSQL stores user records.
- Docker named volumes provide persistent database storage.
- Database access remains internal to the Docker network.

**Container Infrastructure**
- Docker packages the frontend, backend and database into separate services.
- Docker Compose manages the multi-container application.
- Services communicate using Docker's internal networking.
- Only Nginx is exposed to the host machine on port 80.

## Current Implementation Progress

The following components have been implemented and tested:

### Application Development

- [x] Frontend application setup with React and Vite.
- [x] Responsive user interface.
- [x] User registration.
- [x] Backend API development with Node.js and Express.
- [x] PostgreSQL database integration.
- [x] Password hashing with bcrypt.
- [x] User login and JWT authentication.
- [x] Protected API routes.
- [x] User dashboard and profile page.
- [x] Frontend and backend integration.

### Docker and Production-Style Configuration

- [x] Frontend Dockerfile.
- [x] Backend Dockerfile.
- [x] Docker Compose configuration.
- [x] PostgreSQL containerization.
- [x] Docker networking between application services.
- [x] Persistent database storage using Docker volumes.
- [x] Verification of database persistence after container restart.
- [x] Multi-stage Docker build for the React frontend.
- [x] Production frontend served through Nginx.
- [x] Nginx reverse proxy configuration for backend API requests.
- [x] Internal backend communication without public port exposure.
- [x] Successful local testing of registration and authentication through the production-style configuration.

## Project Roadmap

The project will continue to evolve as new technologies and concepts are introduced.

Planned areas of development include:

### Application and Infrastructure Improvements

- [ ] Improve application security and secrets management.
- [ ] Configure HTTPS and SSL/TLS.
- [ ] Implement database backup and recovery procedures.
- [ ] Improve container health checks and restart policies.

### Cloud Infrastructure and Deployment

- [ ] Provision Azure infrastructure using Terraform.
- [ ] Create and configure an Azure Ubuntu Virtual Machine.
- [ ] Deploy UserHub to Azure.
- [ ] Configure Azure networking and Network Security Groups.
- [ ] Configure production environment management.
- [ ] Explore Azure Container Registry (ACR).
- [ ] Implement CI/CD automation using GitHub Actions.

## Project Status

**Currently under active development.**

UserHub has progressed from a locally developed three-tier application to a containerized application using Docker Compose, with Nginx serving as the frontend web server and reverse proxy.

The current implementation has been tested locally. Azure infrastructure provisioning and cloud deployment are the next major milestones.

This repository documents the development process, technical decisions, challenges, troubleshooting activities and lessons learned while building UserHub.

More documentation will be added as the project progresses.

---

**Built as a practical cloud engineering and DevOps learning project.**