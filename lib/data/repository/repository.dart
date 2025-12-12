import 'package:breking_bad/data/model/character.dart';
import 'package:breking_bad/data/server/api.dart';

class CharactersRepository {
  final CharacterApi characterApi;
  CharactersRepository(this.characterApi);

  Future<List<Character>> getAllCharacters() async {
    final characters = await characterApi.getAllCharacters();
    return characters
        .map((character) => Character.fromJson(character))
        .toList();
  }
}

