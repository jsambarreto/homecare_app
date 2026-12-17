import 'package:drift/drift.dart';

import 'sync_mixin.dart';

class Profissionais extends Table with SyncMetadataMixin {
  TextColumn get nomeCompleto => text().withLength(min: 1, max: 150)();
  TextColumn get email => text().unique()();
  TextColumn get especialidade => text().withLength(min: 1, max: 80)();
  TextColumn get conselhoTipo => text().nullable()();
  TextColumn get conselhoNumero => text().nullable()();
  TextColumn get assinaturaUrl => text().nullable()();
  TextColumn get logoUrl => text().nullable()();
  TextColumn get cpf => text().nullable()();
  TextColumn get enderecoCompleto => text().nullable()();
}

class Pacientes extends Table with SyncMetadataMixin {
  TextColumn get profissionalId => text().references(Profissionais, #id)();
  TextColumn get nomeCompleto => text().withLength(min: 1, max: 150)();
  TextColumn get cpf => text().nullable()();
  DateTimeColumn get dataNascimento => dateTime().nullable()();
  TextColumn get telefone => text().nullable()();
  TextColumn get responsavelNome => text().nullable()();
  TextColumn get responsavelTelefone => text().nullable()();
  TextColumn get enderecoCompleto => text()();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  TextColumn get tipoAtendimento =>
      text().withDefault(const Constant('particular'))();
  TextColumn get convenioNome => text().nullable()();
  RealColumn get valorPadraoSessao => real().withDefault(const Constant(0.0))();
  TextColumn get status => text().withDefault(const Constant('ativo'))();
}

class PacotesFinanceiros extends Table with SyncMetadataMixin {
  TextColumn get profissionalId => text().references(Profissionais, #id)();
  TextColumn get pacienteId => text().references(Pacientes, #id)();
  TextColumn get descricao => text()();
  IntColumn get qtdSessoesTotal => integer()();
  IntColumn get qtdSessoesRealizadas =>
      integer().withDefault(const Constant(0))();
  RealColumn get valorTotal => real()();
  TextColumn get status => text().withDefault(const Constant('ativo'))();
}

class Agendamentos extends Table with SyncMetadataMixin {
  TextColumn get profissionalId => text().references(Profissionais, #id)();
  TextColumn get pacienteId => text().references(Pacientes, #id)();
  TextColumn get pacoteId =>
      text().nullable().references(PacotesFinanceiros, #id)();
  DateTimeColumn get dataHoraInicio => dateTime()();
  DateTimeColumn get dataHoraFim => dateTime()();
  TextColumn get status => text().withDefault(const Constant('agendado'))();
  TextColumn get recorrenciaRegra => text().nullable()();
  IntColumn get ordemRota => integer().nullable()();
  TextColumn get observacoesAgenda => text().nullable()();
}

class Anamneses extends Table with SyncMetadataMixin {
  TextColumn get profissionalId => text().references(Profissionais, #id)();
  TextColumn get pacienteId => text().references(Pacientes, #id)();
  TextColumn get queixaPrincipal => text()();
  TextColumn get diagnosticoClinico => text().nullable()();
  TextColumn get comorbidadesAlergias => text().nullable()();
  TextColumn get dadosEspecificosJson =>
      text().withDefault(const Constant('{}'))();
  DateTimeColumn get dataAvaliacao =>
      dateTime().withDefault(currentDateAndTime)();
}

class Evolucoes extends Table with SyncMetadataMixin {
  TextColumn get profissionalId => text().references(Profissionais, #id)();
  TextColumn get pacienteId => text().references(Pacientes, #id)();
  TextColumn get agendamentoId =>
      text().nullable().unique().references(Agendamentos, #id)();
  TextColumn get evolucaoPaiId =>
      text().nullable()(); // Auto-referência para aditamento
  DateTimeColumn get dataAtendimento =>
      dateTime().withDefault(currentDateAndTime)();
  TextColumn get descricaoClinica => text()();
  TextColumn get sinaisVitaisJson => text().withDefault(const Constant('{}'))();
  TextColumn get assinaturaPacienteUrl => text().nullable()();
  BoolColumn get finalizado => boolean().withDefault(const Constant(false))();
}

class AnexosClinicos extends Table with SyncMetadataMixin {
  TextColumn get profissionalId => text().references(Profissionais, #id)();
  TextColumn get evolucaoId => text().references(Evolucoes, #id)();
  TextColumn get arquivoUrl =>
      text()(); // Caminho local até subir para o Storage
  TextColumn get tipoArquivo => text()(); // 'imagem' | 'pdf'
  TextColumn get descricao => text().nullable()();
}

class Pagamentos extends Table with SyncMetadataMixin {
  TextColumn get profissionalId => text().references(Profissionais, #id)();
  TextColumn get pacienteId => text().references(Pacientes, #id)();
  TextColumn get agendamentoId =>
      text().nullable().references(Agendamentos, #id)();
  TextColumn get pacoteId =>
      text().nullable().references(PacotesFinanceiros, #id)();
  RealColumn get valor => real()();
  DateTimeColumn get dataVencimento => dateTime()();
  DateTimeColumn get dataPagamento => dateTime().nullable()();
  TextColumn get formaPagamento => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('pendente'))();
  BoolColumn get reciboGerado => boolean().withDefault(const Constant(false))();
}
