import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_training_project/presentation/providers/money_provider.dart';
import 'package:flutter_training_project/presentation/screens/money_exchangescreen.dart';
import 'package:flutter_training_project/presentation/screens/money_setting.dart';
import 'package:go_router/go_router.dart';

// 1. Создаем провайдер индекса для вкладок (НАД классом)
final bottomNavIndexProvider = StateProvider<int>((ref) => 0);

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final currentlang = ref.watch(appLanguageProvider); // til uchun
    
    final currentIndex = ref.watch(bottomNavIndexProvider);
    final myData = ref.watch(dataProviderProvider);
    final favoriteSymbols = ref.watch(favoriteSymbolsProvider);

    final isDark = ref.watch(isDarkModeProvider);       // bular tema uchun
    final containerColor = isDark ? const Color.fromARGB(221, 35, 31, 31) : const Color.fromARGB(255, 235, 235, 240);
    final textColor = isDark ? Colors.white : Colors.black;
    final subtitleColor = isDark ? Colors.white54 : Colors.black54;
    final iconColor = isDark ? Colors.white38 : Colors.black38;

    // 2. Выносим твой старый UI со списком валют в отдельный виджет-переменную
    final Widget asosiyContent = Scaffold(
      backgroundColor: ref.watch(isDarkModeProvider) ? Colors.black : Colors.white,
      appBar: AppBar(
        actions: [
          TextButton(
            onPressed: () {
              context.push('/favaurites');
            },
            child: Text(currentlang == 'uz' ? "'Ozgartirish" : 'Изменить',
              style: const TextStyle(
                fontSize: 15,
                color: Colors.blueAccent,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
        backgroundColor: containerColor,
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: CircleAvatar(), // uzb bayroq qo'yish kerak
        ),
        centerTitle: true,
        title: Text(currentlang == 'uz' ? 'Asosiy sahifa' : 'Главная страница',
          style: TextStyle(color: textColor, fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: myData.when(
        error: (error, stackTrace) => Center(
          child: Text('Interneti ulang ! $error', style: const TextStyle(color: Colors.red)),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        data: (moneyList) {
          final displayList = moneyList.where((money) => favoriteSymbols.contains(money.code)).toList();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                child: Text(currentlang == 'uz' ? 'Joriy kurslar' : 'Текущие курсы',
                  style: TextStyle(color: textColor, fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: displayList.length,
                  itemBuilder: (context, index) {
                    final moneyTile = displayList[index];
                    final flagCode = moneyTile.code.length >= 2
                        ? moneyTile.code.substring(0, 2).toLowerCase()
                        : 'us';

                    return Container(
                      color: containerColor,
                      margin: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 8.0),
                      child: ListTile(
                        leading: CircleAvatar(
                          radius: 30,
                          backgroundColor: iconColor,
                          backgroundImage: NetworkImage('https://flagcdn.com/w160/$flagCode.png'),
                        ),
                        title: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            moneyTile.code,
                            style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
                          ),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(moneyTile.name, style: TextStyle(color: subtitleColor)),
                        ),
                        trailing: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              moneyTile.rate,
                              style: const TextStyle(
                                color: Color.fromARGB(255, 23, 153, 90),
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(moneyTile.date, style: TextStyle(color: textColor, fontSize: 12)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );

    // 3. Создаем список экранов для BottomNavigationBar
    final List<Widget> screens = [
      asosiyContent, // Индекс 0: Твой список валют
      const MoneyExchangescreen(),
      const MoneySetting(),
    ];

    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.white,
      // 4. ТЕПЕРЬ ТУТ ТОЛЬКО ОДИН BODY, КОТОРЫЙ МЕНЯЕТ ЭКРАНЫ!
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: containerColor,
        selectedItemColor: textColor,
        unselectedItemColor: subtitleColor,
        currentIndex: currentIndex, // Используем динамический индекс вместо 0
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          // Переключаем вкладки через провайдер
          ref.read(bottomNavIndexProvider.notifier).state = index;
        },
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: currentlang == 'uz' ? 'Asosiy' : 'Главная',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.currency_exchange),
            label: currentlang == 'uz' ? 'Ayirboshlash' : 'Обмен валюты',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.settings),
            label: currentlang == 'uz' ? 'Sozlamalar' : 'Настройки',
          ),
        ],
      ),
    );
  }
}
