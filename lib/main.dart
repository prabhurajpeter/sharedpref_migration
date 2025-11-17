import 'package:flutter/material.dart';
import 'package:sharedpref/show_data_screen.dart';
import 'migration/shared_pref_migration.dart';
import 'migration/local_storage.dart';
import 'migration/auth_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final repo = AuthRepository(SharedPrefMigration(), LocalStorage());

  await repo.migrate();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: ShowDataScreen());
  }
}
