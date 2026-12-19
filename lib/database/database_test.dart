import 'app_database.dart';

Future<void> testDatabase() async {
  final database = AppDatabase();

  await database.into(database.applianceEntries).insert(
    ApplianceEntriesCompanion.insert(
      id: 'test1',
      name: 'Test Fan',
      watts: 75,
      hoursPerDay: 8,
      isOn: true,
    ),
  );

  final appliances = await database.select(
    database.applianceEntries,
  ).get();

  for (var appliance in appliances) {
    print(appliance.name);
  }

  await database.close();
}