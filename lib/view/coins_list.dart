import 'package:flutter/material.dart';
import 'package:gecko_coin/model/list_model.dart';
import 'package:gecko_coin/services/api_services.dart';

class CoinsList extends StatelessWidget {
  const CoinsList({super.key});
  Future<List<CoinListResponse>> _load() => ApiService().fetchCoinList();

  void _searhCoin(String query) {
    if (query.isEmpty) return;
    ApiService()
        .postRequest('search', {'query': query})
        .then((response) {
          if (response.statusCode == 200) {
            print('Search Results: ${response.body}');
          } else {
            print('Search failed with status: ${response.statusCode}');
          }
        })
        .catchError((error) {
          print('Error occurred: $error');
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Coins List'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              _searhCoin("hh");
            },
          ),
        ],
      ),
      body: FutureBuilder<List<CoinListResponse>>(
        future: _load(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            final coins = snapshot.data!;
            return ListView.builder(
              itemCount: coins.length,
              itemBuilder: (context, index) {
                final coin = coins[index];
                return ListTile(
                  title: Text(coin.name ?? ''),
                  subtitle: Text(coin.symbol ?? ""),
                  trailing: Text(coin.id ?? ''),
                );
              },
            );
          }
        },
      ),
    );
  }
}
