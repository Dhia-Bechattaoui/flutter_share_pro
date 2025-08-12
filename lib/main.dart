import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_share_pro/app/app.dart';
import 'package:flutter_share_pro/core/bloc_observer.dart';

void main() {
  Bloc.observer = AppBlocObserver();
  runApp(const FlutterShareProApp());
}
