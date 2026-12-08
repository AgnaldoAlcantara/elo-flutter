# 🦟 Elo Dengue

**Aplicativo móvel para apoio aos agentes de campo no combate à dengue.**

O Elo Dengue é uma aplicação desenvolvida em Flutter para auxiliar agentes de campo no cadastro de imóveis, identificação de endereços por localização GPS e registro de visitas domiciliares relacionadas às ações de prevenção e controle da dengue.

O aplicativo foi desenvolvido para facilitar o trabalho em campo, organizar as informações coletadas e permitir a sincronização dos registros com um servidor.

## 🚀 Funcionalidades

- **Autenticação:** cadastro, login e gerenciamento de sessão dos agentes.
- **Localização GPS:** identificação da posição atual do agente em campo.
- **Identificação de ruas:** consulta ao catálogo de ruas e bairros próximos à localização.
- **Cadastro de imóveis:** registro de casas, apartamentos, comércios, terrenos e outros tipos de imóveis.
- **Controle de duplicidade:** identificação de imóveis já cadastrados.
- **Registro de visitas:** documentação das atividades realizadas em cada imóvel.
- **Identificação de focos:** registro da presença ou ausência de focos encontrados.
- **Registro de ações:** descrição das medidas adotadas durante a visita.
- **Registro fotográfico:** captura de fotos pela câmera ou seleção pela galeria.
- **Histórico de visitas:** consulta aos registros realizados.
- **Sincronização de dados:** envio de imóveis e visitas para o backend.
- **Armazenamento local:** persistência dos dados no dispositivo, com suporte a operações sem conexão.

## 🛠️ Tecnologias utilizadas

| Tecnologia | Aplicação |
|---|---|
| Flutter | Desenvolvimento multiplataforma |
| Dart | Linguagem de programação |
| Riverpod | Gerenciamento de estado |
| Isar Community | Banco de dados local |
| Flutter Map | Exibição de mapas |
| Geolocator | Localização GPS |
| Latlong2 | Manipulação de coordenadas geográficas |
| Flutter Secure Storage | Armazenamento seguro de credenciais |
| Image Picker | Captura e seleção de imagens |

## 📁 Estrutura do projeto

```text
lib/
├── data/
│   ├── api_config.dart
│   ├── auth_service.dart
│   ├── local_database.dart
│   ├── providers.dart
│   ├── sync_service.dart
│   └── catalog_sync_service.dart
│
├── features/
│   ├── auth/
│   ├── home/
│   ├── properties/
│   └── visits/
│
├── models/
├── services/
├── widgets/
│
├── app.dart
└── main.dart
```

## ⚙️ Instalação

### Pré-requisitos

- Flutter SDK instalado.
- Dart SDK.
- Android Studio ou Visual Studio Code.
- Git.
- Backend do Elo Dengue configurado e acessível.

### 1. Clone o repositório

```bash
git clone https://github.com/AgnaldoAlcantara/elo-flutter.git
```

### 2. Entre na pasta do projeto

```bash
cd elo-flutter
```

### 3. Instale as dependências

```bash
flutter pub get
```

### 4. Configure a URL da API

O aplicativo utiliza a variável de compilação `ELODENGUE_API_URL` para identificar o endereço do backend.

Execute informando a URL da sua API:

```bash
flutter run --dart-define=ELODENGUE_API_URL=https://SEU-SERVIDOR
```

Substitua `https://SEU-SERVIDOR` pelo endereço real do backend.

### 5. Execute o aplicativo

Também é possível executar pelo Android Studio ou Visual Studio Code, utilizando um dispositivo Android ou emulador.

## 📦 Gerar APK

Para gerar o aplicativo Android:

```bash
flutter build apk --release --dart-define=ELODENGUE_API_URL=https://SEU-SERVIDOR
```

O arquivo APK será gerado em:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## 🔄 Sincronização de dados

O Elo Dengue possui armazenamento local e serviços de sincronização.

Os registros de imóveis e visitas são armazenados localmente e enviados ao backend quando há conexão disponível.

O catálogo de ruas e bairros também possui sincronização com o servidor.

## 🎯 Objetivo do projeto

Contribuir para a modernização das atividades de campo dos agentes de combate às endemias, facilitando o registro, a organização e o acompanhamento das informações coletadas durante as visitas aos imóveis.

## 👨‍💻 Desenvolvedor

**Agnaldo Alcantara**
**Anderson SB*
---

**Elo Dengue — Tecnologia e informação a serviço da saúde pública.** 🦟
