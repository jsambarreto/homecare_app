import 'package:drift/native.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/core/database/database_provider.dart';

/// Cria um AppDatabase em memória já com o profissional padrão inserido
/// (necessário para satisfazer as chaves estrangeiras das demais tabelas).
Future<AppDatabase> criarBancoTeste() async {
  final db = AppDatabase(NativeDatabase.memory());

  await db
      .into(db.profissionais)
      .insert(
        ProfissionaisCompanion.insert(
          id: kProfissionalLocalId,
          nomeCompleto: 'Profissional Teste',
          email: 'teste@homecare.app',
          especialidade: 'Fisioterapia',
        ),
      );

  return db;
}

/// Insere um paciente básico para testes de Agenda, Financeiro e Prontuário.
Future<String> inserirPacienteTeste(
  AppDatabase db, {
  String id = 'pac-teste-001',
  String nome = 'Maria Silva',
}) async {
  await db
      .into(db.pacientes)
      .insert(
        PacientesCompanion.insert(
          id: id,
          profissionalId: kProfissionalLocalId,
          nomeCompleto: nome,
          enderecoCompleto: 'Rua das Flores, 123',
        ),
      );
  return id;
}
