# Find My Car

**English** | [Português](#português)

---

## About the Project

Find My Car is a Flutter mobile application designed to help drivers remember where they parked their vehicle. Never get lost in a parking lot again! This project demonstrates the integration of geolocation services, local data persistence, and third-party map navigation in Flutter.

### Key Learning Topics

This project was developed to study and practice:

- **Geolocation Services** - Using the `geolocator` package for GPS coordinates
- **Local Data Persistence** - Storing data locally with `SharedPreferences`
- **External URL Integration** - Launching Google Maps using `url_launcher`
- **Permission Handling** - Managing platform-specific location permissions
- **Stateful Widget Architecture** - Complex state management in Flutter
- **Modern UI/UX Design** - Material 3 design with animations and feedback

### Main Features

- **Save Location**: Capture your car's GPS coordinates with a single tap
- **View on Maps**: Open Google Maps to navigate back to your parked car
- **Persistent Storage**: Your car's location is saved locally and persists across app sessions
- **Smart Permissions**: Automatically requests and handles location permissions
- **Beautiful UI**: Animated interface with visual feedback and status messages
- **Cross-Platform**: Works on Android, iOS, Linux, macOS, and Windows

---

## Getting Started

### Prerequisites

- Flutter SDK (version 3.11.1 or later)
- Dart SDK
- A mobile device or emulator

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd find_my_car
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

### Platform-Specific Configuration

#### Android
No additional configuration is required. The app will request location permissions at runtime.

#### iOS
No additional configuration is required. The app will request location permissions at runtime.

#### Linux, macOS, Windows
The app requires appropriate geolocation services to be available on the system.

---

## Dependencies

- **flutter**: Core Flutter framework
- **geolocator**: ^9.0.2 - For GPS location services
- **shared_preferences**: ^2.2.2 - For local data storage
- **url_launcher**: ^6.1.11 - For opening Google Maps
- **cupertino_icons**: ^1.0.8 - iOS-style icons

---

## Project Structure

```
lib/
├── main.dart          # App entry point and system configuration
└── app.dart           # Main app widget and home page implementation
```

---

## How It Works

1. **Save Location**: User taps "Save Car Location" → App requests permission → Gets GPS coordinates → Stores in local storage
2. **View Location**: User taps "Open on Maps" → App retrieves saved coordinates → Opens Google Maps with the location

---

## Learning Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Geolocator Package](https://pub.dev/packages/geolocator)
- [SharedPreferences Package](https://pub.dev/packages/shared_preferences)
- [URL Launcher Package](https://pub.dev/packages/url_launcher)

---

---

## Português

# Encontre Meu Carro

---

## Sobre o Projeto

Encontre Meu Carro é uma aplicação móvel Flutter desenvolvida para ajudar motoristas a lembrar onde estacionaram seu veículo. Nunca mais se perca em um estacionamento! Este projeto demonstra a integração de serviços de geolocalização, persistência de dados local e navegação em mapas de terceiros no Flutter.

### Tópicos Principais de Aprendizado

Este projeto foi desenvolvido para estudar e praticar:

- **Serviços de Geolocalização** - Usando o pacote `geolocator` para coordenadas GPS
- **Persistência de Dados Local** - Armazenamento com `SharedPreferences`
- **Integração com URLs Externos** - Abrindo Google Maps com `url_launcher`
- **Manipulação de Permissões** - Gerenciamento de permissões específicas da plataforma
- **Arquitetura Stateful Widget** - Gerenciamento complexo de estado no Flutter
- **Design UI/UX Moderno** - Design Material 3 com animações e feedback visual

### Principais Funcionalidades

- **Salvar Localização**: Capture as coordenadas GPS do seu carro com um toque
- **Visualizar no Mapa**: Abra Google Maps para navegar de volta ao seu carro estacionado
- **Armazenamento Persistente**: A localização do seu carro é salva localmente e persiste entre sessões
- **Permissões Inteligentes**: Solicita e manipula automaticamente as permissões de localização
- **Interface Bonita**: Interface animada com feedback visual e mensagens de status
- **Multiplataforma**: Funciona em Android, iOS, Linux, macOS e Windows

---

## Como Começar

### Pré-requisitos

- Flutter SDK (versão 3.11.1 ou posterior)
- Dart SDK
- Um dispositivo móvel ou emulador

### Instalação

1. Clone o repositório:
```bash
git clone <repository-url>
cd find_my_car
```

2. Instale as dependências:
```bash
flutter pub get
```

3. Execute a aplicação:
```bash
flutter run
```

### Configuração Específica da Plataforma

#### Android
Nenhuma configuração adicional é necessária. O app solicitará permissões de localização em tempo de execução.

#### iOS
Nenhuma configuração adicional é necessária. O app solicitará permissões de localização em tempo de execução.

#### Linux, macOS, Windows
O app requer que serviços de geolocalização apropriados estejam disponíveis no sistema.

---

## Dependências

- **flutter**: Framework Flutter principal
- **geolocator**: ^9.0.2 - Para serviços de localização GPS
- **shared_preferences**: ^2.2.2 - Para armazenamento de dados local
- **url_launcher**: ^6.1.11 - Para abrir Google Maps
- **cupertino_icons**: ^1.0.8 - Ícones estilo iOS

---

## Estrutura do Projeto

```
lib/
├── main.dart          # Ponto de entrada da app e configuração do sistema
└── app.dart           # Widget principal da app e implementação da home page
```

---

## Como Funciona

1. **Salvar Localização**: Usuário toca "Salvar Localização do Carro" → App solicita permissão → Obtém coordenadas GPS → Armazena no banco local
2. **Visualizar Localização**: Usuário toca "Abrir no Mapa" → App recupera coordenadas salvas → Abre Google Maps com a localização

---

## Recursos de Aprendizado

- [Documentação Flutter](https://docs.flutter.dev/)
- [Pacote Geolocator](https://pub.dev/packages/geolocator)
- [Pacote SharedPreferences](https://pub.dev/packages/shared_preferences)
- [Pacote URL Launcher](https://pub.dev/packages/url_launcher)
