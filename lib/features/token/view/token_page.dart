import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jarkly/core/common_widgets/circuler_progress_indigator.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';
import 'package:jarkly/core/constants/app_color.dart';
import 'package:jarkly/features/home/view/componants/filter_sort_search.dart';
import 'package:jarkly/features/home/view/componants/outline_button.dart';
import 'package:jarkly/features/token/view/componants/token_notification_container.dart';
import 'package:jarkly/routes.dart';
import '../viewmodels/token_controller.dart';



class TokenPage extends StatelessWidget {
    TokenPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TokenController controller = Get.find<TokenController>();
    return Center(
      child: Column(
        children: [
          /// filter sort and search icons...................
          FilterSortSearch(
            filterOnTap: ()=> Get.toNamed(Routes.token_filter_screen),
            sortOnTap: ()=> controller.openSortSheet(),
            searchOnTap: ()=>Get.toNamed(Routes.token_searchToken_screen),
          ),
          ResponsiveSizedBox(height: 10,),

          // list button ..................
          Expanded(
            child: Stack(
              children: [
                Obx(() {

                  if (controller.isLoading.value) {
                    return Center(
                      child: AppCircularProgressIndigator(color: AppColors.myTealCyan,),
                    );
                  }

                  if (controller.tokenList.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text("No Tokens Found"),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 100),
                            child: ElevatedButton(onPressed: ()=>controller.callToLoadTokenList(), child: ResponsiveText("Retry", fontSize: 13,color: AppColors.myWhite,)),
                          )
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    controller: controller.scrollController,
                    itemCount: controller.tokenList.length + (controller.isFetchingMore.value ? 1 : 0),
                    itemBuilder: (context, index) {

                      if(index == controller.tokenList.length){
                        return Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(child: AppCircularProgressIndigator(color: AppColors.myTealCyan,),),
                        );
                      }
                      final token = controller.tokenList[index];

                      return TokenNotificationContainer(
                        isShow:  false,
                        onTap: () {
                          Get.toNamed(Routes.token_showToken_screen,arguments: {
                            "tokenId" : token.id
                          },);
                        },
                        tokenListModel: token,
                      );
                    },
                  );

                }),
                //  new token generate
                Positioned(
                  bottom: 25,
                  right: 25,
                  child: MyIconButton(icon: CupertinoIcons.plus,iconSize: 22,boxShape: BoxShape.circle,bgColor: AppColors.myTealCyan,
                    iconColor: AppColors.myWhite,isBorderHide: true,paddingAll: 15, onTap: ()=>controller.openNewToken())
                ),
              ],
            ),
          ),
          ResponsiveSizedBox(height: 90,),
        ],
      ),
    );
  }
}

