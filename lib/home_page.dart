import 'package:flutter/material.dart';
import 'camera_page.dart';
import 'api_service.dart'; // Подключаем наш "мост" для связи

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> devices = [
    {'name': 'Камера', 'icon': Icons.videocam, 'status': 'Онлайн', 'color': Colors.blue},
    {'name': 'Свет в зале', 'icon': Icons.lightbulb, 'status': 'Выкл', 'color': Colors.orange},
    {'name': 'Ворота', 'icon': Icons.door_front_door, 'status': 'Закрыто', 'color': Colors.brown},
    {'name': 'Климат', 'icon': Icons.thermostat, 'status': '+22°C', 'color': Colors.green},
    {'name': 'Котёл', 'icon': Icons.local_fire_department, 'status': 'Греет', 'color': Colors.redAccent},
    {'name': 'Пылесос', 'icon': Icons.cleaning_services, 'status': 'На базе', 'color': Colors.blueGrey},
    {'name': 'Стиралка', 'icon': Icons.local_laundry_service, 'status': 'Стирает', 'color': Colors.cyan},
    {'name': 'Печка', 'icon': Icons.kitchen, 'status': 'Выкл', 'color': Colors.orangeAccent},
  ];

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      _buildMainContent(),
      const CameraPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          '🏠 Дом семьи Ихсановых',
          style: TextStyle(color: Color(0xFF5D4037), fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF8B5A2B),
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Главная'),
            BottomNavigationBarItem(icon: Icon(Icons.videocam), label: 'Камера'),
          ],
        ),
      ),
    );
  }

  Widget _buildMainContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Сцены', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF5D4037))),
          const SizedBox(height: 12),
          SizedBox(
            height: 100,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildSceneCard('🏠 Я уехал', 'Закрыть воду', Colors.redAccent),
                _buildSceneCard('👋 Гость', 'Свет в прихожей', Colors.amber),
                _buildSceneCard('🌙 Ночь', 'Всё выключить', Colors.indigo),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text('Устройства', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF5D4037))),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.1,
            ),
            itemCount: devices.length,
            itemBuilder: (context, index) => _buildDeviceCard(devices[index]),
          ),
        ],
      ),
    );
  }

  Widget _buildSceneCard(String title, String subtitle, Color color) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 16)),
          const SizedBox(height: 4),
          Text(subtitle, style: TextStyle(fontSize: 12, color: color.withOpacity(0.8))),
        ],
      ),
    );
  }

  // Вот здесь мы добавили нажатие на карточки!
  Widget _buildDeviceCard(Map<String, dynamic> device) {
    return GestureDetector(
      onTap: () async {
        // Если нажали на Котёл — проверяем связь с сервером
        if (device['name'] == 'Котёл') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Стучимся к серверу...')),
          );
          
          String result = await ApiService.checkServerStatus();
          
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(result)),
            );
          }
        } else {
          // Для остальных устройств пока просто уведомление
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Нажато: ${device['name']}')),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 5))],
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(device['icon'], size: 40, color: device['color']),
            const SizedBox(height: 12),
            Text(device['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16), textAlign: TextAlign.center),
            const SizedBox(height: 4),
            Text(device['status'], style: TextStyle(fontSize: 14, color: Colors.grey[600])),
          ],
        ),
      ),
    );
  }
}
