import 'package:flutter/material.dart';
import 'package:news_app/feature/home_view/view_model/home_view_model.dart';
import 'package:news_app/feature/home_view/widgets/categories_home_view.dart';
import 'package:news_app/feature/home_view/widgets/my_drawer_widget.dart';
import 'package:news_app/feature/home_view/widgets/selected_category_view..dart';
import 'package:provider/provider.dart';

import '../../core/routes/page_routes_name.dart';


class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {


  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<HomeViewModel>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, PageRouteName.search);
            },
            icon: const Icon(
              Icons.search_outlined,
              size: 30,
            ),
          ),
        ],
        title: Text(
            provider.selectedCategory == null ? "Home" :provider.selectedCategory!.categoryName),
        centerTitle: true,
      ),
      drawer: const MyDrawerWidget(),
      body: provider.selectedCategory == null
          ? CategoriesHomeView(
              onCategoryClicked: provider.onCategoryClicked,
              categoriesList: provider.categoriesList,
            )
          : SelectedCategoryView(
              selectedCategoryModel: provider.selectedCategory!,
            ),
    );
  }


}
