import 'package:egrocery_plus/core/helpers/app_colors.dart';
import 'package:egrocery_plus/features/cart/cubit/cart_cubit.dart';
import 'package:egrocery_plus/features/cart/view/my_bag_screen.dart';
import 'package:egrocery_plus/features/home/cubit/home_cubit.dart';
import 'package:egrocery_plus/features/home/view/home_screen.dart';
import 'package:egrocery_plus/features/more/cubit/more_cubit.dart';
import 'package:egrocery_plus/features/more/view/more_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MailShellScreenState();
}

class _MailShellScreenState extends State<MainShellScreen> {
  int selectedIndex = 0;

  final List<Widget> screens = [
    // Home screen.
    BlocProvider(
      create: (context) => HomeCubit()..getCategories(),
      child: HomeScreen(isHomeScreen: true),
    ),
    // Categories screen.
    BlocProvider(
      create: (context) => HomeCubit()..getCategories(),
      child: HomeScreen(isHomeScreen: false),
    ),
    BlocProvider(
      create: (context) => CartCubit()..fetchUserCart(),
      child: MyBagScreen(),
    ),
    // More screen.
    BlocProvider(
      create: (context) => MoreCubit()..loadingUserData(),
      child: MoreScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // body: IndexedStack(index: selectedIndex, children: screens),
      body: screens[selectedIndex],
      bottomNavigationBar: NavigationBar(
        backgroundColor: AppColors.white,
        indicatorShape: RoundedRectangleBorder(borderRadius: .circular(100)),
        indicatorColor: AppColors.dailyplusGreen,
        selectedIndex: selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: '',
          ),

          NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view),
            label: '',
          ),

          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            selectedIcon: Icon(Icons.shopping_bag_outlined),
            label: '',
          ),

          NavigationDestination(
            icon: Icon(Icons.list),
            selectedIcon: Icon(Icons.list),
            label: '',
          ),
        ],
      ),
    );
  }
}
