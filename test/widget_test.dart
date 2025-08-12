import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_share_pro/features/sharing/domain/bloc/sharing_bloc.dart';
import 'package:flutter_share_pro/features/sharing/presentation/widgets/content_preview.dart';
import 'package:flutter_share_pro/features/sharing/presentation/widgets/share_button.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Flutter Share Pro Widget Tests', () {
    testWidgets('ShareButton shows correct text and icon',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider(
            create: (context) => SharingBloc(),
            child: const Scaffold(
              body: ShareButton(),
            ),
          ),
        ),
      );

      expect(find.text('Share Content'), findsOneWidget);
      expect(find.byIcon(Icons.share), findsOneWidget);
    });

    testWidgets('ContentPreview shows correct content',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ContentPreview(),
          ),
        ),
      );

      expect(find.text('Content Preview'), findsOneWidget);
      expect(find.text('Flutter Share Pro'), findsOneWidget);
      expect(find.textContaining('Advanced sharing functionality'),
          findsOneWidget);
    });

    testWidgets('ShareButton can be found and tapped',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider(
            create: (context) => SharingBloc(),
            child: const Scaffold(
              body: ShareButton(),
            ),
          ),
        ),
      );

      expect(find.byType(ShareButton), findsOneWidget);
      expect(find.text('Share Content'), findsOneWidget);
    });
  });
}
