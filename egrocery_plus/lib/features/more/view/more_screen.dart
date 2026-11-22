import 'package:dio/dio.dart';
import 'package:egrocery_plus/core/helpers/api_helper.dart';
import 'package:egrocery_plus/core/helpers/app_colors.dart';
import 'package:egrocery_plus/core/helpers/hive_helper.dart';
import 'package:egrocery_plus/core/widgets/app_bar.dart';
import 'package:egrocery_plus/features/more/constants/more_tabs_components.dart';
import 'package:egrocery_plus/features/more/model/user_model.dart';
import 'package:egrocery_plus/features/edit_profile/view/edit_profile.dart';
import 'package:egrocery_plus/features/more/view/address.dart';
import 'package:egrocery_plus/features/orders/view/orders_screen.dart';
import 'package:flutter/material.dart';

class MoreScreen extends StatefulWidget {
  const MoreScreen({super.key});

  @override
  State<StatefulWidget> createState() => _MoreScreen();
}

class _MoreScreen extends State<StatefulWidget> {
  UserModel? userModel;
  bool isLoading = true;

  void fetchUserData() async {
    try {
      HiveHelper.storeEmail('jane@example.com');
      HiveHelper.storePassword('password');
      print("===================================");
      print(await HiveHelper.getEmail());
      print(await HiveHelper.getPassword());

      print(HiveHelper.userEmail);
      print(HiveHelper.userPassword);
      print("===================================");

      Response response = await ApiHelper.userLogin(
        email: HiveHelper.userEmail.trim(),
        password: HiveHelper.userPassword,
      );

      print("===================================");
      print(response.data);
      // print(userModel);
      print("===================================");

      userModel = UserModel.fromJson(
        Map<String, dynamic>.from(response.data['data']['user']),
      );
      userModel?.password = HiveHelper.userPassword;

      isLoading = false;
    } catch (e) {
      isLoading = false;
      print("===================================");
      print(e);
      print("===================================");
    }

    setState(() {});
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchUserData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: makeAppBar(label: "More"),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 20.0,
                    horizontal: 10,
                  ),
                  child: Row(
                    spacing: 20,
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundImage: NetworkImage(
                          "https://t4.ftcdn.net/jpg/09/61/69/75/360_F_961697523_EFd1m8P4tdcwB0TYvlQAagqKR1xHSuwk.jpg",
                          //TODO: userModel?.image ?? "",
                        ),
                      ),
                      Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            "${userModel?.name}",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: .bold,
                              color: AppColors.blackNormal,
                            ),
                          ),
                          Text(
                            "${userModel?.email}",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: .w400,
                              color: AppColors.blackNormal,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                ListView.separated(
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => Divider(),
                  itemBuilder: (context, index) => GestureDetector(
                    onTap: () {
                      switch (MoreTabComponents.tabScreens[index]) {
                        case EditProfile:
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) =>
                                  EditProfile(userModel: userModel!),
                            ),
                          );
                          break;
                        case MyAddressses:
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => MyAddressses(),
                            ),
                          );
                          break;
                        case OrdersScreen:
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => OrdersScreen(),
                            ),
                          );
                          break;
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 10.0,
                        horizontal: 15,
                      ),
                      child: Row(
                        spacing: 20,
                        children: [
                          Icon(
                            MoreTabComponents.tabsIcons[index],
                            color: MoreTabComponents.iconsColors[index],
                            size: 30,
                          ),
                          Text(
                            MoreTabComponents.tabsLabels[index],
                            style: TextStyle(
                              fontSize: 20,
                              color: AppColors.blackNormal,
                              fontWeight: .bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  itemCount: MoreTabComponents.tabsNumber,
                ),
              ],
            ),
    );
  }
}
