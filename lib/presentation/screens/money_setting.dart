import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_training_project/presentation/providers/money_provider.dart';
import 'package:flutter_training_project/presentation/providers/storage_service.dart';
import 'package:go_router/go_router.dart';

class MoneySetting extends ConsumerWidget {
  const MoneySetting({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

   final currentLang = ref.watch(appLanguageProvider);
   final isDark = ref.watch(isDarkModeProvider);

   final containerColor = isDark ? const Color.fromARGB(221, 35, 31, 31) : const Color.fromARGB(255, 235, 235, 240);
   final borderColor = isDark ? Colors.white12 : Colors.black12;
   final textColor = isDark ? Colors.white : Colors.black;
   final subtitleColor = isDark ? Colors.white54 : Colors.black54;
   final iconColor = isDark ? Colors.white38 : Colors.black38;

    return Scaffold(
      backgroundColor: ref.watch(isDarkModeProvider) ? Colors.black : Colors.white,
      appBar: AppBar(
       leading: IconButton(onPressed: () { ref.read(bottomNavIndexProvider.notifier).state = 0;},
        icon: Icon(Icons.arrow_back, color: iconColor,)),
         backgroundColor: containerColor,

       centerTitle: true,
       title: Text(currentLang == 'uz' ? 'Sozlamalar' : 'Настройки',
       style: TextStyle(color: textColor, fontSize: 20, fontWeight: FontWeight.bold),
       ),
      ),
      
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10),

       Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10), 
         child: Text(currentLang == 'uz' ? 'Asosiylari' : 'Основные', 
          style: TextStyle(
          color: textColor,
          fontSize: 18, 
          fontWeight: FontWeight.bold,
          shadows: const [
          Shadow(
          color: Colors.white,
          blurRadius: 10.0,                    
          offset: Offset.zero,                 
           ),
          ],
        ),
      ),
       ),

