import 'package:my_app/providers/cart_provider.dart';
import 'package:my_app/screens/payment_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Luxury Elegance Theme Colors (matching main.dart)
const kLuxuryPurple = Color(0xFF4C1D95); // Deep purple for elegance
const kCreamBackground = Color(0xFFFFFBF7); // Soft cream for luxury feel
const kGoldAccent = Color(0xFFD4AF37); // Gold for beauty and precision
const kWhite = Colors.white;

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final cartItems = cart.items.values.toList(); 

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Supplements Cart'),
        backgroundColor: kLuxuryPurple,
        foregroundColor: kWhite,
        elevation: 4,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [kLuxuryPurple, kCreamBackground],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: cartItems.isEmpty
                  ? const Center(
                      child: Text(
                        'Your cart is empty.',
                        style: TextStyle(fontSize: 18, color: Colors.black),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16.0),
                      itemCount: cartItems.length,
                      itemBuilder: (context, index) {
                        final cartItem = cartItems[index];

                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 8.0),
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16.0),
                          ),
                          color: kWhite,
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: kGoldAccent,
                              child: Text(
                                cartItem.name.isNotEmpty
                                    ? cartItem.name[0].toUpperCase()
                                    : '?',
                                style: const TextStyle(color: kWhite),
                              ),
                            ),
                            title: Text(
                              cartItem.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            subtitle: Text(
                              'Qty: ${cartItem.quantity}',
                              style: const TextStyle(color: Colors.black54),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '₱${(cartItem.price * cartItem.quantity).toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete, color: kGoldAccent),
                                  onPressed: () {
                                    cart.removeItem(cartItem.id);
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),

            Card(
              margin: const EdgeInsets.all(16),
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.0),
              ),
              color: kWhite,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildSummaryRow('Subtotal:', cart.subtotal),
                    const SizedBox(height: 8),
                    _buildSummaryRow('VAT (12%):', cart.vat),
                    const Divider(height: 20, thickness: 1, color: Colors.black26),
                    _buildSummaryRow(
                      'Total:',
                      cart.totalPrice, 
                      isBold: true,
                      color: kGoldAccent,
                      fontSize: 20,
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  backgroundColor: kGoldAccent,
                  foregroundColor: kWhite,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                onPressed: cartItems.isEmpty
                    ? null
                    : () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => PaymentScreen(
                              totalAmount: cart.totalPrice,
                            ),
                          ),
                        );
                      },
                child: const Text(
                  'Place Order',
                  style: TextStyle(fontSize: 18, color: kWhite),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(
    String label,
    double value, {
    bool isBold = false,
    Color? color,
    double fontSize = 16,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: fontSize,
            color: Colors.black,
          ),
        ),
        Text(
          '₱${value.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: color ?? Colors.black,
          ),
        ),
      ],
    );
  }
}