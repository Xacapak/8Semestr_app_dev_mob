import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Лабораторные работы',
      home: MainMenu(),
    );
  }
}

// ========== ГЛАВНОЕ МЕНЮ ==========
class MainMenu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Выберите работу')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => ImageGrid()));
              },
              child: Text('ЛР2 – Сетка 3×3'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => BodyFatScreen()));
              },
              child: Text('ЛР3 – Калькулятор % жира'),
            ),
          ],
        ),
      ),
    );
  }
}

// ========== ЛР2: СЕТКА ИЗОБРАЖЕНИЙ 3×3 ==========
class ImageGrid extends StatelessWidget {
  // Список путей к картинкам (должны лежать в папке assets/images/)
  final List<String> images = [
    'assets/images/1.jpg',
    'assets/images/2.jpg',
    'assets/images/3.jpg',
    'assets/images/4.jpg',
    'assets/images/5.jpg',
    'assets/images/6.jpg',
    'assets/images/7.jpg',
    'assets/images/8.jpg',
    'assets/images/9.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Сетка 3×3')),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,          // 3 колонки
          crossAxisSpacing: 3,        // зазор между колонками
          mainAxisSpacing: 3,         // зазор между строками
          childAspectRatio: 1,        // квадратные ячейки
        ),
        itemCount: images.length,
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                images[index],
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }
}

// ========== ЛР3: КАЛЬКУЛЯТОР ПРОЦЕНТА ЖИРА (BF) ==========
class BodyFatScreen extends StatefulWidget {
  @override
  _BodyFatScreenState createState() => _BodyFatScreenState();
}

class _BodyFatScreenState extends State<BodyFatScreen> {
  // Контроллеры для полей ввода
  TextEditingController weightCtrl = TextEditingController();  // вес (кг)
  TextEditingController ageCtrl = TextEditingController();     // возраст (лет)
  TextEditingController waistCtrl = TextEditingController();   // талия (см)
  TextEditingController hipCtrl = TextEditingController();     // бёдра (см)
  TextEditingController neckCtrl = TextEditingController();    // шея (см)

  String gender = 'Мужской';   // пол: 'Мужской' или 'Женский'
  bool agreed = false;         // согласие на обработку

  // Простая формула расчёта (не настоящая, но для задания подходит)
  double calculateBF() {
    double weight = double.parse(weightCtrl.text);
    int age = int.parse(ageCtrl.text);
    double waist = double.parse(waistCtrl.text);
    double hip = double.parse(hipCtrl.text);
    double neck = double.parse(neckCtrl.text);

    double bf;
    if (gender == 'Мужской') {
      bf = (waist - neck) * 0.5 + (age * 0.1) - (weight * 0.05) + 15;
    } else {
      bf = (waist + hip - neck) * 0.4 + (age * 0.1) - (weight * 0.05) + 20;
    }
    if (bf < 5) bf = 5;
    if (bf > 50) bf = 50;
    return bf;
  }

  // Проверка всех полей и запуск расчёта
  void checkAndCalculate() {
    // Проверка на пустые поля
    if (weightCtrl.text.isEmpty ||
        ageCtrl.text.isEmpty ||
        waistCtrl.text.isEmpty ||
        hipCtrl.text.isEmpty ||
        neckCtrl.text.isEmpty) {
      showSnackbar('Заполните все поля!');
      return;
    }

    // Проверка – можно ли преобразовать в числа
    double? w = double.tryParse(weightCtrl.text);
    int? a = int.tryParse(ageCtrl.text);
    double? wa = double.tryParse(waistCtrl.text);
    double? h = double.tryParse(hipCtrl.text);
    double? n = double.tryParse(neckCtrl.text);

    if (w == null || a == null || wa == null || h == null || n == null) {
      showSnackbar('Введите числа!');
      return;
    }

    // Простые проверки на разумность
    if (w <= 0 || a <= 0 || wa <= 0 || h <= 0 || n <= 0) {
      showSnackbar('Значения должны быть больше нуля!');
      return;
    }

    // Согласие
    if (!agreed) {
      showSnackbar('Поставьте галочку согласия!');
      return;
    }

    // Расчёт
    double result = calculateBF();

    // Переход на экран с результатом
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(result: result, gender: gender),
      ),
    );
  }

  void showSnackbar(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Калькулятор % жира')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: weightCtrl, decoration: InputDecoration(labelText: 'Вес (кг)'), keyboardType: TextInputType.number),
            TextField(controller: ageCtrl, decoration: InputDecoration(labelText: 'Возраст (лет)'), keyboardType: TextInputType.number),
            TextField(controller: waistCtrl, decoration: InputDecoration(labelText: 'Талия (см)'), keyboardType: TextInputType.number),
            TextField(controller: hipCtrl, decoration: InputDecoration(labelText: 'Бёдра (см)'), keyboardType: TextInputType.number),
            TextField(controller: neckCtrl, decoration: InputDecoration(labelText: 'Шея (см)'), keyboardType: TextInputType.number),

            Row(
              children: [
                Text('Пол:  '),
                Radio(
                  value: 'Мужской',
                  groupValue: gender,
                  onChanged: (val) { setState(() { gender = val.toString(); }); },
                ),
                Text('Мужской'),
                Radio(
                  value: 'Женский',
                  groupValue: gender,
                  onChanged: (val) { setState(() { gender = val.toString(); }); },
                ),
                Text('Женский'),
              ],
            ),

            Row(
              children: [
                Checkbox(
                  value: agreed,
                  onChanged: (val) { setState(() { agreed = val ?? false; }); },
                ),
                Text('Согласен(на) на обработку данных'),
              ],
            ),

            ElevatedButton(
              onPressed: checkAndCalculate,
              child: Text('Рассчитать % жира'),
            ),
          ],
        ),
      ),
    );
  }
}

// ========== ЭКРАН РЕЗУЛЬТАТА ==========
class ResultScreen extends StatelessWidget {
  final double result;
  final String gender;

  ResultScreen({required this.result, required this.gender});

  String getComment() {
    if (gender == 'Мужской') {
      if (result < 6) return 'Недостаток жира';
      if (result < 14) return 'Спортивная форма';
      if (result < 21) return 'Хорошо';
      if (result < 26) return 'Нормально';
      return 'Избыток жира';
    } else {
      if (result < 14) return 'Недостаток жира';
      if (result < 21) return 'Спортивная форма';
      if (result < 29) return 'Хорошо';
      if (result < 34) return 'Нормально';
      return 'Избыток жира';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Результат')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Процент жира:', style: TextStyle(fontSize: 20)),
            Text(result.toStringAsFixed(1), style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold)),
            Text(getComment(), style: TextStyle(fontSize: 18, color: Colors.blue)),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () { Navigator.pop(context); },
              child: Text('Назад'),
            ),
          ],
        ),
      ),
    );
  }
}