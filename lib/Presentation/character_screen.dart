import 'package:breking_bad/Business_logic/cubit/character_cubit.dart';
import 'package:breking_bad/Business_logic/cubit/internet_cubit.dart';
import 'package:breking_bad/Business_logic/cubit/internet_state.dart';
import 'package:breking_bad/data/model/character.dart';
import 'package:breking_bad/widget/character_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_offline/flutter_offline.dart';

class CharacterScreen extends StatefulWidget {
  const CharacterScreen({super.key});
  @override
  State<CharacterScreen> createState() => _CharacterScreenState();
}

class _CharacterScreenState extends State<CharacterScreen> {
  late List<Character> allCharacters;
  late List<Character> searchedForCharacters;
  final _searchController = TextEditingController();

  bool isSearching = false;

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      cursorColor: Colors.blueGrey,
      decoration: const InputDecoration(
        hintText: "Find a character...",
        border: InputBorder.none,
        hintStyle: TextStyle(color: Colors.blueGrey, fontSize: 18),
      ),
      style: const TextStyle(color: Colors.blueGrey, fontSize: 18),
      onChanged: (searchedCharacter) {
        addSearchedForItemsToSearchList(searchedCharacter);
      },
    );
  }

  void addSearchedForItemsToSearchList(String searchedCharacter) {
    setState(() {
      searchedForCharacters = allCharacters
          .where(
            (character) => character.name.toLowerCase().startsWith(
              searchedCharacter.toLowerCase(),
            ),
          )
          .toList();
    });
  }

  void _startSearch() {
    ModalRoute.of(
      context,
    )!.addLocalHistoryEntry(LocalHistoryEntry(onRemove: _stopSearching));
    setState(() {
      isSearching = true;
    });
  }

  void _stopSearching() {
    setState(() {
      isSearching = false;
      _searchController.clear();
    });
  }

  List<Widget> _buildAppBarActions() {
    if (isSearching) {
      return [
        IconButton(
          icon: const Icon(Icons.clear, color: Colors.blueGrey),
          onPressed: () {
            _searchController.clear();
            addSearchedForItemsToSearchList('');
          },
        ),
      ];
    } else {
      return [
        IconButton(
          icon: const Icon(Icons.search, color: Colors.blueGrey),
          onPressed: _startSearch,
        ),
      ];
    }
  }

  @override
  void initState() {
    super.initState();
    BlocProvider.of<CharacterCubit>(context).getAllCharacters();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        title: isSearching
            ? _buildSearchField()
            : const Text(
                'Characters',
                style: TextStyle(fontSize: 25, color: Colors.black),
              ),
        centerTitle: true,
        leading: isSearching
            ? BackButton(color: Colors.blueGrey, onPressed: _stopSearching)
            : Container(),
        actions: _buildAppBarActions(),
      ),
      body: BlocBuilder<InternetCubit, InternetState>(
        builder: (context, state) {
          if (state is InternetLoading) {
            return ShowLodingIndecator();
          } else if (state is InternetConnected) {
            return buildBlooccWidget();     
          } else if (state is InternetDisconnected) {
            return buildNoConection();   
          } else {
            return const SizedBox.shrink();  
          }
        },
      ),
    );
  }

  Widget buildNoConection() {
    return Center(
      child: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.white,
        child: Lottie.asset(
          "assets/animations/No_Connection.json", // لوتي
          width: 150,
          height: 150,
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  Widget buildBlooccWidget() {
    return BlocBuilder<CharacterCubit, CharacterState>(
      builder: (context, state) {
        if (state is CharactersLoaded) {
          allCharacters = state.character;
          return buildLoadedListWidget(
            _searchController.text.isEmpty
                ? allCharacters
                : searchedForCharacters,
          );
        } else if (state is CharactersError) {
          return Center(child: Text("Error: ${state.message}"));
        } else {
          return ShowLodingIndecator();
        }
      },
    );
  }

  Widget ShowLodingIndecator() {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(child: CircularProgressIndicator(color: Colors.blue)),
    );
  }

  Widget buildLoadedListWidget(List<Character> characters) {
    if (characters.isEmpty) {
      // لو مفيش شخصيات متطابقة مع البحث
      return Scaffold(
        backgroundColor: Colors.white, // الخلفية بيضاء
        body: Center(
          child: Lottie.asset(
            "assets/animations/no_data.json",
            width: 300,
            height: 300,
            fit: BoxFit.contain,
          ),
        ),
      );

      // const SizedBox(height: 10),
      // const Text(
      //   "No results found",
      //   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    } else {
      return Container(
        color: Colors.white,
        child: buildCharactersList(characters),
      );
    }
  }

  Widget buildCharactersList(List<Character> characters) {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 3 / 3,
      ),
      itemCount: characters.length,
      itemBuilder: (txt, index) {
        return CharacterCard(character: characters[index]);
      },
    );
  }
}
