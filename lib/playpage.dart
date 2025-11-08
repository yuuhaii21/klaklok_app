import 'dart:math';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class Playpage extends StatefulWidget {
  const Playpage({super.key});

  @override
  State<Playpage> createState() => _PlaypageState();
}

class _PlaypageState extends State<Playpage> {
  // 🎴 List of bet images
  List<String> img = [
    'assets/images/bonkong.png',
    'assets/images/chicken.png',
    'assets/images/crap.png',
    'assets/images/fish.png',
    'assets/images/kla.png',
    'assets/images/klouk.png',
  ];

  bool isopen = false;
  bool isMenuOpen = false;
  String? selectedImage;
  int userMoney = 120000;

  // store bet for each image as string
  Map<String, String> bets = {};

  // random 3 results under plate
  List<String> RandomKalok = [
    'assets/images/klouk.png',
    'assets/images/klouk.png',
    'assets/images/klouk.png',
  ];

  final AudioPlayer _player = AudioPlayer();

  @override
  void initState() {
    super.initState();
    pickRandomImg();
  }

  // 🎲 random result
  void pickRandomImg() {
    final random = Random();
    setState(() {
      RandomKalok = List.generate(3, (_) => img[random.nextInt(img.length)]);
    });
  }

  // 🔊 play sound
  void _playSound(String fileName) {
    _player.play(AssetSource(fileName));
  }

  // open bottom bet menu
  void openBetMenu(String image) {
    setState(() {
      selectedImage = image;
      isMenuOpen = true;
    });
  }

  // ✅ choose bet (adds up) with userMoney check
  void chooseBet(String amountStr) {
    isMenuOpen = false;
    if (selectedImage != null) {
      int amount = int.parse(amountStr); // convert string to int

      // current bet on selected image
      int currentBet = 0;
      if (bets.containsKey(selectedImage)) {
        currentBet = int.parse(bets[selectedImage]!);
      }

      // sum of all bets
      int totalBets = bets.entries
          .map((e) => int.parse(e.value))
          .fold(0, (prev, val) => prev + val);

      // check if total bets + new amount exceed userMoney
      if (totalBets + amount > userMoney) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Center(
              child: Text(
                '💸 ទឹកប្រាក់មិនគ្រប់គ្រាន់',
                textAlign: TextAlign.center, // ensure centered text
                style: TextStyle(fontSize: 16),
              ),
            ),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 2),
          ),
        );

        return; // do not add bet
      }

      // add bet
      int newTotal = currentBet + amount;
      setState(() {
        bets[selectedImage!] = newTotal.toString();
      });
    }
  }

  // 🕹 close bet menu
  void closeBet() {
    setState(() {
      isMenuOpen = false;
    });
  }

  // 💸 remove bet
  void removeBet() {
    if (selectedImage != null) {
      setState(() {
        bets.remove(selectedImage);
        isMenuOpen = false;
      });
    }
  }

  ///////////

  // ✅ Check results after rolling
 void checkResult() {
  int roundWin = 0;
  int roundLost = 0;

  bets.forEach((image, betStr) {
    int betAmount = int.parse(betStr);

    // Count how many times this image appeared
    int matchCount = RandomKalok.where((r) => r == image).length;

    if (matchCount > 0) {
      roundWin += (betAmount * matchCount); // win = bet × matches
    } else {
      roundLost += betAmount; // lose = full bet
    }
  });

  setState(() {
    userMoney = userMoney + roundWin - roundLost;

    showResult(roundWin, roundLost);
    bets.clear(); // clear bets for next round
  });
}
String? resultMessage;
Color resultColor = Colors.white;

