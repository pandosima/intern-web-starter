import { defineStore } from "pinia";

export const useContractsStore = defineStore("contracts", {
  state: () => ({
    contracts: {
      data: [],
      fetching: false,
      lastFetched: null,
    },
  }),
  actions: {
    setContracts(contracts) {
      this.contracts = contracts;
    },
  },
});
