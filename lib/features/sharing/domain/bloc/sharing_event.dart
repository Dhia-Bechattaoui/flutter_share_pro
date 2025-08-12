import 'package:equatable/equatable.dart';

abstract class SharingEvent extends Equatable {
  const SharingEvent();

  @override
  List<Object?> get props => [];
}

class ShareContent extends SharingEvent {
  final String content;
  final String? title;
  final String? subject;

  const ShareContent({
    required this.content,
    this.title,
    this.subject,
  });

  @override
  List<Object?> get props => [content, title, subject];
}

class ShareImage extends SharingEvent {
  final String imagePath;
  final String? text;

  const ShareImage({
    required this.imagePath,
    this.text,
  });

  @override
  List<Object?> get props => [imagePath, text];
}

class ShareFile extends SharingEvent {
  final String filePath;
  final String? text;

  const ShareFile({
    required this.filePath,
    this.text,
  });

  @override
  List<Object?> get props => [filePath, text];
}
