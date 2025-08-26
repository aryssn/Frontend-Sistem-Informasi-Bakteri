import 'package:flutter/material.dart';
import '../models/bacteria_model.dart';

class BacteriaCard extends StatelessWidget {
  final Bacteria bacteria;
  final VoidCallback onTap;

  const BacteriaCard({
    super.key,
    required this.bacteria,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.0),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Gambar atau placeholder
              Container(
                width: 80.0,
                height: 80.0,
                decoration: BoxDecoration(
                  color: bacteria.bacteriaType == 'baik' 
                    ? Colors.green[50] 
                    : Colors.red[50],
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: bacteria.imageUrl != null
                    ? Image.network(
                        bacteria.imageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Center(
                            child: Text(
                              bacteria.emojiForShape,
                              style: const TextStyle(fontSize: 32.0),
                            ),
                          );
                        },
                      )
                    : Center(
                        child: Text(
                          bacteria.emojiForShape,
                          style: const TextStyle(fontSize: 32.0),
                        ),
                      ),
              ),
              const SizedBox(width: 16.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      bacteria.name,
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      bacteria.scientificName,
                      style: TextStyle(
                        fontSize: 14.0,
                        fontStyle: FontStyle.italic,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8.0),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8.0,
                            vertical: 4.0,
                          ),
                          decoration: BoxDecoration(
                            color: bacteria.bacteriaType == 'baik'
                                ? Colors.green[100]
                                : Colors.red[100],
                            borderRadius: BorderRadius.circular(16.0),
                          ),
                          child: Text(
                            bacteria.typeDisplayName,
                            style: TextStyle(
                              fontSize: 12.0,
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
                            horizontal: 8.0,
                            vertical: 4.0,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue[100],
                            borderRadius: BorderRadius.circular(16.0),
                          ),
                          child: Text(
                            bacteria.shapeDisplayName,
                            style: TextStyle(
                              fontSize: 12.0,
                              color: Colors.blue[800],
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}