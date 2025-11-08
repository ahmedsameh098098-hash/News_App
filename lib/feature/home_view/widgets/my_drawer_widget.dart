import 'package:flutter/material.dart';
import 'package:news_app/main.dart';
import 'package:provider/provider.dart';

import '../view_model/home_view_model.dart';

class MyDrawerWidget extends StatelessWidget {
  const MyDrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var mediaQuery = MediaQuery.of(context);
    var provider = Provider.of<HomeViewModel>(context);
    return Container(
      color: Colors.white,
      width: mediaQuery.size.width * 0.7,
      child: Column(children: [
        Container(
          height: mediaQuery.size.height * 0.25,
          color: Colors.white,
          child: const Center(
            child: Text(
              "News App",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        Expanded(
          child: Container(
            color: Colors.black,
            child: Column(
              children: [
                const SizedBox(
                  height: 20,
                ),
                GestureDetector(
                  onTap: () {
                    navigatorKey.currentState!.pop();
                    provider.goToHome();
                  },
                  child: const Row(
                    children: [
                      Icon(
                        Icons.home_outlined,
                        color: Colors.white,
                        size: 50,
                      ),
                      Text(
                        "  Go To Home",
                        style: TextStyle(color: Colors.white, fontSize: 24),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                const Divider(
                  color: Colors.white,
                  thickness: 1,
                  endIndent: 30,
                  indent: 30,
                ),
                const SizedBox(
                  height: 50,
                ),
                const Row(
                  children: [
                    Icon(
                      Icons.format_paint_outlined,
                      color: Colors.white,
                      size: 50,
                    ),
                    Text(
                      " Theme",
                      style: TextStyle(color: Colors.white, fontSize: 24),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                const Divider(
                  color: Colors.white,
                  thickness: 1,
                  endIndent: 30,
                  indent: 30,
                ),
                const SizedBox(
                  height: 50,
                ),
                const Row(
                  children: [
                    Icon(
                      Icons.language_outlined,
                      color: Colors.white,
                      size: 50,
                    ),
                    Text(
                      "  Language",
                      style: TextStyle(color: Colors.white, fontSize: 24),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ]),
    );
  }
}
