import 'shared_pref_migration.dart';
import 'local_storage.dart';

class AuthRepository {
  final SharedPrefMigration oldPrefs;
  final LocalStorage newStore;

  AuthRepository(this.oldPrefs, this.newStore);

  Future<void> migrate() async {
    final oldData = await oldPrefs.getOldData();
    if (oldData == null) return;

    // If nothing is stored → skip
    if ((oldData["name"] ?? "").isEmpty &&
        (oldData["age"] ?? "").isEmpty &&
        (oldData["email"] ?? "").isEmpty) {
      return;
    }

    // Save to SQLite
    if (oldData["name"] != null) await newStore.save("name", oldData["name"]);
    if (oldData["age"] != null) await newStore.save("age", oldData["age"]);
    if (oldData["email"] != null) {
      await newStore.save("email", oldData["email"]);
    }

    // Clear old prefs
    await oldPrefs.clearOldData();
  }
}
