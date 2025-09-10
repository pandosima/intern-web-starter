import BaseService from "../base";

class CategoriesService extends BaseService {
  get entity() {
    return "websites/categories";
  }

  // Get all categories
  getAll(params = {}) {
    return this.request().get(this.entity, { 
      ...params,
      expand: 'name,articles',
      ordering: '-created_at'
    });
  }

  // Get category by ID
  getById(id) {
    return this.request().get(`${this.entity}/${id}`, {
      expand: 'name,articles'
    });
  }

  // Create new category
  create(data) {
    return this.request().post(this.entity, data);
  }

  // Update category
  update(id, data) {
    return this.request().put(`${this.entity}/${id}`, data);
  }

  // Delete category
  delete(id) {
    return this.request().delete(`${this.entity}/${id}`);
  }

  // Search categories
  search(query, params = {}) {
    return this.request().get(this.entity, {
      params: {
        search: query,
        ...params
      }
    });
  }
}

export default new CategoriesService();
