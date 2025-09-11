import BaseService from "../base";

class UnitService extends BaseService {
  get entity() {
    return "units"; 
  }
  
  async fetch() {
    return this.gets();
  }
}

export default new UnitService();
