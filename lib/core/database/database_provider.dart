import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';

const kProfissionalLocalId = 'prof-local-001';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);

  // Garante um profissional padrão no banco local durante o desenvolvimento do MVP
  db
      .into(db.profissionais)
      .insert(
        ProfissionaisCompanion.insert(
          id: kProfissionalLocalId,
          nomeCompleto: 'Profissional Local',
          email: 'local@homecare.app',
          especialidade: 'Fisioterapia',
        ),
        mode: InsertMode.insertOrIgnore,
      );

  return db;
});
