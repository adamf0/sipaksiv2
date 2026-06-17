import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sipaksi/Dashboard/Dashboard.dart';
import 'package:sipaksi/ShareKernel/Data/FormTypeProvider.dart';
import 'package:sipaksi/ShareKernel/Data/PenelitianProvider.dart';
import 'package:sipaksi/ShareKernel/Data/RoleProvider.dart';
import 'package:intl/date_symbol_data_local.dart';
// import 'package:sipaksi/PenelitianHibah/PenelitianHibah.dart';
// import 'package:sipaksi/PenelitianHibah/PenelitianHibahForm.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id', null);

  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => RoleProvider()),
      ChangeNotifierProvider(create: (_) => PenelitianProvider()),
      ChangeNotifierProvider(create: (_) => FormTypeProvider()),
    ],
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sipaksi',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          primary: Colors.blue,
          secondary: Colors.blue.shade300,
          error: Colors.red,
          outline: Colors.blue,
          seedColor: Colors.blueAccent,
        ),
        useMaterial3: true,
      ),
      home: const Dashboard(),
    );
  }
}
