import 'package:equatable/equatable.dart';

abstract class SharingState extends Equatable {
  const SharingState();

  @override
  List<Object?> get props => [];
}

class SharingInitial extends SharingState {
  const SharingInitial();
}

class SharingLoading extends SharingState {
  const SharingLoading();
}

class SharingSuccess extends SharingState {
  const SharingSuccess();
}

class SharingError extends SharingState {
  final String message;

  const SharingError(this.message);

  @override
  List<Object?> get props => [message];
}