void showResult(int win, int lost) {
  if (win == 0 && lost == 0) return;

  int net = win - lost;
  String message = '';
  Color color = Colors.white;

  if (net > 0) {
    message = '🎉 ហេងវិញឈ្នះ +$net៛';
    color = Colors.greenAccent;
  } else if (net < 0) {
    message = '😢 ស៊យមែសចាញ់ ${lost - win}៛';
    color = Colors.redAccent;
  } else {
    message = '🤝 ហាសហា!!!ហេងវិញរួចខ្លួន!!!';
    color = Colors.blueAccent;
  }

  setState(() {
    resultMessage = message;
    resultColor = color;
  });

  Future.delayed(const Duration(seconds: 3), () {
    setState(() {
      resultMessage = null;
    });
  });
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[100],
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // 🔹 Top bar
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: const Icon(
                          Icons.home,
                          size: 36,
                          color: Colors.white,
                        ),
                      ),

                      ///message
                      if (resultMessage != null)
                        Container(
                          child: Text(
                            resultMessage!,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: resultColor, // use the variable directly
                            ),
                          ),
                        ),

                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: const Center(
                                  child: Text(
                                    '💸 មកដល់ឆាប់នេះ',
                                    textAlign: TextAlign
                                        .center, // ensure centered text
                                    style: TextStyle(fontSize: 26),
                                  ),
                                ),
                                backgroundColor: Colors.red,
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: Text(
                          "💰 ${userMoney} ៛",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // 🔹 Betting grid + plate
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // 🎴 Betting grid
                    SizedBox(
                      width: 400,
                      height: 300,
                      child: GridView.count(
                        crossAxisCount: 3,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        childAspectRatio: 1,
                        children: List.generate(img.length, (index) {
                          final image = img[index];
                          final betAmount = bets[image];
                          return GestureDetector(
                            onTap: () => openBetMenu(image),
                            child: Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.asset(image, fit: BoxFit.cover),
                                ),
                                // show bet amount if placed
                                if (betAmount != null && betAmount != "0")
                                  Positioned(
                                    bottom: 5,
                                    left: 5,
                                    right: 5,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 4,
                                        horizontal: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.black54,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Center(
                                        child: Text(
                                          "ចាក់: ${betAmount}៛",
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          );
                        }),
                      ),
                    ),

                    // 🎰 Plate & button
                    Column(
                      children: [
                        Stack(
                          alignment: Alignment.bottomCenter,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                'assets/images/plat.png',
                                width: 250,
                                height: 250,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(
                              width: 150,
                              height: 150,
                              child: GridView.count(
                                crossAxisCount: 3,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                childAspectRatio: 1,
                                children: List.generate(RandomKalok.length, (
                                  index,
                                ) {
                                  return ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.asset(
                                      RandomKalok[index],
                                      fit: BoxFit.cover,
                                    ),
                                  );
                                }),
                              ),
                            ),
                            if (!isopen)
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  'assets/images/plat-lib.png',
                                  width: 250,
                                  height: 250,
                                  fit: BoxFit.cover,
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: 120,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () async {
                              if (!isopen) {
                                setState(() => isopen = true);
                                checkResult();
                              } else {
                                _playSound('sounds/die-roll.mp3');
                                setState(() {
                                  pickRandomImg();
                                  isopen = false;
                                });
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blueAccent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              isopen ? 'ក្រឡុក' : 'បើក',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),

            // 🔹 BET MENU (bottom slide)
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              left: 0,
              right: 0,
              bottom: isMenuOpen ? 0 : -100,
              child: Container(
                height: 70,
                color: const Color.fromARGB(196, 0, 0, 0),
                padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const Text(
                      "ជ្រើសរើសទឹកប្រាក់ចាក់",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _menuItem("បិទ", color: Colors.green),
                          _menuItem("100"),
                          _menuItem("500"),
                          _menuItem("1000"),
                          _menuItem("5000"),
                          _menuItem("10000"),
                          _menuItem("50000"),
                          _menuItem("100000"),
                          _menuItem("ដកលុយវិញ", color: Colors.red),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🎛 Betting menu buttons
  Widget _menuItem(String title, {Color color = Colors.blueAccent}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: GestureDetector(
        onTap: () {
          if (title == "ដកលុយវិញ") {
            removeBet();
          } else if (title == "បិទ") {
            closeBet();
          } else {
            chooseBet(title);
          }
        },
        child: Container(
          width: 100,
          height: 30,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Text(
              title == "បិទ" || title == "ដកលុយវិញ" ? title : "$title៛",
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ),
      ),
    );
  }
}
