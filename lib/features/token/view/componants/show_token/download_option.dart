import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:jarkly/core/common_widgets/image_sources.dart';
import 'package:jarkly/core/constants/app_color.dart';
import 'package:jarkly/features/authentication/view/auth_widget/auth_help_style.dart';
import 'package:jarkly/features/token/viewmodels/show_token/download_attachment_controller.dart';


class DownloadOption extends StatelessWidget {
  final List<String> imageList;
  DownloadOption({super.key, required this.imageList});
  final controller = Get.put<DownLoadAttachmentController>(DownLoadAttachmentController());

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      child: Column(
        children: [
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 1,
              ),
              itemCount: imageList.length,
              itemBuilder: (context, index) {
                return Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: AppDocumentPreview(
                        path: imageList[index],
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                      ),
                    ),
                    /// SINGLE DOWNLOAD ICON
                    Positioned(
                      bottom: 6,
                      right: 6,
                      child: Material(
                        color: AppColors.myWhite.withAlpha(80),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(6),
                          onTap: ()=>controller.downloadFile(imageList[index]),
                          child: const Padding(
                            padding: EdgeInsets.all(6),
                            child: Icon(
                              Icons.file_download,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          // 🔹 DOWNLOAD ALL BUTTON
          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: const EdgeInsets.only(top: 10),
              child: MyTextButtonWithIcon(
                name: "Download All",
                onTap: ()=>controller.downloadAll(imageList),
                icon: Icons.file_download,
                color: AppColors.myTealCyan,
                sizeBoxWithButton: 5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}