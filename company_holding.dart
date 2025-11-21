class CompanyHolding {
  Map<String, String> companies;
  double totalRevenue;

  CompanyHolding({required this.companies, required this.totalRevenue});

  void addCompany(String name, String sector) {
    companies[name] = sector;
  }

  void calculateTotalRevenue(Map<String, double> revenues) {
    double sum = 0;
    revenues.forEach((name, revenue) {
      sum += revenue;
    });
    totalRevenue = sum;
  }

  void displayCompanies() {
    print("Empresas del holding:");
    companies.forEach((name, sector) {
      print("$name → $sector");
    });
  }
}
