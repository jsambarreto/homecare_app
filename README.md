# HomeCare

Aplicativo Flutter **offline-first** para gestão de atendimentos domiciliares em saúde (pacientes, agenda, rotas, prontuário clínico, financeiro, recibos e assinaturas manuscritas).

## Funcionalidades

- **Autenticação (Supabase Auth):** login, cadastro com metadados do profissional e redirecionamento automático via `GoRouter` conforme o estado da sessão.
- **Pacientes:** cadastro e edição (CPF, endereço, telefone, tipo de atendimento, convênio e valor padrão da sessão) com isolamento por profissional.
- **Prontuário Clínico:** registro de anamnese (queixa principal, diagnóstico/CID, comorbidades e alergias) e evoluções clínicas com rascunho/finalização imutável.
- **Assinaturas Manuscritas Offline-First:** captura via canvas nativo (`CustomPainter`) para profissional (perfil) e paciente/responsável (evoluções), com cache local em disco (mobile/desktop) e sincronização com bucket privado no Supabase Storage.
- **Agenda e Rotas:** agendamentos diários por status e organização de atendimentos do dia com abertura de endereço em app de navegação externo.
- **Financeiro:** resumo de valores recebidos e a receber, lançamentos, baixa de pagamento por forma de recebimento e emissão de recibo em PDF.
- **Relatórios em PDF:** geração de recibo (`ReciboPdfService`) e prontuário completo (`ProntuarioPdfService`) com dados cadastrais e imagens das assinaturas.
- **Sincronização Offline-First:** `SyncEngine` respeitando ordem de chaves estrangeiras (`PRAGMA foreign_keys = ON`), timestamps em UTC, datas puras (`YYYY-MM-DD`) e detecção de conectividade.

## Stack Principal

| Camada | Tecnologia |
| :--- | :--- |
| Interface / Estado | Flutter, `flutter_riverpod`, `go_router`, `intl` |
| Banco local | Drift / SQLite (`drift_flutter`, `schemaVersion = 2`) |
| Backend e Storage | Supabase (`supabase_flutter` — Auth, PostgreSQL, Storage + RLS) |
| Conectividade / Cache | `connectivity_plus`, `path_provider` |
| PDFs e Integrações | `pdf`, `printing`, `url_launcher` |
| Identidade visual | `flutter_launcher_icons` (Android adaptativo, iOS e Web) |

## Pré-requisitos

