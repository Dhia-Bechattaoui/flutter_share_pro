import 'package:flutter_share_pro/features/sharing/domain/bloc/sharing_bloc.dart';
import 'package:flutter_share_pro/features/sharing/domain/bloc/sharing_event.dart';
import 'package:flutter_share_pro/features/sharing/domain/bloc/sharing_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('SharingBloc', () {
    late SharingBloc sharingBloc;

    setUp(() {
      sharingBloc = SharingBloc();
    });

    tearDown(() {
      sharingBloc.close();
    });

    test('initial state is SharingInitial', () {
      expect(sharingBloc.state, const SharingInitial());
    });

    test('can add ShareContent event', () {
      expect(() {
        sharingBloc.add(
          const ShareContent(
            content: 'Test content',
            subject: 'Test subject',
          ),
        );
      }, returnsNormally);
    });

    test('can add ShareImage event', () {
      expect(() {
        sharingBloc.add(
          const ShareImage(
            imagePath: '/test/image.jpg',
            text: 'Test image',
          ),
        );
      }, returnsNormally);
    });

    test('can add ShareFile event', () {
      expect(() {
        sharingBloc.add(
          const ShareFile(
            filePath: '/test/file.pdf',
            text: 'Test file',
          ),
        );
      }, returnsNormally);
    });
  });
}
