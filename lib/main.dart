import 'package:breking_bad/Business_logic/cubit/internet_cubit.dart';
import 'package:breking_bad/app_route.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => InternetCubit(Connectivity())),
      ],
      child: RickApp(approuter: AppRouter()),
    ),
  );
}

class RickApp extends StatelessWidget {
  const RickApp({super.key, required this.approuter});
  final AppRouter approuter;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateRoute: approuter.generateRoute,
    );
  }
}