- Flutter SDK compatível com `sdk: ^3.14.3` (`pubspec.yaml`)
- Android Studio / Android SDK com Java 17 (bundled JBR) para build Android
- Projeto ativo no [Supabase](https://supabase.com/)

## Configuração Local

1. **Instale as dependências:**
   ```powershell
   flutter pub get
   ```

2. **Crie o arquivo `.env.json` na raiz do projeto** (já ignorado pelo `.gitignore`):
   ```json
   {
     "SUPABASE_URL": "https://SEU_PROJETO.supabase.co",
     "SUPABASE_ANON_KEY": "SUA_PUBLISHABLE_OU_ANON_KEY"
   }
   ```

3. **Configure o banco e o Storage no Supabase:**
   Com as tabelas principais já criadas (`profissionais`, `pacientes`, `agendamentos`, `anamneses`, `evolucoes`, `pagamentos`) e suas políticas RLS por `auth.uid()`, execute o SQL abaixo no **SQL Editor** do Supabase para garantir as colunas complementares, o bucket privado `assinaturas` e as políticas de acesso:

   ```sql
   -- Colunas complementares
   ALTER TABLE public.profissionais
     ADD COLUMN IF NOT EXISTS conselho_tipo text,
     ADD COLUMN IF NOT EXISTS conselho_numero text,
     ADD COLUMN IF NOT EXISTS cpf text,
     ADD COLUMN IF NOT EXISTS endereco_completo text,
     ADD COLUMN IF NOT EXISTS assinatura_url text,
     ADD COLUMN IF NOT EXISTS logo_url text;

   ALTER TABLE public.evolucoes
     ADD COLUMN IF NOT EXISTS assinatura_paciente_url text;

   -- Bucket privado para assinaturas (PNG até 2 MB)
   INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
   VALUES ('assinaturas', 'assinaturas', false, 2097152, ARRAY['image/png'])
   ON CONFLICT (id) DO NOTHING;

   -- Políticas RLS: cada profissional acessa apenas a própria pasta (<auth.uid()>/...)
   DROP POLICY IF EXISTS "assinaturas_select_own" ON storage.objects;
   CREATE POLICY "assinaturas_select_own"
   ON storage.objects FOR SELECT TO authenticated
   USING (
     bucket_id = 'assinaturas'
     AND (storage.foldername(name))[1] = auth.uid()::text
   );

   DROP POLICY IF EXISTS "assinaturas_insert_own" ON storage.objects;
   CREATE POLICY "assinaturas_insert_own"
   ON storage.objects FOR INSERT TO authenticated
   WITH CHECK (
     bucket_id = 'assinaturas'
     AND (storage.foldername(name))[1] = auth.uid()::text
   );

   DROP POLICY IF EXISTS "assinaturas_update_own" ON storage.objects;
   CREATE POLICY "assinaturas_update_own"
   ON storage.objects FOR UPDATE TO authenticated
   USING (
     bucket_id = 'assinaturas'
     AND (storage.foldername(name))[1] = auth.uid()::text
   )
   WITH CHECK (
     bucket_id = 'assinaturas'
     AND (storage.foldername(name))[1] = auth.uid()::text
   );

   DROP POLICY IF EXISTS "assinaturas_delete_own" ON storage.objects;
   CREATE POLICY "assinaturas_delete_own"
   ON storage.objects FOR DELETE TO authenticated
   USING (
     bucket_id = 'assinaturas'
     AND (storage.foldername(name))[1] = auth.uid()::text
   );
   ```

## Comandos Úteis

```powershell
# Executar em desenvolvimento
flutter run --dart-define-from-file=.env.json

# Regenerar código do Drift (somente após alterar tabelas)
dart run build_runner build --delete-conflicting-outputs

# Regenerar ícones nativos (somente após alterar assets/icon/)
dart run flutter_launcher_icons

# Análise estática e testes unitários
flutter analyze
flutter test
```

## Build de Release e Publicação (Google Play)

### 1. Gerar a upload keystore (uma única vez)

```powershell
keytool -genkey -v -keystore android\app\upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

> Faça backup seguro do arquivo `upload-keystore.jks`, do alias e das senhas fora do computador. Ele é ignorado pelo Git (`android/.gitignore`).

### 2. Criar `android/key.properties`

Arquivo também ignorado pelo Git:

```properties
storePassword=SUA_SENHA
keyPassword=SUA_SENHA
keyAlias=upload
storeFile=upload-keystore.jks
```

### 3. Versionamento e geração do pacote

Em `pubspec.yaml`, a linha `version: X.Y.Z+N` define `versionName` (`X.Y.Z`) e `versionCode` (`N`). Cada novo envio ao Google Play exige incrementar `N`.

```powershell
# Android App Bundle (.aab) para Google Play Console
flutter build appbundle --release --dart-define-from-file=.env.json

# APK de instalação direta (testes locais fora da loja)
flutter build apk --release --dart-define-from-file=.env.json
```

Saídas geradas:
- App Bundle: `build/app/outputs/bundle/release/app-release.aab`
- APK: `build/app/outputs/flutter-apk/app-release.apk`

## Observações

- **Segurança e dados sensíveis:** nunca versione `.env.json`, `android/key.properties` ou `*.jks`. Como o app trata dados pessoais e de saúde (LGPD), publique uma Política de Privacidade e preencha corretamente o formulário de Segurança dos dados antes de liberar o app a testadores.
- **Assinatura manuscrita:** as assinaturas capturadas em tela são imagens PNG para registro operacional em recibos e prontuários — distintas de assinatura digital qualificada com certificado ICP-Brasil.
- **Pendências planejadas:** sincronização e telas para `pacotes_financeiros` e `anexos_clinicos`, aditamento de evoluções finalizadas (`evolucaoPaiId`), máscara/validação de CPF e configuração Web do Drift (`sqlite3.wasm` e `drift_worker.js`).