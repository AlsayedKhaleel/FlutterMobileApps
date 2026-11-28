import 'package:egrocery_plus/core/const/const_values.dart';
import 'package:egrocery_plus/core/helpers/app_colors.dart';
import 'package:egrocery_plus/core/widgets/app_bar.dart';
import 'package:egrocery_plus/core/widgets/blural_background.dart';
import 'package:egrocery_plus/features/auth/view/enter_email.dart';
import 'package:egrocery_plus/features/more/constants/more_tabs_components.dart';
import 'package:egrocery_plus/features/more/cubit/more_cubit.dart';
import 'package:egrocery_plus/features/edit_profile/view/edit_profile.dart';
import 'package:egrocery_plus/features/my_address/cubit/address_cubit.dart';
import 'package:egrocery_plus/features/my_address/view/address_screen.dart';
import 'package:egrocery_plus/features/more/view/tabs_placeholders.dart';
import 'package:egrocery_plus/features/orders/cubit/orders_cubit.dart';
import 'package:egrocery_plus/features/orders/view/orders_screen.dart';
import 'package:egrocery_plus/features/wishlist/cubit/wishlist_cubit.dart';
import 'package:egrocery_plus/features/wishlist/view/wishlist_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

class MoreScreen extends StatelessWidget {
  MoreScreen({super.key});
  List<MoreTabComponents> screenTabs = List.generate(
    MoreTabComponents.tabsNumber,
    (index) => MoreTabComponents(index),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: makeAppBar(label: "More"),
      body: makeBluralBackground(
        child: BlocBuilder<MoreCubit, MoreState>(
          builder: (context, state) {
            if (state is UserDataLoadedSuccessfulState) {
              final userModel = state.userModel;

              return Column(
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
                            userModel.image ?? ConstValues.defaultUserImageUrl,
                          ),
                        ),
                        Column(
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              "${userModel.name}",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: .bold,
                                color: AppColors.blackNormal,
                              ),
                            ),
                            Text(
                              "${userModel.email}",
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
                    itemBuilder: (context, index) => InkWell(
                      onTap: () async {
                        switch (screenTabs[index].tabScreen) {
                          case EditProfile:
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) =>
                                    EditProfile(userModel: userModel),
                              ),
                            );
                            break;
                          case MyAddressses:
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => BlocProvider(
                                  create: (context) =>
                                      AddressCubit()..loadLocations(),
                                  child: MyAddressses(),
                                ),
                              ),
                            );
                            break;
                          case OrdersScreen:
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => BlocProvider(
                                  create: (context) =>
                                      OrdersCubit()..fetchOrders(),
                                  child: OrdersScreen(),
                                ),
                              ),
                            );
                            break;
                          case WishlistScreen:
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => BlocProvider(
                                  create: (context) =>
                                      WishlistCubit()..fetchWishlist(),
                                  child: WishlistScreen(),
                                ),
                              ),
                            );
                            break;
                          case LogOutScreen:
                            Navigator.of(context).pushAndRemoveUntil(
                              MaterialPageRoute(
                                builder: (context) => MailSignInScreen(),
                              ),
                              (Route route) => false,
                            );
                            break;

                          case MailToUs:
                            await launchUrl(
                              Uri.parse(
                                "mailto:${ConstValues.emailSupport}?subject=SELECT A SUBJECT&body=WRITE DOWN YOUR ISSUE(S) HERE.",
                              ),
                            );
                            break;
                          default:
                            print("==========================");
                            print("NULL SCREENS");
                            print("==========================");
                            break;
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 10.0,
                          horizontal: 15,
                        ),
                        child: Container(
                          width: double.infinity,
                          child: Row(
                            spacing: 20,
                            children: [
                              Icon(
                                screenTabs[index].tabIcon,
                                color: screenTabs[index].iconColor,
                                size: 30,
                              ),
                              Text(
                                screenTabs[index].tabLabel ?? "",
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
                    ),
                    itemCount: MoreTabComponents.tabsNumber,
                  ),
                ],
              );
            }

            if (state is UserDataErrorState) {
              return Center(child: Text(state.errorMessage));
            }

            return Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
