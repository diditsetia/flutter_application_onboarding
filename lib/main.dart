import 'package:flutter/material.dart';
import 'package:onboarding/onboarding.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentIndex = 0;
  int currentPage = 0;

  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final colors = [
      const Color(0xFFF9DAD5), // slide 0
      const Color(0xFFF4FDDF), // slide 1
      const Color(0xFFFEE6D3), // slide 2
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: null,

        body: Onboarding(
          onPageChanges:
              (dragDistance, pagesLength, currentIndex, slideDirection) {
                setState(() {
                  currentPage = currentIndex;
                });
              },

          startIndex: 0,

          swipeableBody: [
            slide(context, width, 0),
            slide(context, width, 1),
            slide(context, width, 2),
          ],

          buildHeader:
              (
                context,
                dragDistance,
                pagesLength,
                currentIndex,
                setIndex,
                slideDirection,
              ) {
                double width = MediaQuery.of(context).size.width;

                return Container(
                  color: colors[currentPage],
                  padding: const EdgeInsets.fromLTRB(20, 72, 20, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(pagesLength, (index) {
                      return Container(
                        width: width / 3.5,
                        height: 3,
                        color: currentIndex == index
                            ? Colors.black
                            : Colors.grey,
                      );
                    }),
                  ),
                );
              },

          buildFooter:
              (
                context,
                dragDistance,
                pagesLength,
                currentIndex,
                setIndex,
                slideDirection,
              ) {
                return const SizedBox(); // footer kosong karena sudah ada button di slide
              },
        ),
      ),
    );
  }

  Widget slide(BuildContext context, double width, int activeIndex) {
    final colors = [
      const Color(0xFFF9DAD5), // slide 0
      const Color(0xFFF4FDDF), // slide 1
      const Color(0xFFFEE6D3), // slide 2
    ];

    final content = [
      {"title": 'Risk Brave', "img": 'assets/images/imgub1.png'},
      {"title": 'Wise Steps', "img": 'assets/images/imgub2.png'},
      {"title": 'Stay Safe', "img": 'assets/images/imgub3.png'},
    ];

    TextSpan getDescription() {
      if (currentPage == 0) {
        return const TextSpan(
          style: TextStyle(
            fontSize: 24,
            color: Colors.black,
            fontFamily: "PlusJakartaSansRegular",
          ),
          children: [
            TextSpan(text: 'Accept '),
            TextSpan(
              text: 'major risks',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(
              text:
                  '\nto accelerate AI adoption and achieve market\nleadership.',
            ),
          ],
        );
      } else if (currentPage == 1) {
        return const TextSpan(
          style: TextStyle(fontSize: 24, color: Colors.black, height: 1.4),
          children: [
            TextSpan(text: 'Take calculated and\n'),
            TextSpan(
              text: 'strategic steps\n',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(text: 'to balance risks and drive\n'),
            TextSpan(text: 'AI-driven progress.'),
          ],
        );
      } else {
        return const TextSpan(
          style: TextStyle(fontSize: 24, color: Colors.black, height: 1.4),
          children: [
            TextSpan(text: 'Lower'),
            TextSpan(
              text: ' implementation',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(
              text: '\nrisks',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(text: ' by adhering'),
            TextSpan(text: ' \nto regulations and\nadopting AI prudently.'),
          ],
        );
      }
    }

    return Container(
      color: colors[currentPage],
      padding: const EdgeInsets.fromLTRB(20, 64, 20, 20),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 200,
                child: Text(
                  content[currentPage]["title"]!,
                  style: TextStyle(
                    fontSize: 64,
                    fontFamily: "RobbotoBold",
                    height: 1,
                  ),
                ),
              ),

              const SizedBox(height: 32),

              Center(
                child: Image.asset(content[currentPage]["img"]!, width: 200),
              ),

              const SizedBox(height: 64),

              RichText(text: getDescription()),
            ],
          ),

          /// bottom section
          Positioned(
            bottom: 48,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 150,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: const Center(
                    child: Text(
                      "Log in",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                Container(
                  padding: const EdgeInsets.only(right: 18),
                  child: Text.rich(
                    const TextSpan(
                      text: "Don't have\naccount? ",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                        height: 1.1,
                      ),
                      children: [
                        TextSpan(
                          text: "Create\nnow",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            height: 1.1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
