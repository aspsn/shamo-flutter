import 'package:bwashamo/theme.dart';
import 'package:flutter/material.dart';

class CheckoutCard extends StatelessWidget {
  const CheckoutCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.symmetric(
        vertical: 20,
        horizontal: 12,
      ),
      decoration: BoxDecoration(
        color: bgColor4,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            image: const DecorationImage(
              image: AssetImage('assets/img-shoes.png'),
            ),
          ),
        ),
        const SizedBox(
          width: 12,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Terrex Urban High',
                style: primaryTextStyle.copyWith(
                  fontWeight: semiBold,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(
                width: 2,
              ),
              Text(
                '\$234,88',
                style: priceTextStyle,
              ),
            ],
          ),
        ),
        const SizedBox(
          width: 12,
        ),
        Text(
          '1 item',
          style: secondaryTextStyle.copyWith(
            fontSize: 12,
          ),
        )
      ]),
    );
  }
}
