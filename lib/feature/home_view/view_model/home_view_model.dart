import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:news_app/data/source/source_model.dart';
import 'package:news_app/network/api_network.dart';
import '../../../data/articles/ArticlesModel.dart';
import '../../../data/category/category_data_model.dart';

class HomeViewModel extends ChangeNotifier {
  final List<CategoryDataModel> categoriesList = [
    CategoryDataModel(
        categoryId: "general",
        categoryName: "General",
        categoryImage: "assets/image/general.png"),
    CategoryDataModel(
        categoryId: "business",
        categoryName: "Business",
        categoryImage: "assets/image/business.png"),
    CategoryDataModel(
        categoryId: "sports",
        categoryName: "Sport",
        categoryImage: "assets/image/sport.png"),
    CategoryDataModel(
        categoryId: "technology",
        categoryName: "Technology",
        categoryImage: "assets/image/tech.png"),
    CategoryDataModel(
        categoryId: "science",
        categoryName: "Science",
        categoryImage: "assets/image/science.png"),
    CategoryDataModel(
        categoryId: "health",
        categoryName: "Health",
        categoryImage: "assets/image/health.png"),
    CategoryDataModel(
        categoryId: "entertainment",
        categoryName: "Entertainment",
        categoryImage: "assets/image/fun.png"),
  ];
  List<Source> _sourceList = [];
  List<Article> _articleList = [];
  CategoryDataModel? _selectedCategory;
  int _selectedTabIndex = 0;

  CategoryDataModel? get selectedCategory => _selectedCategory;
  List<CategoryDataModel> get categories => categoriesList;
  List<Source> get sourceList => _sourceList;
  List<Article> get articleList => _articleList;
  int get selectedTabIndex => _selectedTabIndex;

  void onCategoryClicked(CategoryDataModel selectedCategory) {
    _selectedCategory = selectedCategory;

    notifyListeners();
  }

  void goToHome() {
    _selectedCategory = null;
    notifyListeners();
  }

  Future<bool> getAllSources() async {
    try {
      _sourceList =
          await ApiNetwork.getAllSources(_selectedCategory!.categoryId);
      notifyListeners();
      return Future.value(true);
    } catch (e) {
      return Future.value(false);
    }
  }

  void setSelectedSource(int value) {
    _selectedTabIndex = value;
    getAllArticles();
    notifyListeners();

  }

  Future<void> getAllArticles() async {
      _articleList = await ApiNetwork.getAllArticles(
          _sourceList[_selectedTabIndex].id);
      notifyListeners();

  }
}
