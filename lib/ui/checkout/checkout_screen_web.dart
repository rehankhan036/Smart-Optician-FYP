import 'package:flutter/material.dart';

class CheckOutScreen extends StatelessWidget {
  final List<String> productList;
  final List<String> productListPrice;
  final List<String> productOwnerList;
  final List<String> productIdList;

  const CheckOutScreen({
    Key? key,
    required this.productList,
    required this.productListPrice,
    required this.productOwnerList,
    required this.productIdList,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: const Center(
        child: Text('Stripe checkout is not available on web.'),
      ),
    );
  }
}
