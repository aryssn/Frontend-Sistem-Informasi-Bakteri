import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/bacteria_provider.dart';
import './bacteria_detail_screen.dart';
import '../widgets/bacteria_card.dart';
import '../widgets/loading_shimmer.dart';
import '../widgets/app_bar.dart';

class BacteriaListScreen extends StatefulWidget {
  const BacteriaListScreen({super.key});

  @override
  State<BacteriaListScreen> createState() => _BacteriaListScreenState();
}

class _BacteriaListScreenState extends State<BacteriaListScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<BacteriaProvider>(context, listen: false);
      provider.loadAllBacteria();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Semua Bakteri',
        showBackButton: true,
      ),
      body: Consumer<BacteriaProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading && provider.allBacteria.isEmpty) {
            return const BacteriaLoadingShimmer();
          }

          if (provider.error.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 64.0,
                    color: Colors.red,
                  ),
                  const SizedBox(height: 16.0),
                  const Text(
                    'Terjadi Kesalahan',
                    style: TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Text(provider.error),
                  const SizedBox(height: 16.0),
                  ElevatedButton(
                    onPressed: () {
                      provider.loadAllBacteria();
                    },
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            );
          }

          final bacteriaList = provider.filteredBacteria;

          return Column(
            children: [
              // Search Bar
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Cari bakteri...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              provider.resetFilter();
                            },
                          )
                        : null,
                  ),
                  onChanged: (value) {
                    if (value.length > 2) {
                      provider.searchBacteria(value);
                    } else if (value.isEmpty) {
                      provider.resetFilter();
                    }
                  },
                ),
              ),
              // Results count
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    Text(
                      'Ditemukan: ${bacteriaList.length} bakteri',
                      style: const TextStyle(
                        fontSize: 14.0,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8.0),
              // Bacteria List
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    await provider.loadAllBacteria();
                  },
                  child: ListView.builder(
                    itemCount: bacteriaList.length,
                    itemBuilder: (context, index) {
                      final bacteria = bacteriaList[index];
                      return BacteriaCard(
                        bacteria: bacteria,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => BacteriaDetailScreen(
                                bacteriaId: bacteria.id,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
