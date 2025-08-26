import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/bacteria_provider.dart';
import '../widgets/app_bar.dart';

class BacteriaDetailScreen extends StatefulWidget {
  final int bacteriaId;

  const BacteriaDetailScreen({super.key, required this.bacteriaId});

  @override
  State<BacteriaDetailScreen> createState() => _BacteriaDetailScreenState();
}

class _BacteriaDetailScreenState extends State<BacteriaDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<BacteriaProvider>(context, listen: false);
      provider.loadBacteriaById(widget.bacteriaId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Detail Bakteri',
        showBackButton: true,
      ),
      body: Consumer<BacteriaProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading && provider.selectedBacteria == null) {
            return const Center(child: CircularProgressIndicator());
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
                      provider.loadBacteriaById(widget.bacteriaId);
                    },
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            );
          }

          final bacteria = provider.selectedBacteria!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header dengan gambar
                Center(
                  child: Container(
                    width: 150.0,
                    height: 150.0,
                    decoration: BoxDecoration(
                      color: bacteria.bacteriaType == 'baik'
                          ? Colors.green[50]
                          : Colors.red[50],
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: bacteria.imageUrl != null
                        ? Image.network(
                            bacteria.imageUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Center(
                                child: Text(
                                  bacteria.emojiForShape,
                                  style: const TextStyle(fontSize: 48.0),
                                ),
                              );
                            },
                          )
                        : Center(
                            child: Text(
                              bacteria.emojiForShape,
                              style: const TextStyle(fontSize: 48.0),
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 16.0),

                // Nama dan info dasar
                Center(
                  child: Text(
                    bacteria.name,
                    style: const TextStyle(
                      fontSize: 24.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Center(
                  child: Text(
                    bacteria.scientificName,
                    style: TextStyle(
                      fontSize: 16.0,
                      fontStyle: FontStyle.italic,
                      color: Colors.grey[600],
                    ),
                  ),
                ),
                const SizedBox(height: 16.0),

                // Badge jenis dan bentuk
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 6.0,
                      ),
                      decoration: BoxDecoration(
                        color: bacteria.bacteriaType == 'baik'
                            ? Colors.green[100]
                            : Colors.red[100],
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      child: Text(
                        bacteria.typeDisplayName,
                        style: TextStyle(
                          color: bacteria.bacteriaType == 'baik'
                              ? Colors.green[800]
                              : Colors.red[800],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8.0),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 6.0,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue[100],
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      child: Text(
                        bacteria.shapeDisplayName,
                        style: TextStyle(
                          color: Colors.blue[800],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24.0),

                // Deskripsi
                _buildInfoSection('Deskripsi', bacteria.description),
                const SizedBox(height: 16.0),

                // Habitat
                _buildInfoSection('Tempat Hidup', bacteria.habitat),
                const SizedBox(height: 16.0),

                // Manfaat (jika bakteri baik)
                if (bacteria.benefit != null && bacteria.benefit!.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildInfoSection('Manfaat', bacteria.benefit!),
                      const SizedBox(height: 16.0),
                    ],
                  ),

                // Penyakit (jika bakteri jahat)
                if (bacteria.disease != null && bacteria.disease!.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildInfoSection(
                        'Penyakit yang Ditimbulkan',
                        bacteria.disease!,
                      ),
                      const SizedBox(height: 16.0),
                    ],
                  ),

                // Pencegahan (jika bakteri jahat)
                if (bacteria.prevention != null &&
                    bacteria.prevention!.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildInfoSection(
                          'Cara Pencegahan', bacteria.prevention!),
                      const SizedBox(height: 16.0),
                    ],
                  ),

                // Fakta Menarik
                if (bacteria.funFact != null && bacteria.funFact!.isNotEmpty)
                  Card(
                    color: Colors.yellow[50],
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            '💡 Fakta Menarik',
                            style: TextStyle(
                              fontSize: 18.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange,
                            ),
                          ),
                          const SizedBox(height: 8.0),
                          Text(
                            bacteria.funFact!,
                            style: const TextStyle(
                              fontSize: 16.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        const SizedBox(height: 8.0),
        Text(
          content,
          style: const TextStyle(
            fontSize: 16.0,
            height: 1.5,
          ),
          textAlign: TextAlign.justify,
        ),
      ],
    );
  }
}