          Container( // birinchi container
              height: 70,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 14.0), // bu containerni razmeri
              padding: const EdgeInsets.symmetric(horizontal: 16.0), // yozuvni o'rtaroqqa surushga
              decoration: BoxDecoration(
                color: containerColor, 
                borderRadius: BorderRadius.circular(15),       
                border: Border.all(
                  color: borderColor,                       
                  width: 1.0,
                ),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(currentLang == 'uz' ? 'Davlat' : 'Страна',
                      style: TextStyle(fontSize: 12, color: subtitleColor),
                      ),

                      SizedBox(height: 2),

                      Text(currentLang == 'uz' ? "O'zbekiston" : 'Yзбекистан',
                       style: TextStyle(
                        color: textColor,   
                         fontSize: 14,          
                         fontWeight: FontWeight.w500,
                      ),
                     ),
                    ],
                  ),
                ],
              ),
            ),
          
          
         
        SizedBox(height: 10),

          GestureDetector(
            onTap:() {
              context.push('/favaurites');
            },
            child: Container( // ikkinchi container
              height: 70,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 14.0),
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              decoration: BoxDecoration(
                color: containerColor, 
                borderRadius: BorderRadius.circular(15),  
                border: Border.all(
                  color: borderColor,                       
                  width: 1.0,
                ),
              ),
              child: Row(
                children: [
                  Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(currentLang == 'uz' ? 'Tanlanganlar' : 'Избранные',
                      style: TextStyle(fontSize: 12, color: subtitleColor),
                      ),
                      
                      SizedBox(height: 1),

                      Text('[EUR, USD, RUB, GBP]',
                       style: TextStyle(color: textColor, fontSize: 13),
                      ),

                      SizedBox(height: 1),

                      Text(currentLang == 'uz' ? "O'zgartirish" : 'Изменить',
                       style: TextStyle(color: textColor, fontSize: 14),)
                    ],
                  ),
                  Spacer(),
                    Icon(
                    Icons.arrow_forward_ios, color: iconColor, size: 18,)
                ],
              ),
            ),
          ),
          

          SizedBox(height: 10),

          GestureDetector(
            onTap:() {
              showModalBottomSheet(
               context: context,
                backgroundColor: ref.watch(isDarkModeProvider)
              ? const Color.fromARGB(255, 30, 30, 30)
              : const Color.fromARGB(255, 240, 240, 240), 
                 shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                 ),
                builder: (context) {
                  MainAxisSize.min == MainAxisSize.min;
                  return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                  Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text('Tilni tanlang / Выберите язык',
                  style: TextStyle(color: textColor, fontSize: 16, fontWeight: FontWeight.bold),),
                 ),
                 ListTile(
                  leading: const CircleAvatar(
                    radius: 15,
                    backgroundImage: NetworkImage('https://flagcdn.com'),
                  ),
                  title: Text("O'zbekcha", style: TextStyle(color: textColor)),
                  onTap: () {
                    StorageService.saveLanguage('uz'); // shared qo'shdik
                    ref.read(appLanguageProvider.notifier).state = 'uz';
                    Navigator.pop(context);
                  },
                 ),
                 ListTile(
                  leading: const CircleAvatar(
                    radius: 15,
                    backgroundImage: NetworkImage('https://flagcdn.com'),
                  ),
                   title: Text('Русский', style: TextStyle(color: textColor)),
                  onTap: () {
                    StorageService.saveLanguage('ru'); // shared qo'shdik
                    ref.read(appLanguageProvider.notifier).state = 'ru';
                    Navigator.pop(context);
                  },
                 ),
                 SizedBox(height: 25),
                ],  
               );                 
              }                
             );
            },
            child: Container( // uchunchi container
              height: 70,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 14.0),
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              decoration: BoxDecoration(
                color: containerColor, 
                borderRadius: BorderRadius.circular(15),  
                border: Border.all(
                  color: borderColor,                       
                  width: 1.0,
                ),
              ),
              child: Row(
                children: [
                  Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(currentLang == 'uz' ? 'Til' : 'Язык',
                       style: TextStyle(color: subtitleColor, fontSize: 12),
                      ),
                      SizedBox(height: 2),
                      Text(currentLang == 'uz' ? "O'zbekcha" : 'Русский',
                       style: TextStyle(color: textColor, fontSize: 14),
                      ),
                    ],
                  ),
                  Spacer(),
                    Icon(
                    Icons.arrow_forward_ios, color: iconColor, size: 18,)
                ],
              ),
            ),
          ),

          SizedBox(height: 10),

             // bu yerda temani showModalBottomSheet qilib yozishim kerak
  
          GestureDetector(
            onTap:() {
             showModalBottomSheet(
              context: context,
              backgroundColor: ref.watch(isDarkModeProvider)
              ? const Color.fromARGB(255, 30, 30, 30)
              : const Color.fromARGB(255, 240, 240, 240),

               builder: (context) {
                return Column(
                 mainAxisSize: MainAxisSize.min,
                 children: [
                  Padding(padding: EdgeInsets.all(16.0),
                  child: Text(currentLang == 'uz' ? 'Temani tanlang' : 'Выберите тему',
                   style: TextStyle(
                    color: textColor,
                    fontSize: 16,
                     fontWeight: FontWeight.bold,
                   ),
                   )
                  ),
                  ListTile(
                    leading: Icon(Icons.dark_mode,
                    color: ref.watch(isDarkModeProvider)
                     ?Colors.blueAccent : Colors.grey,
                    ),

                    title: Text(currentLang == 'uz' ? 'Qora' : 'Тёмная',
                    style: TextStyle(color: textColor),
                    ),

                    trailing: ref.watch(isDarkModeProvider) 
                  ? const Icon(Icons.check, color: Colors.blueAccent) 
                  : null,
                   onTap: () {
                    StorageService.saveTheme(true); // shared qo'shdik
                   ref.read(isDarkModeProvider.notifier).state = true;
                   Navigator.pop(context); 
                   },
                  ),

                  ListTile(
                    leading: Icon(Icons.light_mode,
                    color: ref.watch(isDarkModeProvider) ? Colors.grey : Colors.orangeAccent,
                    ),

                    title: Text(currentLang == 'uz' ? 'Oq' : 'Светлая',
                    style: TextStyle(color: textColor),
                    ),

                    trailing:  !ref.watch(isDarkModeProvider) 
                    ? const Icon(Icons.check, color: Colors.blueAccent) 
                    : null,
                    onTap: () {
                      StorageService.saveTheme(false);
                      ref.read(isDarkModeProvider.notifier).state = false;
                      Navigator.pop(context);
                    },
                  ),
                 ],
                );
               }
              );
            },
            child: Container( // to'rinchi container
              height: 70,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 14.0),
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              decoration: BoxDecoration(
                color: containerColor, 
                borderRadius: BorderRadius.circular(15),  
                border: Border.all(
                  color: borderColor,                       
                  width: 1.0,
                ),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(currentLang == 'uz' ? 'Tema' : 'Тема',
                       style: TextStyle(color: subtitleColor, fontSize: 12),
                      ),
                      SizedBox(height: 2),
                      Text(currentLang == 'uz' ? 'Qora' : 'Тёмная',
                       style: TextStyle(color: textColor, fontSize: 14),
                      ),
                    ],
                  ),
                  Spacer(),
                    Icon(
                    Icons.arrow_forward_ios, color: iconColor, size: 18,)
                ],
              ),
            ),
          ),
          
           // pastki qismi
          SizedBox(height: 10),

           Padding(
           padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
           child: Text(currentLang == 'uz' ? "Qo'shimcha" : 'Дополнительно',
           style: TextStyle(
           color: textColor,
           fontSize: 18, 
           fontWeight: FontWeight.bold,
           shadows: const [
           Shadow(
           color: Colors.white,
           blurRadius: 10.0,                    
           offset: Offset.zero,                
           ),
          ],
        ),
      ),
    ),
       
           Container(   // birinchi container
              height: 45,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 14.0),
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              decoration: BoxDecoration(
                color: containerColor, 
                borderRadius: BorderRadius.circular(15),  
                border: Border.all(
                  color: borderColor,                       
                  width: 1.0,
                ),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(currentLang == 'uz' ? 'Bizga yozish' : 'Написать нам',
                      style: TextStyle(color: textColor, fontSize: 15),
                      ),
                    ],
                  ),
                  Spacer(),
                  Icon(Icons.edit_note, size: 30, color: Colors.blue,)
                ],
              ),
            ),

            SizedBox(height: 10),

          Container(  // ikkinchi container
              height: 45,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 14.0),
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              decoration: BoxDecoration(
                color: containerColor, 
                borderRadius: BorderRadius.circular(15),  
                border: Border.all(
                  color: borderColor,                       
                  width: 1.0,
                ),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(currentLang == 'uz' ? 'Ilovaga baho bering' : 'Оценить приложение',
                       style: TextStyle(color: textColor, fontSize: 15),
                      ),
                    ],
                  ),
                  Spacer(),
                  Icon(Icons.favorite, color: Colors.blue, size: 25),
                ],
              ),
            ),
            
            SizedBox(height: 10),

            Container(    // uchinchi container
              height: 45,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 14.0),
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              decoration: BoxDecoration(
                color: containerColor, 
                borderRadius: BorderRadius.circular(15),  
                border: Border.all(
                  color: borderColor,                       
                  width: 1.0,
                ),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(currentLang == 'uz' ? "Ilovani bo'lishish" : 'Поделиться приложением',
                       style: TextStyle(color: textColor, fontSize: 15),
                      ),
                    ],
                  ),
                  Spacer(),  
                  Icon(Icons.share, color: Colors.blue, size: 25),
                ],
              ),
            ),
        ],
      ),
    );
  }
}