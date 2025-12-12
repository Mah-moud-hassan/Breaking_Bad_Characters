// lib/core/app_router.dart
import 'package:breking_bad/Business_logic/cubit/character_cubit.dart';
import 'package:breking_bad/Presentation/characterDetailsScreen.dart';
import 'package:breking_bad/Presentation/character_screen.dart';
import 'package:breking_bad/constant/String.dart';
import 'package:breking_bad/data/model/character.dart';
import 'package:breking_bad/data/repository/repository.dart';
import 'package:breking_bad/data/server/api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRouter {
  late CharactersRepository charactersRepository;
  late CharacterCubit charactersCupit;

  AppRouter() {
    charactersRepository = CharactersRepository(CharacterApi());
    charactersCupit = CharacterCubit(charactersRepository);
  }

  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case characterScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (BuildContext context) => charactersCupit,
            child: CharacterScreen(),
          ),
        );
      case characterDetailsScreen:
        final character = settings.arguments as Character;
        return PageRouteBuilder(
          pageBuilder: (_, __, ___) =>
              CharacterDetailsScreen(character: character),
          transitionDuration: const Duration(milliseconds: 800),
        );
    }
  }
}
