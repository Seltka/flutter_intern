# LingoBreeze - Language Learning App

A Flutter application with smooth animations for language learning onboarding and language selection.

## Features

- Beautiful onboarding screen with 5 animated pages
- Smooth page transitions with parallax effects
- Interactive language selection screen
- Staggered animations for text elements
- Micro-interactions on buttons and cards
- Responsive design for all screen sizes

## Animations Implemented

### 1. Onboarding Screen Animations
- **Staggered Text Animations**: Title, subtitle, and brand text fade and slide in sequence
- **Page Transition Animation**: Smooth horizontal swiping with custom curve
- **Button Entrance Animation**: "Let's Get Started" button slides up on last page
- **Page Indicator Animation**: Active dot scales with elastic effect

### 2. Language Selection Screen Animations
- **Card Selection Animation**: Language cards scale and change border color when selected
- **Title Entrance Animation**: Screen title fades and slides in
- **Button State Animation**: Continue button animates between enabled/disabled states
- **Loading Animation**: Circular progress indicator with custom styling

### 3. Cross-Screen Animations
- **Scale Transition**: Between onboarding and language screens
- **Shared Element**: Consistent design language throughout

## How to Run

### Prerequisites
- Flutter SDK (version 3.0.0 or higher)
- Dart SDK
- Android Studio or VS Code with Flutter extension

### Steps
1. Clone the repository
2. Navigate to project directory
3. Install dependencies:
   ```bash
   flutter pub get