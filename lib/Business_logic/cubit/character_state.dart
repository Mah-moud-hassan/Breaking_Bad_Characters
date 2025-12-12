part of 'character_cubit.dart';

@immutable
sealed class CharacterState {}

final class CharacterInitial extends CharacterState {}

final class CharactersLoaded extends CharacterInitial {
  late List<Character> character;

  CharactersLoaded(this.character);
}

class CharactersError extends CharacterState {
  final String message;
  CharactersError(this.message);
}
