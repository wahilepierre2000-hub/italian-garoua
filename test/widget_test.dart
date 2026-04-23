// Test widget simple pour ton application Italiano Garoua

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// On importe directement depuis le dossier lib (sans nom de package)
import '../lib/main.dart';        // ← Cette ligne est plus fiable

void main() {
  testWidgets('Home screen loads correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Vérifications de base
    expect(find.text('Italiano Garoua'), findsOneWidget);

    expect(find.textContaining('Bienvenue'), findsOneWidget);
    expect(find.textContaining("apprendre l'italien"), findsOneWidget);

    expect(find.text('Accueil'), findsOneWidget);
    expect(find.text('Nos cours'), findsOneWidget);
    expect(find.text('Tarifs'), findsOneWidget);

    expect(find.textContaining('voyager en Italie'), findsOneWidget);
  });
}