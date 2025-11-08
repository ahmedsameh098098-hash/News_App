import 'package:flutter/material.dart';
import 'package:news_app/core/extensions/extensions.dart';
import '../../../data/category/category_data_model.dart';

class CategoriesHomeView extends StatelessWidget {
  final List<CategoryDataModel> categoriesList;
  final void Function(CategoryDataModel) onCategoryClicked;

  const CategoriesHomeView(
      {super.key,
      required this.categoriesList,
      required this.onCategoryClicked});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Good Morning\nHere is Some News For You",
            style: TextStyle(
              color: Colors.black,
              fontSize: 28,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) => Stack(
                      alignment: index % 2 == 0
                          ? Alignment.bottomRight
                          : Alignment.bottomLeft,
                      children: [
                        Image.asset(categoriesList[index].categoryImage),
                        GestureDetector(
                          onTap: () {
                            onCategoryClicked(categoriesList[index]);
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 16),
                            width: 170,
                            height: 54,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(85),
                                color: Colors.white.withOpacity(0.5)),
                            child: Directionality(
                              textDirection: index % 2 == 0
                                  ? TextDirection.ltr
                                  : TextDirection.rtl,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  const Text(
                                    "View All",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 24),
                                  ),
                                  Container(
                                    height: 55,
                                    width: 55,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(85),
                                        color: Colors.white),
                                    child: const Icon(
                                        Icons.arrow_forward_ios_outlined),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                      ]),
              separatorBuilder: (context, index) => const SizedBox(
                    height: 10,
                  ),
              itemCount: categoriesList.length)
        ],
      ).setHorizontalAndVerticalPadding(context, 0.035, 0.02),
    );
  }
}
