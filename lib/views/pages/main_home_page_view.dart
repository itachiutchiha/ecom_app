import 'package:ecommerce_app/views/pages/mybag_page_view.dart';
import 'package:ecommerce_app/views/pages/favorites_page_view.dart';
import 'package:ecommerce_app/views/pages/home_page_view.dart';
import 'package:ecommerce_app/views/pages/log_out_page.dart';
import 'package:ecommerce_app/views/pages/order_page_view.dart';
import 'package:ecommerce_app/views/pages/test_screen.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class MainHomePageView extends StatelessWidget {
  const MainHomePageView({super.key});

  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      backgroundColor: Color(0xFFF9F9F9),
      // margin: EdgeInsets.only(bottom: 5),
      tabs: [
        PersistentTabConfig(
          screen: HomePageView(),
          item: ItemConfig(
            icon: Icon(Icons.home),
            inactiveIcon: Icon(Icons.home_outlined),
            title: "Home",
            activeForegroundColor: Color(0xFFDB3022),
          ),
        ),
        PersistentTabConfig(
          screen: OrderPageView(),
          item: ItemConfig(
            icon: Icon(Icons.shopping_cart),
            inactiveIcon: Icon(Icons.shopping_cart_outlined),
            title: "Shop",
            activeForegroundColor: Color(0xFFDB3022),
          ),
        ),
        PersistentTabConfig(
          screen: MyBagScreen(),
          item: ItemConfig(
            icon: Icon(Icons.shopping_bag),
            inactiveIcon: Icon(Icons.shopping_bag_outlined),
            title: "Bag",
            activeForegroundColor: Color(0xFFDB3022),
          ),
        ),
        PersistentTabConfig(
          screen: FavoritesPageView(),
          item: ItemConfig(
            icon: Icon(Icons.favorite),
            inactiveIcon: Icon(Icons.favorite_border_outlined),
            title: "Favorites",
            activeForegroundColor: Color(0xFFDB3022),
          ),
        ),
        PersistentTabConfig(
          screen: LogOutPage(),
          item: ItemConfig(
            icon: Icon(Icons.person),
            inactiveIcon: Icon(Icons.person_outline_outlined),
            title: "Profile",
            activeForegroundColor: Color(0xFFDB3022),
          ),
        ),
      ],
      navBarBuilder: (navBarConfig) => Style2BottomNavBar(
        navBarConfig: navBarConfig,
        navBarDecoration: NavBarDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
          ),
          padding: EdgeInsets.symmetric(vertical: 8),
        ),
      ),
    );
  }
}
