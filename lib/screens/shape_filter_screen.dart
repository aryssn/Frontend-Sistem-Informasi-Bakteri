import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/bacteria_provider.dart';
import '../widgets/bacteria_card.dart';
import '../widgets/loading_shimmer.dart';
import '../widgets/app_bar.dart';
import './bacteria_detail_screen.dart';

class ShapeFilterScreen extends StatefulWidget {
  const ShapeFilterScreen({super.key});

  @override
  State<ShapeFilterScreen> createState() => _ShapeFilterScreenState();
}

class _ShapeFilterScreenState extends State<ShapeFilterScreen> {
  String? _selectedShape;

  final Map<String, String> shapeOptions = {
    'bulat': 'Bulat (Coccus)',
    'batang': 'Batang (Bacillus)',
    'spiral': 'Spiral (Spirillum)',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Filter Berdasarkan Bentuk',
        showBackButton: true,
      ),
      body: Consumer<BacteriaProvider>(
        builder: (context, provider, child) {
          return Column(
            children: [
              // Shape Selection
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Wrap(
                  spacing: 8.0,
                  runSpacing: 8.0,
                  children: shapeOptions.entries.map((entry) {
                    return FilterChip(
                      label: Text(entry.value),
                      selected: _selectedShape == entry.key,
                      onSelected: (selected) {
                        setState(() {
                          _selectedShape = selected ? entry.key : null;
                        });
                        if (selected) {
                          provider.filterByShape(entry.key);
                        } else {
                          provider.resetFilter();
                        }
                      },
                    );
                  }).toList(),
                ),
              ),
              const Divider(),
              
              // Results
              if (_selectedShape != null) ...[
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Text(
                        'Bentuk: ${shapeOptions[_selectedShape]}',
                        style: const TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        'Ditemukan: ${provider.filteredBacteria.length} bakteri',
                        style: const TextStyle(
                          fontSize: 14.0,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              
              // Bacteria List or Loading/Error
              Expanded(
                child: _buildContent(provider),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildContent(BacteriaProvider provider) {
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
                if (_selectedShape != null) {
                  provider.filterByShape(_selectedShape!);
                }
              },
              child: const Text('Coba Lagi'),
            ),
          ],
        ),
      );
    }

    if (_selectedShape == null) {
      return const Center(
        child: Text(
          'Pilih bentuk bakteri untuk melihat daftar',
          style: TextStyle(fontSize: 16.0, color: Colors.grey),
        ),
      );
    }

    final bacteriaList = provider.filteredBacteria;

    if (bacteriaList.isEmpty) {
      return const Center(
        child: Text(
          'Tidak ada bakteri dengan bentuk yang dipilih',
          style: TextStyle(fontSize: 16.0, color: Colors.grey),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        if (_selectedShape != null) {
          await provider.filterByShape(_selectedShape!);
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
    );
  }
}