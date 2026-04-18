# Mota's Barbearia 💈

App Flutter MVP premium para gestão e agendamento de barbearia.

## Tecnologias

- **Flutter** + Material 3
- **Riverpod** (gerenciamento de estado)
- **GoRouter** (navegação)
- **Google Fonts** (Playfair Display + Montserrat + Inter)
- **Flutter Animate** (animações sutis)
- Dados mockados (sem backend)

## Perfis

| Perfil        | Acesso                                      |
|---------------|---------------------------------------------|
| Cliente       | Home, Agendamento, Histórico, Perfil        |
| Barbeiro      | Agenda do dia, Horários, Perfil             |
| Administrador | Dashboard, Barbeiros, Serviços, Relatórios  |

## Setup

### 1. Clonar / abrir o projeto

O projeto já está configurado. Basta rodar:

```bash
flutter pub get
flutter run
```

> **Nota:** Como o projeto não foi criado com `flutter create`, se for a primeira vez rodando, execute:
> ```bash
> flutter create . --org com.motas --project-name motas_barbearia
> ```
> Isso gera as pastas `android/`, `ios/` etc. Depois os arquivos `lib/` já existentes serão mantidos.

### 2. Logo

Coloque o arquivo da logo em:
```
assets/images/logo.png
```

A logo aparecerá automaticamente na splash, login e topo da home.

## Estrutura do projeto

```
lib/
├── main.dart
├── core/
│   ├── constants/        # Cores, tipografia, constantes
│   ├── theme/            # AppTheme (dark, Material 3)
│   ├── router/           # GoRouter + rotas
│   └── utils/            # Formatadores de data/moeda
├── data/
│   ├── models/           # UserModel, ServiceModel, AppointmentModel...
│   ├── datasources/mock/ # MockData (dados mockados)
│   └── repositories/
│       ├── interfaces/   # Contratos (IAuthRepository...)
│       └── mock/         # Implementações mock
├── domain/
│   └── providers/        # Providers Riverpod
└── presentation/
    ├── common/widgets/   # AppButton, AppCard, AppShell, BarberAvatar...
    ├── auth/             # Splash, Login, ProfileSelection
    ├── client/           # Home, Booking, Appointments, Profile
    ├── barber/           # Home, Schedule, Profile
    └── admin/            # Dashboard, Barbers, Services, Reports
```

## Serviços e preços

| Serviço       | Preço   | Duração |
|---------------|---------|---------|
| Corte         | R$ 50   | 45 min  |
| Selagem       | R$ 70   | 60 min  |
| Barba         | R$ 45   | 30 min  |
| Corte & Barba | R$ 90   | 75 min  |
| Sobrancelha   | R$ 15   | 15 min  |
| Hidratação    | R$ 40   | 30 min  |
