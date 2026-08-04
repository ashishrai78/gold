import 'package:get/get.dart';

enum BillingFilter {
  all,
  paid,
  unpaid,
  refunded,
}

class BillingController extends GetxController {
  /// Selected Filter
  final selectedFilter = BillingFilter.all.obs;

  /// Change Filter
  void changeFilter(BillingFilter filter) {
    selectedFilter.value = filter;
  }
}