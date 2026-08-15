import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_training_project/presentation/providers/money_provider.dart';
import 'package:go_router/go_router.dart';

// Tayyor so'zini bosganda sozranit qiladigan qilish kerak

final activeTabProvider = StateProvider<int>((ref) => 0); // Tanlanganlar va Hammasi uchun 

final draftFavoritesProvider = StateProvider.autoDispose<List<String>>((ref) {
  final globalFavorites = ref.watch(favoriteSymbolsProvider);
  return List.from(globalFavorites);
});

class MoneyFavaurites extends ConsumerWidget {
  const MoneyFavaurites({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
     final currentlang = ref.watch(appLanguageProvider);
     final activeTab = ref.watch(activeTabProvider); 
     final myData = ref.watch(dataProviderProvider); // asosiy antenadan ovommiz danniyni

    final favoriteSymbols = ref.watch(draftFavoritesProvider); // yulduzcha uchun NotifierPrivider
    
    final isDark = ref.watch(isDarkModeProvider);  // temaniki hammasi
    final containerColor = isDark ? const Color.fromARGB(221, 35, 31, 31) : const Color.fromARGB(255, 235, 235, 240);
   // final borderColor = isDark ? Colors.white12 : Colors.black12;
    final textColor = isDark ? Colors.white : Colors.black;
    final subtitleColor = isDark ? Colors.white54 : Colors.black54;
   // final iconColor = isDark ? Colors.white38 : Colors.black38;

    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.white,
      appBar: AppBar(
        backgroundColor: containerColor,
        leading: IconButton(onPressed: context.pop, 
        icon: Icon(Icons.arrow_back, color: textColor,)),

        centerTitle: true,
        title: Text(currentlang == 'uz' ? 'Tanlanganlar' : 'Избранное', 
        style: TextStyle(color: textColor,
         fontSize: 20, fontWeight: FontWeight.bold),),

         actions: [TextButton(onPressed: () {
          final draft =ref.read(draftFavoritesProvider);
          ref.read(favoriteSymbolsProvider.notifier).state = draft;
          context.pop();
         },
          child: Text(currentlang == 'uz' ? 'Tayyor' : 'Готовo',
           style: TextStyle(color: Colors.blueAccent, fontSize: 15, fontWeight: FontWeight.bold, 
           ),),),],
         
         //appbarni chozgan joyi pasga qarab
        bottom: PreferredSize(
         preferredSize: const Size.fromHeight(50.0),
          child: Padding(padding: const EdgeInsets.only(bottom: 15.0, left: 20.0, right: 20.0),
         
         // bu knopkalar ichida ushlab turgan fon va knokani o'zi 
         child: SizedBox(width: double.infinity, child: CupertinoSlidingSegmentedControl<int>(
          backgroundColor: isDark ? Colors.black26 : Colors.black12,
          thumbColor: const Color.fromARGB(255, 41, 115, 243),

          groupValue: activeTab,
           children: {
            0: Padding(padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Text(currentlang == 'uz' ? 'Tanlanganlar' : 'Избранное',
             style: TextStyle(color: textColor, fontSize: 14)),
            ),

          1: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Text(currentlang == 'uz' ? 'Hammasi' : 'Все',
               style: TextStyle(color: textColor, fontSize: 14)),
            ),
           },
           onValueChanged: (value) { 
            if (value != null) {
            ref.read(activeTabProvider.notifier).state = value;
          }
         },
        ),
       ),
      ),
     ),
    ),
    body: myData.when(
      error: (error, stack) => Center(
       child: Text('${currentlang == 'uz' ? 'Xatolik' : 'Ошибка'} $error'),),
       loading: () => const Center(child: CircularProgressIndicator()),
       data: (moneyData) {
         if (activeTab == 1) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                child: Text(currentlang == 'uz' ? 'Joriy kurslar' : 'Текущие курсы',
                  style: TextStyle(
                    color: subtitleColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
             Expanded(
              child: ListView.builder(
              itemCount: moneyData.length,
              itemBuilder: (context, index) {
                final moneyTile = moneyData[index];

               final isFavorite = favoriteSymbols.contains(moneyTile.code);

                return  Container(
                  color: containerColor,
                  margin: EdgeInsets.symmetric(vertical: 3.0, horizontal: 5.0),
                  child: ListTile(
                    title: Text(moneyTile.name,
                    style: TextStyle(color: textColor, fontSize: 16),
                   ),
                  trailing: IconButton(
                    icon: Icon(
                    isFavorite ? Icons.star : Icons.star_border,
                    color: Colors.amber,),
                     onPressed: () { 
                      final currentDraft = ref.read(draftFavoritesProvider);
                      if (currentDraft.contains(moneyTile.code)) {
                        ref.read(draftFavoritesProvider.notifier).state = 
                        currentDraft.where((e) => e != moneyTile.code).toList();
                      } else {
                        ref.read(draftFavoritesProvider.notifier).state = [...currentDraft, moneyTile.code];
                      } 
                      }, 
                    ),
                  ),
                );
              }
             ), 
            ),
           ]
          );
         } else {
          final favoriteList = moneyData.where((money) => favoriteSymbols.contains(money.code)).toList();
           if (favoriteList.isEmpty) {
           return Center(
            child: Text(currentlang == 'uz' ? 'Tanlanganlar roʻyxati boʻsh' : 'Выбранный список пуст.', 
              style: TextStyle(color: textColor, fontSize: 16),
          ),
            );
           }
           return ListView.builder(
           itemCount: favoriteList.length,
           itemBuilder: (context, index) {
             final moneyTile = favoriteList[index];
             return Container(
              color: containerColor,
              margin: const EdgeInsets.symmetric(vertical: 3.0, horizontal: 5.0),
              child: ListTile(
                title: Text(
                 moneyTile.name,
                  style : TextStyle(color: textColor, fontSize: 16),
                ),
                trailing: IconButton(
                  icon: Icon(Icons.star, color: Colors.amber,),
                   onPressed: () { 
                    final currentDraft = ref.read(draftFavoritesProvider);
                    ref.read(draftFavoritesProvider.notifier).state = 
                    currentDraft.where((e) => e != moneyTile.code).toList();
                    },
                ),
              ),
             );
           },
           );
          
          }
        }, 
      ), 
    );
  }
}