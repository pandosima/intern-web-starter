import BaseService from "../base";

class HRStatisticService extends BaseService {
  get entity() {
    return "statistics";
  }

  get baseUrl() {
    return "/api/v1";
  }

  // Fake data generators
  generateFakeStats() {
    return {
      total_employees: Math.floor(Math.random() * 100) + 50,
      active_employees: Math.floor(Math.random() * 80) + 40,
      departments: Math.floor(Math.random() * 10) + 5,
      average_age: Math.floor(Math.random() * 10) + 30,
      growth_rate: (Math.random() * 20 - 10).toFixed(1), // -10% to +10%
      satisfaction_score: (Math.random() * 2 + 3).toFixed(1) // 3.0 to 5.0
    }
  }
  
  generateFakeGrowthData() {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec']
    return months.map(month => ({
      month,
      employees: Math.floor(Math.random() * 20) + 40,
      hired: Math.floor(Math.random() * 10) + 2,
      resigned: Math.floor(Math.random() * 5) + 1
    }))
  }

  async getDashboardStats() {
    try {
      console.log('Fetching dashboard stats from API...')
      const response = await this.request().get(`${this.baseUrl}/${this.entity}/dashboard-stats`);
      console.log('Dashboard stats response:', response.data)
      return response.data;
    } catch (error) {
      console.warn('API call failed, using fake data:', error);
      // Return fake data if API fails
      const fakeData = this.generateFakeStats()
      console.log('Using fake dashboard stats:', fakeData)
      return fakeData
    }
  }

  async getEmployeeGrowth(startDate = null, endDate = null) {
    try {
      console.log('Fetching employee growth from API...')
      const params = {};
      if (startDate) params.start_date = startDate;
      if (endDate) params.end_date = endDate;

      const response = await this.request().get(`${this.baseUrl}/${this.entity}/employee-growth`, { params });
      console.log('Employee growth response:', response.data)
      return response.data;
    } catch (error) {
      console.warn('API call failed, using fake growth data:', error);
      // Return fake data if API fails
      const fakeData = this.generateFakeGrowthData()
      console.log('Using fake growth data:', fakeData)
      return fakeData
    }
  }
}

export default new HRStatisticService();
