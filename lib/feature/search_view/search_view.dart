import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/theme/app_color.dart';
import 'package:news_app/feature/home_view/view_model/home_view_model.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:lottie/lottie.dart';
import '../../data/articles/ArticlesModel.dart';
import '../../network/api_network.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  TextEditingController searchController = TextEditingController();
  List<Article> articles = [];
  int currentPage = 1;
  String? errorMessage = "";

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<HomeViewModel>(context);

    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(
          backgroundColor: Colors.transparent,
          leading: const SizedBox(),
          leadingWidth: 0,
          floating: true,
          toolbarHeight: 96,
          title: TextFormField(
            onFieldSubmitted: (value) {
              currentPage = 1;
              _searchArticles();
            },
            controller: searchController,
            decoration: InputDecoration(
              prefixIcon: const Icon(
                Icons.search,
                color: AppColors.black,
              ),
              suffixIcon: InkWell(
                onTap: () => Navigator.pop(context),
                child: const Icon(
                  Icons.close,
                  color: AppColors.black,
                ),
              ),
              hintText: "Search",
              hintStyle: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.black,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(
                  color: AppColors.black,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: const BorderSide(
                  color: AppColors.black,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(
                  color: AppColors.black,
                ),
              ),
            ),
          ),
        ),
        SliverList.separated(
          itemBuilder: (context, index) {
            return SizedBox(
              width: 320,
              height: 360,
              child: CachedNetworkImage(
                imageUrl: articles[index].urlToImage!,
                imageBuilder: (context, imageProvider) => InkWell(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (context) {
                        return Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                margin: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: AppColors.black,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Image.network(
                                      articles[index].urlToImage!,
                                      fit: BoxFit.cover,
                                    ),
                                    const SizedBox(height: 10),
                                    Text(articles[index].description!,
                                        style: const TextStyle(
                                          color: AppColors.white,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w800,
                                        )),
                                    const SizedBox(height: 20),
                                    ElevatedButton(
                                      onPressed: () {
                                        launchUrl(
                                            Uri.parse(articles[index].url!),
                                            mode: LaunchMode.inAppWebView);
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.white,
                                        padding: const EdgeInsets.all(12),
                                      ),
                                      child: const Text(
                                        "View Full Article",
                                        style: TextStyle(
                                          color: AppColors.black,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              )
                            ]);
                      },
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              image: DecorationImage(
                                  image: imageProvider,
                                  fit: BoxFit.cover,
                                  colorFilter: const ColorFilter.mode(
                                      Colors.red, BlendMode.colorBurn)),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(articles[index].title!,
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            )),
                        const SizedBox(height: 10),
                        Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  "BY : ${articles[index].author}",
                                  style: const TextStyle(
                                    color: Color(0xffA0A0A0),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Text(
                                timeago.format(
                                    DateTime.parse(
                                        articles[index].publishedAt!),
                                    locale: 'ar_short'),
                                style: const TextStyle(
                                  color: Color(0xffA0A0A0),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ]),
                      ],
                    ),
                  ),
                ),
                placeholder: (context, url) =>
                    const Center(child: CircularProgressIndicator()),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
            );
          },
          separatorBuilder: (context, index) {
            return const SizedBox(height: 16);
          },
          itemCount: articles.length,
        ),
      ]),
    );
  }

  _searchArticles() async {
    errorMessage = '';
    try {
      var response = await ApiNetwork.getSearchArticles(
        searchQuery: searchController.text,
        pageNumber: currentPage,
      );

      articles = response ?? [];
      currentPage++;
    } finally {
      setState(() {});
    }
  }
}
