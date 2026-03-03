import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jarkly/features/token/view/componants/new_token_input.dart';
import 'package:jarkly/routes.dart';

class SearchToken extends StatefulWidget {
 const SearchToken({super.key});

  @override
  State<SearchToken> createState() => _SearchTokenState();
}

class _SearchTokenState extends State<SearchToken> {
  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: BackButton(),
      title: NewTokenInput(
        hint: "Search TokenBy Number",
        controller: searchController,
        onSubmit: (value) {
          if(value.isEmpty) return;
          Get.toNamed(Routes.token_showToken_screen, arguments: {"tokenNumber": value},);
        },
      ),
    );
  }
}

