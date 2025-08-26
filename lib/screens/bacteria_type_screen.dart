import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/bacteria_provider.dart';
import '../widgets/bacteria_card.dart';
import '../widgets/loading_shimmer.dart';
import '../widgets/app_bar.dart';
import './bacteria_detail_screen.dart';

class BacteriaTypeScreen extends StatefulWidget {
  final String type;
  final String title;

  const BacteriaTypeScreen({
    super.key,
    required this.type,
    required this.title,
  });

  @override
  State<BacteriaTypeScreen> createState() => _BacteriaTypeScreenState();
}

class _BacteriaTypeScreenState extends State<BacteriaTypeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<BacteriaProvider>(context, listen: false);
      if (widget.type == 'baik') {
        provider.loadGoodBacteria();
      } else {
        provider.loadBadBacteria();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: widget.title,
        showBackButton: true,
      ),
      body: Consumer<BacteriaProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading && provider.filteredBacteria.isEmpty) {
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
                      if (widget.type == 'baik') {
                        provider.loadGoodBacteria();
                      } else {
                        provider.loadBadBacteria();
                      }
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
              // Results count
              Padding(
                padding: const EdgeInsets.all(16.0),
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
              // Bacteria List
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    if (widget.type == 'baik') {
                      await provider.loadGoodBacteria();
                    } else {
                      await provider.loadBadBacteria();
                    }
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