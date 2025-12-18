import 'package:flutter/material.dart';
import 'package:odds_app_client/api/firebase_api.dart';

class OddsDisplayScreen extends StatefulWidget {
  const OddsDisplayScreen({Key? key}) : super(key: key);

  @override
  State<OddsDisplayScreen> createState() => _OddsDisplayScreenState();
}

class _OddsDisplayScreenState extends State<OddsDisplayScreen> {
  late Future<List<Map<String, dynamic>>> _fetchOddsFuture;

  @override
  void initState() {
    super.initState();
    _fetchOddsFuture = FireBaseApi().fetchOdds();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Today's 2+ Odds",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        elevation: 0.0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _fetchOddsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child:
                  CircularProgressIndicator(), // Show centered loader while fetching odds
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                  'Error: ${snapshot.error}'), // Show error message if fetching fails
            );
          } else {
            final odds = snapshot.data!;
            if (odds.isEmpty) {
              return const Center(
                child: Text(
                    'No games found'), // Show message when no games are found
              );
            } else {
              final firstOdds = odds.first;
              return SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Column(
                  children: [
                    _buildFootballOddsContainer(
                      nationality: firstOdds['topTeamNationality'],
                      gameTime: firstOdds['topTeamGameTime'],
                      teams: firstOdds['twoTopTeamTeams'],
                      prediction: firstOdds['topTeamsPrediction'],
                    ),
                    const SizedBox(height: 20),
                    _buildFootballOddsContainer(
                      nationality: firstOdds['bottomTeamNationality'],
                      gameTime: firstOdds['bottomTeamGameTime'],
                      teams: firstOdds['twoBottomTeamTeams'],
                      prediction: firstOdds['bottomTeamsPrediction'],
                    ),
                    const SizedBox(height: 20),
                    _buildTotalOddsContainer(
                      totalOdds: firstOdds['totalOdds'],
                    ),
                    const SizedBox(height: 20),
                    const SizedBox(
                      height: 15,
                    ),
                  ],
                ),
              );
            }
          }
        },
      ),
    );
  }

  Widget _buildFootballOddsContainer({
    required String nationality,
    required String gameTime,
    required String teams,
    required String prediction,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                nationality,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text(
                gameTime,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            teams,
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 10),
          Text(
            'Prediction: $prediction',
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildTotalOddsContainer({
    required String totalOdds,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      alignment: Alignment.topLeft,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        'Total Odds: $totalOdds',
        style: const TextStyle(fontSize: 16),
      ),
    );
  }
}
