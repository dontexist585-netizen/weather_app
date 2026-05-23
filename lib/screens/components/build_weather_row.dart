import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BuildWeatherRow extends StatelessWidget {
  final String title;
  final String value;

  const BuildWeatherRow({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {

    return Row(
      children: [
        Text(title, style: const TextStyle(fontSize: 14, fontWeight: .w500)),
        const Expanded(child: SizedBox()),
        Text(
          value,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: .w300,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
