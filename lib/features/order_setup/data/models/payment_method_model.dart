class PaymentMethodModel {
  final String label;
  final String icon;
  late bool isSelected;

  PaymentMethodModel({required this.label, required this.icon, required this.isSelected});
}


List<PaymentMethodModel> paymentMethods = [
  PaymentMethodModel(label: "visa", icon: "assets/images/visa.svg", isSelected: false),
  PaymentMethodModel(label: "apple pay", icon: "assets/images/apple_pay.svg", isSelected: false),
  PaymentMethodModel(label: "mada", icon: "assets/images/mada.svg", isSelected: false),
];