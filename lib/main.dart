import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

import 'screen_widgets/expense_widget.dart';

var kColorScheme = ColorScheme.fromSeed(
  seedColor: Color.fromARGB(255, 96, 59, 181),
);

var kDarkColorScheme = ColorScheme.fromSeed(
  brightness: Brightness.dark,
  seedColor: Color.fromARGB(255, 5, 99, 125),
);

void main() {
  runApp(
    MaterialApp(
      darkTheme: ThemeData().copyWith(
        colorScheme: kDarkColorScheme,
        appBarTheme: AppBarTheme().copyWith(
          backgroundColor: kDarkColorScheme.onPrimaryContainer,
          foregroundColor: kDarkColorScheme.primaryContainer,
        ),
        cardTheme: CardThemeData().copyWith(
          color: kDarkColorScheme.secondaryContainer,
        ),
        textTheme: TextTheme().copyWith(
          titleLarge: TextStyle(
            fontWeight: FontWeight.bold,
            color: kDarkColorScheme.onSecondaryContainer,
            fontSize: 18,
          ),
          titleMedium: TextStyle(
            fontWeight: FontWeight.bold,
            color: kDarkColorScheme.onPrimaryContainer,
            fontSize: 16,
          ),
          bodyLarge: TextStyle(
            fontWeight: FontWeight.normal,
            color: kDarkColorScheme.onPrimaryContainer,
            fontSize: 14,
          ),
          bodyMedium: TextStyle(
            fontWeight: FontWeight.normal,
            color: kDarkColorScheme.onPrimaryContainer,
            fontSize: 12,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kDarkColorScheme.primaryContainer,
            foregroundColor: kDarkColorScheme.onPrimaryContainer,
          ),
        ),
      ),
      theme: ThemeData().copyWith(
        colorScheme: kColorScheme,
        appBarTheme: AppBarTheme().copyWith(
          backgroundColor: kColorScheme.onPrimaryContainer,
          foregroundColor: kColorScheme.primaryContainer,
        ),
        cardTheme: CardThemeData().copyWith(
          color: kColorScheme.secondaryContainer,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kColorScheme.primaryContainer,
          ),
        ),
        textTheme: TextTheme().copyWith(
          titleLarge: TextStyle(
            fontWeight: FontWeight.bold,
            color: kColorScheme.onSecondaryContainer,
            fontSize: 18,
          ),
          titleMedium: TextStyle(
            fontWeight: FontWeight.bold,
            color: kColorScheme.onPrimaryContainer,
            fontSize: 16,
          ),
          bodyLarge: TextStyle(
            fontWeight: FontWeight.normal,
            color: kColorScheme.onPrimaryContainer,
            fontSize: 14,
          ),
          bodyMedium: TextStyle(
            fontWeight: FontWeight.normal,
            color: kColorScheme.onPrimaryContainer,
            fontSize: 12,
          ),
        ),
      ),
      // themeMode: ThemeMode.dark,
      home: ExpenseWidget(),
    ),
  );

  //landscape mode
  // WidgetsFlutterBinding.ensureInitialized();
  // SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]).then((
  //   fn,
  // ) {
  //   runApp(
  //     MaterialApp(
  //       darkTheme: ThemeData().copyWith(
  //         colorScheme: kDarkColorScheme,
  //         appBarTheme: AppBarTheme().copyWith(
  //           backgroundColor: kDarkColorScheme.onPrimaryContainer,
  //           foregroundColor: kDarkColorScheme.primaryContainer,
  //         ),
  //         cardTheme: CardThemeData().copyWith(
  //           color: kDarkColorScheme.secondaryContainer,
  //         ),
  //         textTheme: TextTheme().copyWith(
  //           titleLarge: TextStyle(
  //             fontWeight: FontWeight.bold,
  //             color: kDarkColorScheme.onSecondaryContainer,
  //             fontSize: 18,
  //           ),
  //           titleMedium: TextStyle(
  //             fontWeight: FontWeight.bold,
  //             color: kDarkColorScheme.onPrimaryContainer,
  //             fontSize: 16,
  //           ),
  //           bodyLarge: TextStyle(
  //             fontWeight: FontWeight.normal,
  //             color: kDarkColorScheme.onPrimaryContainer,
  //             fontSize: 14,
  //           ),
  //           bodyMedium: TextStyle(
  //             fontWeight: FontWeight.normal,
  //             color: kDarkColorScheme.onPrimaryContainer,
  //             fontSize: 12,
  //           ),
  //         ),
  //         elevatedButtonTheme: ElevatedButtonThemeData(
  //           style: ElevatedButton.styleFrom(
  //             backgroundColor: kDarkColorScheme.primaryContainer,
  //             foregroundColor: kDarkColorScheme.onPrimaryContainer,
  //           ),
  //         ),
  //       ),
  //       theme: ThemeData().copyWith(
  //         colorScheme: kColorScheme,
  //         appBarTheme: AppBarTheme().copyWith(
  //           backgroundColor: kColorScheme.onPrimaryContainer,
  //           foregroundColor: kColorScheme.primaryContainer,
  //         ),
  //         cardTheme: CardThemeData().copyWith(
  //           color: kColorScheme.secondaryContainer,
  //         ),
  //         elevatedButtonTheme: ElevatedButtonThemeData(
  //           style: ElevatedButton.styleFrom(
  //             backgroundColor: kColorScheme.primaryContainer,
  //           ),
  //         ),
  //         textTheme: TextTheme().copyWith(
  //           titleLarge: TextStyle(
  //             fontWeight: FontWeight.bold,
  //             color: kColorScheme.onSecondaryContainer,
  //             fontSize: 18,
  //           ),
  //           titleMedium: TextStyle(
  //             fontWeight: FontWeight.bold,
  //             color: kColorScheme.onPrimaryContainer,
  //             fontSize: 16,
  //           ),
  //           bodyLarge: TextStyle(
  //             fontWeight: FontWeight.normal,
  //             color: kColorScheme.onPrimaryContainer,
  //             fontSize: 14,
  //           ),
  //           bodyMedium: TextStyle(
  //             fontWeight: FontWeight.normal,
  //             color: kColorScheme.onPrimaryContainer,
  //             fontSize: 12,
  //           ),
  //         ),
  //       ),
  //       // themeMode: ThemeMode.dark,
  //       home: ExpenseWidget(),
  //     ),
  //   );
  // });
}

//on****Container => a darker version of the color
//on**** => a very light version of the color
