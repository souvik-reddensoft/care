# Healthcare Management System

A comprehensive Django-based healthcare management platform for modern healthcare facilities.

## Overview

This system provides a complete solution for healthcare facility management, patient care, and clinical workflows.

## Features

### Core Healthcare Management
- **Real-time Analytics** - Beds, ICUs, Ventilators, Oxygen and other resource monitoring
- **Facility Management** - Comprehensive facility and inventory monitoring
- **Telemedicine & Triage** - Integrated remote care capabilities
- **Patient Management** - Complete patient lifecycle and consultation history
- **Clinical Monitoring** - Real-time vitals and patient status tracking
- **Data Visualization** - Clinical insights and reporting dashboards

### Advanced Capabilities
- **EMR/EHR System** - FHIR-compliant electronic medical records
- **Scheduling System** - Appointment and resource scheduling
- **Billing Integration** - Healthcare billing and insurance processing
- **Supply Chain Management** - Medical inventory and procurement
- **Security & Compliance** - Role-based access and audit trails

## Getting Started

## Setup and Installation

#### Compose

docker compose is the easiest way to get started with care.

#### Environment Setup

1. **Copy the environment template:**
   ```bash
   cp docker/.local.env.example docker/.local.env
   ```

2. **Configure your credentials:**
   Edit `docker/.local.env` and replace placeholder values with your actual credentials:
   - Database passwords
   - HCX integration credentials (if using Health Claim Exchange)
   - MinIO access keys (if different from defaults)

3. **Start the services:**
   ```bash
   make up
   ```

**⚠️ Security Note:** Never commit `docker/.local.env` to git as it contains sensitive credentials.

to load fixtures for testing run:

```bash
make load-fixtures
```

Stops and removes the containers without affecting the volumes:

```bash
make down
```

Stops and removes the containers and their volumes:

```bash
make teardown
```

## Development

This is a private healthcare management system. For development setup and customization, refer to the Django and Docker Compose documentation.
