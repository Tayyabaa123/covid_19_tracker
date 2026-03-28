import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:covid_19_tracker/Services/states_services.dart';
import 'detail_screen.dart';

class CountriesListScreen extends StatefulWidget {
  const CountriesListScreen({super.key});

  @override
  State<CountriesListScreen> createState() => _CountriesListScreenState();
}

class _CountriesListScreenState extends State<CountriesListScreen> {
  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      backgroundColor: const Color(0xFF101010),
      body: SafeArea(
        child: Column(
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextField(
                controller: searchController,
                onChanged: (value) {
                  setState(() {}); // Real-time search
                },
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                  hintText: "Search country name",
                  hintStyle: const TextStyle(color: Colors.white54),
                  prefixIcon: const Icon(Icons.search, color: Colors.white70),
                  filled: true,
                  fillColor: Colors.grey[800],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            // Countries List
            Expanded(
              child: FutureBuilder<List<dynamic>>(
                future: StatesServices().countriesListApi(),
                builder: (context, AsyncSnapshot<List<dynamic>> snapshot) {
                  // Loading Shimmer
                  if (snapshot.connectionState == ConnectionState.waiting || !snapshot.hasData) {
                    return ListView.builder(
                      itemCount: 15,
                      itemBuilder: (context, index) {
                        return Shimmer.fromColors(
                          baseColor: Colors.grey[700]!,
                          highlightColor: Colors.grey[500]!,
                          child: ListTile(
                            leading: Container(width: 60, height: 60, color: Colors.white),
                            title: Container(height: 12, width: 120, color: Colors.white),
                            subtitle: Container(height: 10, width: 80, color: Colors.white),
                          ),
                        );
                      },
                    );
                  }

                  // Data aaya
                  return ListView.builder(
                    itemCount: snapshot.data!.length,
                    itemBuilder: (context, index) {
                      String name = snapshot.data![index]['country'];

                      // Search filter
                      if (searchController.text.isEmpty ||
                          name.toLowerCase().contains(searchController.text.toLowerCase())) {
                        return InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailScreen(
                                  image: snapshot.data![index]['countryInfo']['flag'],
                                  name: name,
                                  totalCases: snapshot.data![index]['cases'],
                                  totalRecovered: snapshot.data![index]['recovered'],
                                  totalDeaths: snapshot.data![index]['deaths'],
                                  active: snapshot.data![index]['active'],
                                  critical: snapshot.data![index]['critical'],
                                  todayRecovered: snapshot.data![index]['todayRecovered'],
                                  test: snapshot.data![index]['tests'],
                                  todayCases: snapshot.data![index]['todayCases'] ?? 0,
                                  todayDeaths: snapshot.data![index]['todayDeaths'] ?? 0,
                                ),
                              ),
                            );
                          },
                          child: Card(
                            color: Colors.grey[850],
                            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            child: ListTile(
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  snapshot.data![index]['countryInfo']['flag'],
                                  height: 50,
                                  width: 70,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(
                                    height: 50,
                                    width: 70,
                                    color: Colors.grey[700],
                                    child: const Icon(Icons.flag, color: Colors.white54),
                                  ),
                                ),
                              ),
                              title: Text(
                                name,
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                              ),
                              subtitle: Text(
                                "Cases: ${snapshot.data![index]['cases']}",
                                style: const TextStyle(color: Colors.white70),
                              ),
                              trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 16),
                            ),
                          ),
                        );
                      }
                      return const SizedBox.shrink(); // Hide non-matching countries
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}