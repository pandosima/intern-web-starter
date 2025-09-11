import BaseService from "../base";

class HREmployeeService extends BaseService {
  get entity() {
    return "hr/api/v1/employees";  // Remove the leading hr/ prefix
  }

  // Get employees with search and filters
  async getEmployees(params = {}) {
    return this.request().get(this.entity, { params });
  }

  // Get employee by ID
  async getEmployee(id) {
    return this.request().get(`${this.entity}/${id}`);
  }

  // Create new employee
  async createEmployee(data) {
    return this.request().post(this.entity, data);
  }

  // Update employee
  async updateEmployee(id, data) {
    return this.request().put(`${this.entity}/${id}`, data);
  }

  // Delete employee
  async deleteEmployee(id) {
    return this.request().delete(`${this.entity}/${id}`);
  }

  // Get employee statistics
  async getStats() {
    return this.request().get(`${this.entity}/stats`);
  }

  // Get departments list
  async getDepartments() {
    return this.request().get(`${this.entity}/departments`);
  }

  // Required methods for PaginationTable
  async gets(params = {}) {
    const response = await this.getEmployees(params);
    return response.data;
  }

  async get(id) {
    const response = await this.getEmployee(id);
    return response.data;
  }

  async post(data) {
    const response = await this.createEmployee(data);
    return response.data;
  }

  async put(id, data) {
    const response = await this.updateEmployee(id, data);
    return response.data;
  }

  async delete(id) {
    const response = await this.deleteEmployee(id);
    return response.data;
  }
}

export default new HREmployeeService();
