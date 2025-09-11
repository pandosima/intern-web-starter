// /services/hrm/contract.js
import BaseService from "../base";

class ContractService extends BaseService {
  get entity() {
    return "contracts";
  }
  async gets(params = {}) {
    const hasParams = params && Object.keys(params).length > 0;
    const query = hasParams ? `?${new URLSearchParams(params).toString()}` : "";

    const res = await this.request().get(`${this.entity}${query}`);


    if (Array.isArray(res)) {
      return { results: res, count: res.length };
    }
    if (res && Array.isArray(res.results)) {
      return { results: res.results, count: res.count ?? res.results.length };
    }
    if (res && Array.isArray(res.data)) {
      return { results: res.data, count: res.total ?? res.data.length };
    }

    return { results: [], count: 0 };
  }

  async create(obj) {
    const employeeId = obj?.employee_id || obj?.employee?.id;
    if (!employeeId) throw new Error("employeeId is required");

    const { employee_id, employee, ...rest } = obj;
    return this.request().post(`employees/${employeeId}/contracts`, rest);
  }

  async update(obj) { return super.update(obj); }
  async get(id)     { return super.get(id); }
  async delete(id)  { return super.delete(id); }

  // (Tuỳ chọn) Lấy theo employee nếu cần:
  async listByEmployee(employeeId, params = {}) {
    const hasParams = params && Object.keys(params).length > 0;
    const query = hasParams ? `?${new URLSearchParams(params).toString()}` : "";
    return this.request().get(`employees/${employeeId}/contracts${query}`);
  }
}

export default new ContractService();
