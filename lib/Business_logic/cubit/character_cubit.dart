import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:breking_bad/data/model/character.dart';
import 'package:breking_bad/data/repository/repository.dart';
// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';

part 'character_state.dart';

class CharacterCubit extends Cubit<CharacterState> {
  final CharactersRepository characterRepository;
  List<Character> character = [];
  CharacterCubit(this.characterRepository) : super(CharacterInitial());
  void getAllCharacters() {
    characterRepository
        .getAllCharacters()
        .then((character) {
          emit(CharactersLoaded(character));
          this.character = character;
        })
        .catchError((error) {
          emit(CharactersError(error.toString()));
        });
  }
}
  // List<Character> getAllCharacters() {
  //   characterRepository.getAllCharacters().then((character) {
  //     emit(CharactersLoaded(character));
  //     this.character = character;
  //   });
  //   return character;
  // }

