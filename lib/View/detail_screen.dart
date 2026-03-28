// lib/View/detail_screen.dart

import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final String name;
  final String image;
  final int totalCases;
  final int totalDeaths;
  final int totalRecovered;
  final int active;
  final int critical;
  final int todayRecovered;
  final int test;
  final int todayCases;      // Aaj ke new cases
  final int todayDeaths;     // Aaj ke new deaths

  const DetailScreen({
    super.key,
    required this.name,
    required this.image,
    required this.totalCases,
    required this.totalDeaths,
    required this.totalRecovered,
    required this.active,
    required this.critical,
    required this.todayRecovered,
    required this.test,
    required this.todayCases,
    required this.todayDeaths,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101010),
      appBar: AppBar(
        title: Text(
          name,
          style: const TextStyle(color: Colors.white, fontSize: 20),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 20),

          // Flag + Card
          Stack(
            alignment: Alignment.topCenter,
            children: [
              // Card (flag ke neeche)
              Padding(
                padding: EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.067),
                child: Card(
                  color: const Color(0xFF1e1e2a),
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const SizedBox(height: 80), // Flag ke liye jagah

                        // Ab har cheez ka alag data dikhega
                        ReusableRow(title: "Total Cases",      value: totalCases.toString()),
                        ReusableRow(title: "Today Cases",      value: todayCases.toString()),
                        ReusableRow(title: "Active Cases",    value: active.toString()),
                        ReusableRow(title: "Recovered",        value: totalRecovered.toString()),
                        ReusableRow(title: "Today Recovered",  value: todayRecovered.toString()),
                        ReusableRow(title: "Deaths",           value: totalDeaths.toString()),
                        ReusableRow(title: "Today Deaths",     value: todayDeaths.toString()),
                        ReusableRow(title: "Critical",         value: critical.toString()),
                        ReusableRow(title: "Total Tests",      value: test.toString()),
                      ],
                    ),
                  ),
                ),
              ),

              // Country Flag
              CircleAvatar(
                radius: 65,
                backgroundColor: Colors.white,
                child: ClipOval(
                  child: Image.network(
                    image,
                    width: 120,
                    height: 120,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const CircularProgressIndicator(color: Colors.white);
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.flag, size: 60, color: Colors.grey);
                    },
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 40),

          // Country Name
          Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            "COVID-19 Statistics",
            style: TextStyle(color: Colors.white54, fontSize: 16),
          ),
        ],
      ),
    );
  }
}

// Reusable Row — bilkul perfect
class ReusableRow extends StatelessWidget {
  final String title;
  final String value;

  const ReusableRow({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white70, fontSize: 17),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}