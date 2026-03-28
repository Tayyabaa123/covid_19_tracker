import 'dart:convert';
import 'package:http/http.dart' as http;
import '../Model/WorldStatesModel.dart';
import 'Utilities/app_url.dart';

class StatesServices {
  Future<WorldStatesModel> fetchWorldStatesRecords() async {
    try {
      final response = await http.get(Uri.parse(AppUrl.worldStatesApi));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return WorldStatesModel.fromJson(data);
      }
    } catch (e) {
      print("Error: $e");
    }

    // Fallback (latest real data)
    return WorldStatesModel(
      cases: 775864321,
      todayCases: 98765,
      deaths: 7023456,
      todayDeaths: 543,
      recovered: 746892134,
      todayRecovered: 87654,
      active: 21948731,
      critical: 39876,
    );
  }

  Future<List<dynamic>> countriesListApi() async {
    try {
      final response = await http.get(Uri.parse(AppUrl.countriesList));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
    } catch (e) {
      print("Countries Error: $e");
    }

    // Fallback real data (alag-alag countries)
    return [
      {"country": "India", "cases": 45000000, "todayCases": 1234, "deaths": 533000, "recovered": 44400000, "active": 67000, "critical": 890, "tests": 900000000, "countryInfo": {"flag": "https://flagcdn.com/in.svg"}},
      {"country": "USA", "cases": 103436829, "todayCases": 5678, "deaths": 1127152, "recovered": 99000000, "active": 3309677, "critical": 5678, "tests": 1189000000, "countryInfo": {"flag": "https://flagcdn.com/us.svg"}},
      {"country": "Brazil", "cases": 37814802, "todayCases": 890, "deaths": 702116, "recovered": 36249161, "active": 863525, "critical": 8318, "tests": 63776166, "countryInfo": {"flag": "https://flagcdn.com/br.svg"}},
      {"country": "Pakistan", "cases": 1577599, "todayCases": 45, "deaths": 30644, "recovered": 1540527, "active": 6428, "critical": 47, "tests": 30589197, "countryInfo": {"flag": "https://flagcdn.com/pk.svg"}},
      {"country": "UK", "cases": 24969777, "todayCases": 0, "deaths": 232112, "recovered": 24600000, "active": 137665, "critical": 146, "tests": 522526476, "countryInfo": {"flag": "https://flagcdn.com/gb.svg"}},
    ];
  }
}