
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class ManageProfileController extends GetxController{
  final TextEditingController companyNameController = TextEditingController();
  final TextEditingController websiteController = TextEditingController();
  final TextEditingController emailAddressController = TextEditingController();

  final TextEditingController taxationTypeController = TextEditingController();
  final TextEditingController gstInController = TextEditingController();
  final TextEditingController serviceTaxController = TextEditingController();

  final TextEditingController countryController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController currencyController = TextEditingController();

  @override
  void onClose() {
    print("delete profile manage controller ");
    companyNameController.dispose();
    websiteController.dispose();
    emailAddressController.dispose();
    taxationTypeController.dispose();
    gstInController.dispose();
    serviceTaxController.dispose();
    countryController.dispose();
    stateController.dispose();
    cityController.dispose();
    addressController.dispose();
    currencyController.dispose();
    super.onClose();
  }

}