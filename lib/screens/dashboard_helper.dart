// dashboard_helper.dart
import 'package:training_app/screens/data/all_categories.dart';

class DashboardHelper {
  // Get categories list for dashboard
  static List<Map<String, dynamic>> getDashboardCategories() {
    return [
      {
        'id': 'salesman',
        'name': ALL_CATEGORIES_DATA['salesman']?['name'] ?? 'Salesman',
        'urduName': ALL_CATEGORIES_DATA['salesman']?['urduName'] ?? 'سیلزمین',
        'questionCount': ALL_CATEGORIES_DATA['salesman']?['questions']?.length ?? 20,
        'icon': ALL_CATEGORIES_DATA['salesman']?['icon'] ?? '💼',
      },
      {
        'id': 'warehouse',
        'name': ALL_CATEGORIES_DATA['warehouse']?['name'] ?? 'Warehouse',
        'urduName': ALL_CATEGORIES_DATA['warehouse']?['urduName'] ?? 'گودام',
        'questionCount': ALL_CATEGORIES_DATA['warehouse']?['questions']?.length ?? 20,
        'icon': ALL_CATEGORIES_DATA['warehouse']?['icon'] ?? '📦',
      },
      {
        'id': 'manufacturing',
        'name': ALL_CATEGORIES_DATA['manufacturing']?['name'] ?? 'Manufacturing Officer',
        'urduName': ALL_CATEGORIES_DATA['manufacturing']?['urduName'] ?? 'مینوفیکچرنگ آفیسر',
        'questionCount': ALL_CATEGORIES_DATA['manufacturing']?['questions']?.length ?? 20,
        'icon': ALL_CATEGORIES_DATA['manufacturing']?['icon'] ?? '🏭',
      },
      {
        'id': 'workshop',
        'name': ALL_CATEGORIES_DATA['workshop']?['name'] ?? 'Workshop Worker',
        'urduName': ALL_CATEGORIES_DATA['workshop']?['urduName'] ?? 'ورکشاپ ورکر',
        'questionCount': ALL_CATEGORIES_DATA['workshop']?['questions']?.length ?? 25,
        'icon': ALL_CATEGORIES_DATA['workshop']?['icon'] ?? '🔧',
      },
      {
        'id': 'heavyDriver',
        'name': ALL_CATEGORIES_DATA['heavyDriver']?['name'] ?? 'Heavy Driver',
        'urduName': ALL_CATEGORIES_DATA['heavyDriver']?['urduName'] ?? 'ہیوی ڈرائیور',
        'questionCount': ALL_CATEGORIES_DATA['heavyDriver']?['questions']?.length ?? 15,
        'icon': ALL_CATEGORIES_DATA['heavyDriver']?['icon'] ?? '🚚',
      },
      {
        'id': 'concreteMixer',
        'name': ALL_CATEGORIES_DATA['concreteMixer']?['name'] ?? 'Concrete Mixer',
        'urduName': ALL_CATEGORIES_DATA['concreteMixer']?['urduName'] ?? 'کنکریٹ مکسر',
        'questionCount': ALL_CATEGORIES_DATA['concreteMixer']?['questions']?.length ?? 15,
        'icon': ALL_CATEGORIES_DATA['concreteMixer']?['icon'] ?? '🧱',
      },
      {
        'id': 'tailor',
        'name': ALL_CATEGORIES_DATA['tailor']?['name'] ?? 'Tailor',
        'urduName': ALL_CATEGORIES_DATA['tailor']?['urduName'] ?? 'درزی',
        'questionCount': ALL_CATEGORIES_DATA['tailor']?['questions']?.length ?? 20,
        'icon': ALL_CATEGORIES_DATA['tailor']?['icon'] ?? '🧵',
      },
      {
        'id': 'kitchen',
        'name': ALL_CATEGORIES_DATA['kitchen']?['name'] ?? 'Kitchen Worker',
        'urduName': ALL_CATEGORIES_DATA['kitchen']?['urduName'] ?? 'کچن ورکر',
        'questionCount': ALL_CATEGORIES_DATA['kitchen']?['questions']?.length ?? 25,
        'icon': ALL_CATEGORIES_DATA['kitchen']?['icon'] ?? '👨‍🍳',
      },
      {
        'id': 'construction',
        'name': ALL_CATEGORIES_DATA['construction']?['name'] ?? 'Construction Worker',
        'urduName': ALL_CATEGORIES_DATA['construction']?['urduName'] ?? 'کانسٹرکشن ورکر',
        'questionCount': ALL_CATEGORIES_DATA['construction']?['questions']?.length ?? 40,
        'icon': ALL_CATEGORIES_DATA['construction']?['icon'] ?? '👷',
      },
      {
        'id': 'loading',
        'name': ALL_CATEGORIES_DATA['loading']?['name'] ?? 'Loading/Unloading',
        'urduName': ALL_CATEGORIES_DATA['loading']?['urduName'] ?? 'لوڈنگ/ان لوڈنگ',
        'questionCount': ALL_CATEGORIES_DATA['loading']?['questions']?.length ?? 10,
        'icon': ALL_CATEGORIES_DATA['loading']?['icon'] ?? '📦',
      },
      {
        'id': 'painter',
        'name': ALL_CATEGORIES_DATA['painter']?['name'] ?? 'Painter',
        'urduName': ALL_CATEGORIES_DATA['painter']?['urduName'] ?? 'پینٹر',
        'questionCount': ALL_CATEGORIES_DATA['painter']?['questions']?.length ?? 25,
        'icon': ALL_CATEGORIES_DATA['painter']?['icon'] ?? '🎨',
      },
      {
        'id': 'ecce',
        'name': ALL_CATEGORIES_DATA['ecce']?['name'] ?? 'ECCE',
        'urduName': ALL_CATEGORIES_DATA['ecce']?['urduName'] ?? 'ابتدائی بچپن کی تعلیم',
        'questionCount': ALL_CATEGORIES_DATA['ecce']?['questions']?.length ?? 25,
        'icon': ALL_CATEGORIES_DATA['ecce']?['icon'] ?? '👶',
      },
      {
        'id': 'autocad',
        'name': ALL_CATEGORIES_DATA['autocad']?['name'] ?? 'AutoCAD Operator',
        'urduName': ALL_CATEGORIES_DATA['autocad']?['urduName'] ?? 'آٹوکیڈ آپریٹر',
        'questionCount': ALL_CATEGORIES_DATA['autocad']?['questions']?.length ?? 30,
        'icon': ALL_CATEGORIES_DATA['autocad']?['icon'] ?? '💻',
      },
      {
        'id': 'plumber',
        'name': ALL_CATEGORIES_DATA['plumber']?['name'] ?? 'Plumber',
        'urduName': ALL_CATEGORIES_DATA['plumber']?['urduName'] ?? 'پلمبر',
        'questionCount': ALL_CATEGORIES_DATA['plumber']?['questions']?.length ?? 10,
        'icon': ALL_CATEGORIES_DATA['plumber']?['icon'] ?? '🔧',
      },
      {
        'id': 'gasStation',
        'name': ALL_CATEGORIES_DATA['gasStation']?['name'] ?? 'Gas Station Attendant',
        'urduName': ALL_CATEGORIES_DATA['gasStation']?['urduName'] ?? 'گیس اسٹیشن اٹینڈنٹ',
        'questionCount': ALL_CATEGORIES_DATA['gasStation']?['questions']?.length ?? 15,
        'icon': ALL_CATEGORIES_DATA['gasStation']?['icon'] ?? '⛽',
      },
      {
        'id': 'ict',
        'name': ALL_CATEGORIES_DATA['ict']?['name'] ?? 'ICT Services',
        'urduName': ALL_CATEGORIES_DATA['ict']?['urduName'] ?? 'آئی سی ٹی سروسز',
        'questionCount': ALL_CATEGORIES_DATA['ict']?['questions']?.length ?? 15,
        'icon': ALL_CATEGORIES_DATA['ict']?['icon'] ?? '📱',
      },
      {
        'id': 'fireWatcher',
        'name': ALL_CATEGORIES_DATA['fireWatcher']?['name'] ?? 'Fire Watcher',
        'urduName': ALL_CATEGORIES_DATA['fireWatcher']?['urduName'] ?? 'فائر واچر',
        'questionCount': ALL_CATEGORIES_DATA['fireWatcher']?['questions']?.length ?? 20,
        'icon': ALL_CATEGORIES_DATA['fireWatcher']?['icon'] ?? '🔥',
      },
      {
        'id': 'garden',
        'name': ALL_CATEGORIES_DATA['garden']?['name'] ?? 'Garden Cleaner',
        'urduName': ALL_CATEGORIES_DATA['garden']?['urduName'] ?? 'گارڈن کلینر',
        'questionCount': ALL_CATEGORIES_DATA['garden']?['questions']?.length ?? 30,
        'icon': ALL_CATEGORIES_DATA['garden']?['icon'] ?? '🌿',
      },
    ];
  }
}