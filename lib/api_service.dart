import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Твой IP-адрес и порт сервера
  static const String baseUrl = 'http://192.168.1.7:8000';

  // Функция для проверки связи с сервером
  static Future<String> checkServerStatus() async {
    try {
      // Стучимся на главную страницу сервера
      final response = await http.get(Uri.parse('$baseUrl/'));
      
      if (response.statusCode == 200) {
        return "Сервер онлайн! Связь есть.";
      } else {
        return "Сервер ответил ошибкой: ${response.statusCode}";
      }
    } catch (e) {
      return "Ошибка связи. Проверь, запущен ли Python и включен ли Wi-Fi.";
    }
  }
}
