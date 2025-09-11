# Contract Management System

## Overview
This is a comprehensive contract management system built with Django REST Framework backend and Nuxt.js frontend. It allows HR departments to manage employee contracts efficiently.

## Features

### Backend Features
- **Contract Model**: Complete contract data model with all necessary fields
- **REST API**: Full CRUD operations for contracts
- **Advanced Filtering**: Search, filter by status, type, employee, department
- **Contract Actions**: Approve, terminate contracts
- **Statistics**: Get contract statistics and analytics
- **Expiring Contracts**: Find contracts expiring within specified days
- **Active Contracts**: Get all currently active contracts

### Frontend Features
- **Modern UI**: Beautiful, responsive interface built with Tailwind CSS
- **Statistics Dashboard**: Overview cards showing contract statistics
- **Advanced Search & Filtering**: Search by contract number, employee name, position
- **Contract Management**: Create, view, edit, approve, terminate contracts
- **Modal Forms**: Clean modal interfaces for contract operations
- **Real-time Updates**: Automatic data refresh after operations
- **Responsive Design**: Works on desktop, tablet, and mobile devices

## API Endpoints

### Contract Management
- `GET /api/v1/hr/contracts/` - List all contracts
- `POST /api/v1/hr/contracts/` - Create new contract
- `GET /api/v1/hr/contracts/{id}/` - Get contract details
- `PUT /api/v1/hr/contracts/{id}/` - Update contract
- `DELETE /api/v1/hr/contracts/{id}/` - Delete contract

### Contract Actions
- `POST /api/v1/hr/contracts/{id}/approve/` - Approve contract
- `POST /api/v1/hr/contracts/{id}/terminate/` - Terminate contract

### Contract Queries
- `GET /api/v1/hr/contracts/active/` - Get active contracts
- `GET /api/v1/hr/contracts/expiring/` - Get expiring contracts
- `GET /api/v1/hr/contracts/statistics/` - Get contract statistics

## Contract Fields

### Basic Information
- `contract_number`: Auto-generated unique contract number
- `employee`: Reference to employee
- `contract_type`: Type of contract (full_time, part_time, etc.)
- `position`: Job title/position
- `department`: Department name

### Dates
- `start_date`: Contract start date
- `end_date`: Contract end date (optional for indefinite contracts)

### Financial
- `basic_salary`: Basic salary amount
- `currency`: Currency code (VND, USD, EUR)

### Status & Details
- `status`: Contract status (draft, pending, active, expired, terminated, cancelled)
- `probation_period`: Probation period in days
- `working_hours`: Working hours per week
- `benefits`: Additional benefits description
- `notes`: Additional notes

### Approval
- `approved_by`: Employee who approved the contract
- `approved_at`: Approval timestamp

## Usage

### Creating a Contract
1. Click "New Contract" button
2. Fill in required fields (employee, contract type, position, start date, salary)
3. Add optional information (department, end date, benefits, notes)
4. Set initial status (draft, pending, active)
5. Click "Create Contract"

### Managing Contracts
1. **View**: Click "View" to see full contract details
2. **Edit**: Click "Edit" to modify contract information
3. **Approve**: Click "Approve" for pending contracts
4. **Terminate**: Click "Terminate" for active/pending contracts

### Filtering & Search
1. Use search box to find contracts by number, employee name, or position
2. Filter by status (draft, pending, active, etc.)
3. Filter by contract type (full time, part time, etc.)
4. Use "Active" and "Expiring" buttons for quick filters

## Database Schema

The contract system uses the following main tables:
- `hr_contracts`: Main contract table
- `employees`: Employee information
- `hr_offices`: Office/department information

## Security

- All API endpoints require proper authentication
- CORS is configured for frontend access
- Input validation on both frontend and backend
- SQL injection protection through Django ORM

## Future Enhancements

- Contract templates
- Automated contract renewal notifications
- Document attachment support
- Contract approval workflow
- Email notifications
- Contract analytics and reporting
- Bulk operations
- Contract versioning


