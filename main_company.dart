import 'company_holding.dart';

void main() {
  CompanyHolding ch = CompanyHolding(
    companies: {},
    totalRevenue: 0,
  );

  ch.addCompany("TechCorp", "Tecnología");
  ch.addCompany("FoodPlus", "Alimentos");

  Map<String, double> ingresos = {
    "TechCorp": 1500000,
    "FoodPlus": 900000,
  };

  ch.calculateTotalRevenue(ingresos);

  ch.displayCompanies();

  print("\nIngresos totales: ${ch.totalRevenue}");
}
