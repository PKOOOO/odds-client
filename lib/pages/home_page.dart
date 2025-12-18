import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:odds_app_client/api/firebase_api.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io';

class HomePageScreen extends StatefulWidget {
  const HomePageScreen({Key? key}) : super(key: key);

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  bool _isRewardedAdLoaded = false;
  RewardedAd? _rewardedAd;
  late Future<String> _firebaseJoinUsUrl;

  BannerAd? _bannerAd;
  bool _isLoaded = false;

  void loadAd() {
    _bannerAd = BannerAd(
      adUnitId: Platform.isAndroid
          ? 'ca-app-pub-8079412866368398/1254104784'
          : 'ca-app-pub-8079412866368398/5960143420',
      request: const AdRequest(),
      size: AdSize.largeBanner,
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          debugPrint('$ad loaded.');
          setState(() {
            _isLoaded = true;
          });
        },
        onAdFailedToLoad: (ad, err) {
          debugPrint('BannerAd failed to load: $err');
          ad.dispose();
        },
      ),
    )..load();
  }

  void _createRewardedAd() {
    RewardedAd.load(
      adUnitId: Platform.isAndroid
          ? 'ca-app-pub-8079412866368398/5760218208'
          : 'ca-app-pub-8079412866368398/6019853178',
      request: const AdRequest(),
      rewardedAdLoadCallback:
          RewardedAdLoadCallback(onAdLoaded: (RewardedAd ad) {
        _rewardedAd = ad;
        setState(() {
          _isRewardedAdLoaded = true;
        });
      }, onAdFailedToLoad: (LoadAdError error) {
        _rewardedAd = null;
        setState(() {
          _isRewardedAdLoaded = false;
        });
      }),
    );
  }

  void _showRewardedAd() {
    if (_rewardedAd != null) {
      _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (RewardedAd ad) {
          ad.dispose();
          _createRewardedAd();
        },
        onAdFailedToShowFullScreenContent: (RewardedAd ad, AdError error) {
          ad.dispose();
          _createRewardedAd();
        },
      );
      _rewardedAd!.show(
        onUserEarnedReward: (AdWithoutView ad, RewardItem reward) {
          Navigator.of(context).pop();
          Navigator.pushNamed(context, '/odds_display_screen');
        },
      );
    }
  }

  Future<void> _openDialog() async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          content: Container(
            height: 70.0,
            child: const Center(
              child: Column(
                children: [
                  SizedBox(height: 10),
                  Text(
                    "Requires Active Internet Access",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text("Watch Ads to view Todays Free Odds"),
                ],
              ),
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: _showRewardedAd,
              child: const Text("Proceed"),
            ),
          ],
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    loadAd();
    _createRewardedAd();
    _firebaseJoinUsUrl = FireBaseApi().fetchJoinUsUrl();
  }

  @override
  void dispose() {
    super.dispose();
    _bannerAd?.dispose();
    _rewardedAd?.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        centerTitle: true,
        title: AnimatedTextKit(
          animatedTexts: [
            TypewriterAnimatedText(
              'Free Tips Daily',
              textStyle: const TextStyle(
                fontSize: 23.0,
                fontWeight: FontWeight.bold,
              ),
              speed: const Duration(milliseconds: 70),
            ),
          ],
          totalRepeatCount: 1000,
          pause: const Duration(milliseconds: 100),
          displayFullTextOnTap: true,
          stopPauseOnTap: true,
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  stops: [0.4, 0.8],
                  colors: [Color(0xFFF89D48), Color(0xFF7E2784)],
                ),
              ),
              child: ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: ElevatedButton(
                            onPressed: _openDialog,
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(11.0),
                              ),
                              backgroundColor: Colors.white,
                              minimumSize: const Size(50, 70),
                            ),
                            child: const Text(
                              "TODAY 2+ TICKET",
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.w900,
                                color: Colors.red,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushNamed(context, '/terms_screen');
                            },
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(11.0),
                              ),
                              backgroundColor: Colors.black,
                              minimumSize: const Size(50, 50),
                            ),
                            child: const Text(
                              "TERMS OF USE",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushNamed(
                                  context, '/legal_disclaimer_screen');
                            },
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(11.0),
                              ),
                              backgroundColor: Colors.black,
                              minimumSize: const Size(50, 50),
                            ),
                            child: const Text(
                              "LEGAL DISCLAIMER",
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: ElevatedButton(
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    title: const Text("COMING SOON!!"),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                        },
                                        child: const Text("Close"),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30.0),
                              ),
                              backgroundColor: Colors.black,
                              minimumSize: const Size(50, 50),
                            ),
                            child: const Text(
                              "PRO VERSION APP",
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.yellow,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: ElevatedButton(
                            onPressed: () async {
                              final Uri _TgLink =
                                  Uri.parse('https://t.me/FreeTipsDaily100');
                              if (await canLaunchUrl(_TgLink)) {
                                await launchUrl(_TgLink);
                              } else {
                                throw 'Could not launch $_TgLink';
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(11.0),
                              ),
                              backgroundColor: Colors.black,
                              minimumSize: const Size(50, 50),
                            ),
                            child: const Text(
                              "TELEGRAM",
                              style: TextStyle(
                                fontSize: 25,
                                color: Colors.blueAccent,
                              ),
                            ),
                          ),
                        ),
                              Padding(
  padding: const EdgeInsets.symmetric(vertical: 16),
  child: ElevatedButton(
    onPressed: () async {
      final String joinUsUrl = await _firebaseJoinUsUrl;
      final Uri _joinUsUri = Uri.parse(joinUsUrl);
      if (await canLaunch(_joinUsUri.toString())) {
        await launch(_joinUsUri.toString());
      } else {
        throw 'Could not launch $_joinUsUri';
      }
    },
    style: ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(11.0),
      ),
      backgroundColor: Colors.black,
      minimumSize: const Size(50, 50),
    ),
    child: const Text(
      "JOIN US NOW",
      style: TextStyle(
        fontSize: 25,
        color: Colors.blueAccent,
      ),
    ),
  ),
),

                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
              decoration: const BoxDecoration(color: Colors.transparent),
              alignment: Alignment.bottomCenter,
              height: _bannerAd?.size.height.toDouble(),
              width: double.infinity,
              child: _bannerAd != null
                  ? AdWidget(ad: _bannerAd!)
                  : const Center(
                      child: Text(
                        "Ad Section",
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                    )),
        ],
      ),
    );
  }
}
