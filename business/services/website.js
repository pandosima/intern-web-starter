import BaseService from "./base";

class WebsiteService extends BaseService {
  get entity() {
    return "websites";
  }

  // Get all sites
  getSites() {
    return this.request().get(`${this.entity}/sites`);
  }

  // Get all articles
  getArticles() {
    return this.request().get(`${this.entity}/articles`);
  }

  // Get single site
  getSite(id) {
    return this.request().get(`${this.entity}/sites/${id}`);
  }

  // Create new site
  createSite(data) {
    return this.request().post(`${this.entity}/sites`, data, {
      headers: {
        'Content-Type': 'multipart/form-data'
      }
    });
  }

  // Update site
  updateSite(id, data) {
    return this.request().put(`${this.entity}/sites/${id}`, data, {
      headers: {
        'Content-Type': 'multipart/form-data'
      }
    });
  }

  // Delete site
  deleteSite(id) {
    return this.request().delete(`${this.entity}/sites/${id}`);
  }

  // Get site articles
  getSiteArticles(siteId) {
    return this.request().get(`${this.entity}/sites/${siteId}/articles`);
  }

  // Get statistics
  getStatistics() {
    return Promise.all([
      this.getSites(),
      this.getArticles()
    ]).then(([sites, articles]) => {
      return {
        total_sites: sites?.length || 0,
        total_articles: articles?.length || 0,
        sites_data: sites || [],
        articles_data: articles || []
      };
    });
  }
}

export default new WebsiteService();
