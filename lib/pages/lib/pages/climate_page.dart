import 'package:flutter/material.dart';

class ClimatePage extends StatelessWidget {
  const ClimatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3E8),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildClimateCard('🏠 Дом', '+22.5°C', '45%', Colors.green),
          _buildClimateCard('🚗 Гараж', '+5.0°C', '60%', Colors.blue),
          _buildClimateCard('🌱 Теплица', '+18.0°C', '80%', Colors.orange),
          _buildClimateCard('🌍 Улица', '-3.0°C', '90%', Colors.grey),
        ],
      ),
    );
  }

  Widget _buildClimateCard(String name, String temp, String humidity, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Row(
            children: [
              Icon(Icons.thermostat, color: color),
              Text(temp, style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 16)),
              const SizedBox(width: 16),
              const Icon(Icons.water_drop, color: Colors.blue),
              Text(humidity, style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          )
        ],
      ),
    );
  }
}
