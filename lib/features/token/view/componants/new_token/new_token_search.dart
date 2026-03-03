import 'package:flutter/material.dart';
import 'package:jarkly/core/constants/app_color.dart';


class NewTokenSearch extends StatelessWidget {
  final LayerLink layerLink;
  final TextEditingController searchController;
  final ValueChanged<String> onChange;
  final Widget child;
  const NewTokenSearch({super.key, required this.layerLink, required this.searchController, required this.onChange, required this.child});

  @override
  Widget build(BuildContext context) {
    return CompositedTransformFollower(
      link: layerLink,
      offset: const Offset(0, 45),
      showWhenUnlinked: false,
      child: Material(
        elevation: 2,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: MediaQuery.of(context).size.width - 40,
          constraints: const BoxConstraints(maxHeight: 300),
          decoration: BoxDecoration(
            color: AppColors.myWhite,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // SEARCH
              Padding(
                padding: const EdgeInsets.all(10),
                child:TextField(
                  controller: searchController,
                  cursorColor: AppColors.myCancelButtonColor,
                  style: TextStyle(fontSize: 13,fontWeight: FontWeight.w500),
                  decoration:  InputDecoration(
                    hintText: "Search...",
                    hintStyle: TextStyle(fontSize: 13,fontWeight: FontWeight.w500),
                    isDense: true,
                    border: UnderlineInputBorder(), // default underline
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: AppColors.myLightGrey, //  underline color
                        width: 1,
                      ),
                    ), // normal state
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: AppColors.myLightGrey, //  underline color
                        width: 1,
                      ),
                    ), // focused state
                  ),
                  onChanged: onChange,
                ),
              ),

              // LIST
              Expanded(
                child: child,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
