# StockAlert Mobile

App mobile em **Dart/Flutter** para monitorar estoque e enviar alertas pelo Telegram.

## Estrutura

- `lib/`: aplicativo Flutter para Android e iOS.
- `lib/models/`: modelos de produtos, alertas e configurações.
- `lib/services/api_service.dart`: cliente HTTP do backend.
- `lib/screens/`: dashboard, catálogo, ajustes e configurações.
- `lib/widgets/`: tema e componentes visuais reutilizáveis.
- `backend/`: API Dart com persistência JSON, scheduler e Telegram Bot API.

## Executar o app Flutter

Pré-requisitos: Flutter com Android Studio/Android SDK configurados e Dart disponível para executar o backend. Para testar localmente, mantenha dois terminais abertos. No primeiro, inicie a API:

```bash
cd backend
dart pub get
dart run bin/server.dart
```

No segundo terminal, a partir da raiz do repositório, instale dependências, rode as verificações e inicie o app:

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

Selecione um emulador Android ou conecte um aparelho com depuração USB habilitada. O app abre em modo de demonstração se a API estiver indisponível; para salvar dados, deixe o backend rodando.

Por padrão, o Android usa `http://10.0.2.2:8080/api` como API. Para apontar para um servidor publicado:

```bash
flutter run --dart-define=API_BASE_URL=https://seu-dominio.com/api
```

Em um celular físico, informe na tela **Configurar → Endereço da API** o IP do computador que executa o backend, por exemplo `http://192.168.1.10:8080/api`. O celular e o computador precisam estar na mesma rede Wi-Fi. O endereço fica salvo no aparelho. `10.0.2.2` funciona apenas no emulador Android.

## Gerar e instalar no Android

Com Flutter e Android SDK instalados, gere um APK universal:

```bash
flutter pub get
flutter test
flutter build apk --release
```

O arquivo é criado em `build/app/outputs/flutter-apk/app-release.apk`. Copie-o para o Android e abra o arquivo para instalar. Este build de teste usa assinatura de debug; para publicar na Play Store, configure uma chave de assinatura de release própria. Builds para iPhone exigem macOS, Xcode e assinatura Apple.

O workflow **Build Android APK** também executa testes e compila um APK ao atualizar a branch `main`. Para baixá-lo, abra **Actions → Build Android APK → execução mais recente → Artifacts**. Isso gera um artefato de avaliação no GitHub Actions; não publica o app na Play Store nem cria um lançamento.

## Executar o backend Dart

```bash
cd backend
dart pub get
dart run bin/server.dart
```

Variáveis opcionais:

```bash
PORT=8080 DATA_FILE=data/inventory.json SCHEDULE_MINUTES=5 dart run bin/server.dart
```

`SCHEDULE_MINUTES`, quando definido, substitui a frequência configurada no app. Sem essa variável, o backend usa a frequência salva nas configurações.

Endpoints principais:

- `GET /api/health`
- `GET /api/dashboard`
- `GET|POST /api/products`
- `PATCH|DELETE /api/products/:id`
- `POST /api/products/:id/adjust`
- `GET|PUT /api/settings`
- `POST /api/settings/test`
- `POST /api/alerts/check`

O token do Telegram fica apenas no arquivo de dados do backend e nunca é enviado de volta ao app. O scheduler verifica os limites, evita alertas duplicados enquanto o produto continua crítico e marca o alerta como resolvido quando o estoque é reposto.

**Limite de segurança:** esta API ainda não tem autenticação e salva o token do Telegram em texto simples no arquivo JSON. Use-a apenas em uma rede confiável. Não a exponha diretamente à internet nem armazene dados reais até adicionar autenticação, HTTPS e proteção apropriada dos segredos.

## Marvel App

O Marvel App pode ser usado para prototipar as telas. O produto funcional é este projeto Flutter mobile, que deve ser aberto no Android Studio/Xcode, executado em um dispositivo ou distribuído como APK/IPA.

## GitHub

Código-fonte: https://github.com/martinsolr/stockalert (branch `main`).
