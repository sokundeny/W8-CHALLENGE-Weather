import "package:flutter/material.dart";

enum Season {
  spring,
  summer,
  fall,
  winter
}

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: const SeasonContainer(),
      ),
    );
  }
}

class SeasonContainer extends StatelessWidget {
  const SeasonContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "SEASONS",
            style: TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 100),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SeasonCard(countryName: "FRANCE", startSeason: Season.spring),
              SeasonCard(countryName: "CAMBODIA", startSeason: Season.summer),
              SeasonCard(countryName: "USA", startSeason: Season.fall),
            ],
          )
        ],
      ),
    );
  }
}

class SeasonCard extends StatefulWidget {
  const SeasonCard({
    super.key,
    required this.countryName,
    this.startSeason = Season.spring,
  });

  final String countryName;
  final Season startSeason;

  @override
  State<SeasonCard> createState() => _SeasonCardState();
}

class _SeasonCardState extends State<SeasonCard> {
  late Season currentSeason;

  @override
  void initState() {
    super.initState();
    currentSeason = widget.startSeason;
  }

  String get image {
    switch (currentSeason) {
      case Season.spring:
        return "image/spring.png";
      case Season.summer:
        return "image/summer.png";
      case Season.fall:
        return "image/fall.png";
      case Season.winter:
        return "image/winter.png";
    }
  }

  void cycleSeason() {
    setState(() {
      switch (currentSeason) {
        case Season.spring:
          currentSeason = Season.summer;
          break;
        case Season.summer:
          currentSeason = Season.fall;
          break;
        case Season.fall:
          currentSeason = Season.winter;
          break;
        case Season.winter:
          currentSeason = Season.spring;
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: cycleSeason,
      child: Container(
        width: 240,
        height: 360,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 2),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Image.asset(
                image,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 10),
            Text(
              widget.countryName,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}