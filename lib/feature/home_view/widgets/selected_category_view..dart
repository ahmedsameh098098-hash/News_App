import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/extensions/extensions.dart';
import 'package:news_app/core/theme/app_color.dart';
import 'package:news_app/feature/home_view/view_model/home_view_model.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../data/category/category_data_model.dart';
import 'package:timeago/timeago.dart' as timeago;

class SelectedCategoryView extends StatefulWidget {
  final CategoryDataModel selectedCategoryModel;
  const SelectedCategoryView({super.key, required this.selectedCategoryModel});

  @override
  State<SelectedCategoryView> createState() => _SelectedCategoryViewState();
}

class _SelectedCategoryViewState extends State<SelectedCategoryView> {
  late HomeViewModel _viewModel;
  @override
  void initState() {
    _viewModel = Provider.of<HomeViewModel>(context, listen: false);
    Future.wait([
      _viewModel.getAllSources(),
    ]).then((value) => _viewModel.getAllArticles());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // تم إضافة SingleChildScrollView هنا لإصلاح مشكلة الـ Overflow
    return SingleChildScrollView(
      child: Column(
        children: [
          DefaultTabController(
            length: _viewModel.sourceList.length,
            child: TabBar(
              isScrollable: true,
              indicatorColor: Colors.black,
              dividerColor: Colors.black,
              tabAlignment: TabAlignment.start,
              indicatorSize: TabBarIndicatorSize.tab,
              dividerHeight: 0,
              labelPadding: const EdgeInsets.symmetric(horizontal: 16.0),
              tabs: _viewModel.sourceList.map((e) {
                return Text(
                  e.name,
                  maxLines: 1,
                  overflow: TextOverflow.visible,
                  style: const TextStyle(color: Colors.black, fontSize: 16),
                );
              }).toList(),
              onTap: _viewModel.setSelectedSource,
            ),
          ),
          // تم إزالة Expanded و إضافة الخصائص لـ ListView.separated
          ListView.separated(
            shrinkWrap: true, // لحساب الارتفاع بناءً على محتواه
            physics:
                const NeverScrollableScrollPhysics(), // لمنع التمرير المزدوج
            itemCount: _viewModel.articleList.length,
            itemBuilder: (context, index) {
              return SizedBox(
                width: 320,
                height: 360,
                child: CachedNetworkImage(
                  imageUrl: _viewModel.articleList[index].urlToImage!,
                  imageBuilder: (context, imageProvider) => InkWell(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        // isScrollControlled: true,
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
                                      _viewModel.articleList[index].urlToImage!,
                                      fit: BoxFit.cover,
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      _viewModel
                                          .articleList[index]
                                          .description!,
                                      style: const TextStyle(
                                        color: AppColors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    ElevatedButton(
                                      onPressed: () {
                                        launchUrl(
                                          Uri.parse(
                                            _viewModel.articleList[index].url!,
                                          ),
                                          mode: LaunchMode.inAppWebView,
                                        );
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
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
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
                                    Colors.red,
                                    BlendMode.colorBurn,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            _viewModel.articleList[index].title!,
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  "BY : ${_viewModel.articleList[index].author}",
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
                                    _viewModel.articleList[index].publishedAt!,
                                  ),
                                  locale: 'ar_short',
                                ),
                                style: const TextStyle(
                                  color: Color(0xffA0A0A0),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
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
            separatorBuilder: (context, index) => const SizedBox(height: 20),
          ).setHorizontalPadding(context, 0.025),
        ],
      ),
    );
  }
}
