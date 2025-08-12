import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_share_pro/core/services/custom_sharing_service.dart';
import 'package:flutter_share_pro/features/sharing/domain/bloc/sharing_event.dart';
import 'package:flutter_share_pro/features/sharing/domain/bloc/sharing_state.dart';

class SharingBloc extends Bloc<SharingEvent, SharingState> {
  SharingBloc() : super(const SharingInitial()) {
    on<ShareContent>(_onShareContent);
    on<ShareImage>(_onShareImage);
    on<ShareFile>(_onShareFile);
  }

  Future<void> _onShareContent(
    ShareContent event,
    Emitter<SharingState> emit,
  ) async {
    try {
      emit(const SharingLoading());

      final success = await CustomSharingService.shareText(
        text: event.content,
        subject: event.subject,
        title: event.subject,
      );

      if (success) {
        emit(const SharingSuccess());
      } else {
        emit(const SharingError('Sharing failed'));
      }
    } catch (e) {
      emit(SharingError(e.toString()));
    }
  }

  Future<void> _onShareImage(
    ShareImage event,
    Emitter<SharingState> emit,
  ) async {
    try {
      emit(const SharingLoading());

      final success = await CustomSharingService.shareImage(
        imagePath: event.imagePath,
        text: event.text,
        subject: event.text,
      );

      if (success) {
        emit(const SharingSuccess());
      } else {
        emit(const SharingError('Image sharing failed'));
      }
    } catch (e) {
      emit(SharingError(e.toString()));
    }
  }

  Future<void> _onShareFile(
    ShareFile event,
    Emitter<SharingState> emit,
  ) async {
    try {
      emit(const SharingLoading());

      final success = await CustomSharingService.shareFile(
        filePath: event.filePath,
        text: event.text,
        subject: event.text,
      );

      if (success) {
        emit(const SharingSuccess());
      } else {
        emit(const SharingError('File sharing failed'));
      }
    } catch (e) {
      emit(SharingError(e.toString()));
    }
  }
}
