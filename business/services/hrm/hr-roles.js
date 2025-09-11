import BaseService from "../base";

class HRRoleService extends BaseService {
  get entity() {
    return "hr/api/v1/roles";
  }

  // Get roles with search and filters
  async getRoles(params = {}) {
    return this.request().get(this.entity, { params });
  }

  // Get role by ID
  async getRole(id) {
    return this.request().get(`${this.entity}/${id}`);
  }

  // Create new role
  async createRole(data) {
    return this.request().post(this.entity, data);
  }

  // Update role
  async updateRole(id, data) {
    return this.request().put(`${this.entity}/${id}`, data);
  }

  // Delete role
  async deleteRole(id) {
    return this.request().delete(`${this.entity}/${id}`);
  }

  // Get role statistics
  async getStats() {
    return this.request().get(`${this.entity}/stats`);
  }

  // Get role types
  async getRoleTypes() {
    return this.request().get(`${this.entity}/types`);
  }

  // Required methods for PaginationTable
  async gets(params = {}) {
    const response = await this.getRoles(params);
    return response.data;
  }

  async get(id) {
    const response = await this.getRole(id);
    return response.data;
  }

  async post(data) {
    const response = await this.createRole(data);
    return response.data;
  }

  async put(id, data) {
    const response = await this.updateRole(id, data);
    return response.data;
  }

  async delete(id) {
    const response = await this.deleteRole(id);
    return response.data;
  }
}

export default new HRRoleService();
