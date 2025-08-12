import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_share_pro/features/sharing/domain/bloc/sharing_bloc.dart';
import 'package:flutter_share_pro/features/sharing/domain/bloc/sharing_event.dart';

class ShareButton extends StatelessWidget {
  const ShareButton({super.key});

  @override
  Widget build(BuildContext context) => ElevatedButton.icon(
        onPressed: () {
          context.read<SharingBloc>().add(
                const ShareContent(
                  content: 'Check out Flutter Share Pro - Advanced sharing '
                      'functionality with custom share sheets and content '
                      'preview!',
                  subject: 'Flutter Share Pro',
                ),
              );
        },
        icon: const Icon(Icons.share),
        label: const Text('Share Content'),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          textStyle: const TextStyle(fontSize: 16),
        ),
      );
}
