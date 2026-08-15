import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_training_project/presentation/providers/money_provider.dart';

final toCurrencyProvider = StateProvider<String>((ref) => 'EUR');
final fromCurrencyProvider = StateProvider<String>((ref) => 'USD');

class MoneyExchangescreen extends ConsumerWidget {
  const MoneyExchangescreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentlang = ref.watch(appLanguageProvider);
    final screenHeight = MediaQuery.of(context).size.height;
    final myData = ref.watch(dataProviderProvider);

    final fromController = TextEditingController();
    final toController = TextEditingController();
    
   // final currentLang = ref.watch(appLanguageProvider);
   final isDark = ref.watch(isDarkModeProvider);

   final containerColor = isDark ? const Color.fromARGB(221, 35, 31, 31) : const Color.fromARGB(255, 235, 235, 240);
   // final borderColor = isDark ? Colors.white12 : Colors.black12;
   final textColor = isDark ? Colors.white : Colors.black;
   final subtitleColor = isDark ? Colors.white54 : Colors.black54;
   final iconColor = isDark ? Colors.white38 : Colors.black38;

    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.white,
      body: myData.when(
        error: (error, stackTrace) => Center(
          child: Text('${currentlang == 'uz' ? 'Internetni ulang !' : 'Подключитесь к Интернету!'} $error',
           style: const TextStyle(color: Colors.red)),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        data: (ExchangeData) {

          final fromCode = ref.watch(fromCurrencyProvider);
          final toCode = ref.watch(toCurrencyProvider);

         final toMoney = ExchangeData.firstWhere( 
          (element) => element.code == toCode,
          orElse: () => ExchangeData.first,
          );

          final fromMoney = ExchangeData.firstWhere(
          (element) => element.code == fromCode,
          orElse: () => ExchangeData.first,
          );
          
          // tepadagi euroniki
          final flagCode = toMoney.code.length >= 2 
              ? toMoney.code.substring(0, 2).toLowerCase()
              : 'eur';

           // pastki amerikaniki
          final fromFlag = fromMoney.code.length >= 2 
              ? fromMoney.code.substring(0, 2).toLowerCase() 
              : 'us';

          return Column(
            children: [
              Container(
                width: double.infinity,
                height: screenHeight * 0.45, 
                padding: const EdgeInsets.only(top: 16, left: 16, right: 16, bottom: 16),
                decoration: BoxDecoration(
                  color: containerColor,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),
                child: SafeArea(
                  bottom: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(currentlang == 'uz' ? 'Ayrboshlash' : 'Обмен',
                              style: TextStyle(color: textColor, fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                          ),
                          IconButton(
                            onPressed: () {}, // podelitsya knopkasi
                            icon: const Icon(Icons.share, color: Colors.blueAccent, size: 30),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      Column(
                        children: [
                          // ПЕРВЫЙ КОНТЕЙНЕР
                          Container(
                            height: 80,
                            width: double.infinity,
                            margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 8.0),
                            padding: const EdgeInsets.symmetric(horizontal: 10.0),
                            decoration: BoxDecoration(
                              color: isDark ? Colors.black : Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Colors.blueAccent, 
                                width: 2.0,
                              ),
                            ),
                            child: Row(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    // birinchi container uchun shtorkasi
                                    showModalBottomSheet(
                                      context: context,
                                      backgroundColor: containerColor,
                                      shape: const RoundedRectangleBorder(
                                        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                                      ),
                                       builder: (context) {
                                        return ListView.builder(
                                          itemCount: ExchangeData.length,
                                          itemBuilder: (context, index) {
                                          final currencyItem = ExchangeData[index];

                                          final itemFlag = currencyItem.code.length >= 2 
                                          ? currencyItem.code.substring(0, 2).toLowerCase()
                                          : 'us';

                                          return ListTile(
                                           leading: CircleAvatar(
                                           backgroundColor: Colors.white,
                                          backgroundImage: NetworkImage('https://flagcdn.com/w160/$itemFlag.png'),

                                          ),
                                           title: Text(
                                           currencyItem.code, 
                                           style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
                                          ),
                                           subtitle: Text(
                                           currencyItem.name, 
                                           style: TextStyle(color: subtitleColor),
                                          ),
                                          onTap: () {
                                            ref.read(toCurrencyProvider.notifier).state = currencyItem.code;
                                            Navigator.pop(context);
                                          },
                                          );
                                          }
                                         );
                                       }
                                    );
                                  },
                                  child: Row(
                                    children: [
                                      // Tepadagi bayroq
                                      CircleAvatar(
                                        radius: 30,
                                        backgroundColor: Colors.white,
                                        backgroundImage: NetworkImage('https://flagcdn.com/w160/$flagCode.png'), 
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        toMoney.code,
                                        style: TextStyle(
                                          color: textColor, 
                                          fontWeight: FontWeight.bold, 
                                          fontSize: 18,
                                        ),
                                      ),
                                       Icon(Icons.arrow_drop_down, color: iconColor, size: 40),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      TextField(
                                        controller: toController,
                                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                        textAlign: TextAlign.end,
                                        style: TextStyle(color: textColor, fontSize: 20, fontWeight: FontWeight.bold),
                                        decoration: InputDecoration(
                                          hintText: '0.00',
                                          hintStyle: TextStyle(color: textColor),
                                          border: InputBorder.none, 
                                          contentPadding: EdgeInsets.zero, 
                                          isDense: true,
                                        ),
                                        onChanged: (value) {
                                          // Логика калькулятора
                                          if(value.isEmpty) {
                                            fromController.clear();
                                            return;
                                          }
                                          final inputAmout = double.tryParse(value);

                                          if(inputAmout != null) {
                                            final toRate = double.tryParse(toMoney.rate) ?? 1.0;
                                            final fromRate = double.tryParse(fromMoney.rate) ?? 1.0;

                                            final result = (inputAmout * toRate) / fromRate;

                                            fromController.text = result.toStringAsFixed(2); 
                                          }
                                        },
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        toMoney.name,
                                        style: TextStyle(color: subtitleColor, fontSize: 12),
                                      ),
                                    ],
                                  ), 
                                ),
                              ],
                            ),
                          ),
                                 
                          const SizedBox(height: 25),

                          // ВТОРОЙ КОНТЕЙНЕР
                          Container(
                            height: 80,
                            width: double.infinity,
                            margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 8.0),
                            padding: const EdgeInsets.symmetric(horizontal: 10.0),
                            decoration: BoxDecoration(
                              color: isDark ? Colors.black : Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Colors.blueAccent, 
                                width: 2.0,
                              ),
                            ),
                            child: Row(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    showModalBottomSheet(
                                     context: context,
                                      backgroundColor: containerColor,
                                      shape: const RoundedRectangleBorder(
                                        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                                      ),
                                      builder: (context) {
                                        return ListView.builder(
                                          itemCount: ExchangeData.length,
                                          itemBuilder: (context, index) {
                                          final currencyItem = ExchangeData[index];

                                          final itemFlag = currencyItem.code.length >= 2 
                                          ? currencyItem.code.substring(0, 2).toLowerCase()
                                          : 'us';

                                          return ListTile(
                                           leading: CircleAvatar(
                                           backgroundColor: Colors.white,
                                          backgroundImage: NetworkImage('https://flagcdn.com/w160/$itemFlag.png'),

                                          ),
                                           title: Text(
                                           currencyItem.code, 
                                           style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
                                          ),
                                           subtitle: Text(
                                           currencyItem.name, 
                                           style: TextStyle(color: subtitleColor),
                                          ),
                                          onTap: () {
                                            ref.read(fromCurrencyProvider.notifier).state = currencyItem.code; 

                                            Navigator.pop(context);
                                          },
                                          );
                                          }
                                         );
                                       } 
                                    );
                                  },
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 30,
                                        backgroundColor: Colors.white,
                                        backgroundImage: NetworkImage('https://flagcdn.com/w160/$fromFlag.png'),
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        fromCode,
                                        style: TextStyle(
                                          color: textColor, 
                                          fontWeight: FontWeight.bold, 
                                          fontSize: 18,
                                        ),
                                      ),
                                      Icon(Icons.arrow_drop_down, color: iconColor, size: 40),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      TextField(
                                        controller: fromController,
                                       keyboardType:
                                        const TextInputType.numberWithOptions(decimal: true),
                                        textAlign: TextAlign.end,style:
                                          TextStyle(color: textColor,
                                          fontSize: 20, fontWeight: FontWeight.bold),
                                          decoration: InputDecoration(
                                          hintText: '0.00',
                                          hintStyle: TextStyle(color: textColor),
                                          border: InputBorder.none,contentPadding:
                                           EdgeInsets.zero,isDense: true,
                                           ),
                                           onChanged: (value) {
                                            // kalkulyator logokasi
                                            if(value.isEmpty) {
                                             toController.clear();
                                            return;
                                          }
                                          final inputAmout = double.tryParse(value);

                                          if(inputAmout != null) {
                                            final toRate = double.tryParse(toMoney.rate) ?? 1.0;
                                            final fromRate = double.tryParse(fromMoney.rate) ?? 1.0;

                                            final result = (inputAmout * fromRate) / toRate;

                                            toController.text = result.toStringAsFixed(2); 
                                          }
                                            },
                                           ),
                                           const SizedBox(height: 4),
                                           Text(fromMoney.name,style:
                                             TextStyle(color: subtitleColor, fontSize: 12),
                                            ),
                                           ],
                                          ),
                                         ),
                                        ],
                                       ),
                                      ),
                                     ],
                                    ),
                                   ],
                                  ),
                                 ),
                                ),
                               ],
                              );
                             },
                            ),
                           );
                          }
                         }