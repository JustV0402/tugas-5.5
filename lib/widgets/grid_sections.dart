import 'package:flutter/material.dart';

class ScopeGrid extends StatelessWidget {
  const ScopeGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      {'title': 'Network', 'icon': Icons.router, 'color': Colors.blue},
      {'title': 'Hardware', 'icon': Icons.computer, 'color': Colors.orange},
      {'title': 'Software', 'icon': Icons.code, 'color': Colors.purple},
      {'title': 'Policy', 'icon': Icons.description, 'color': Colors.teal},
    ];

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.5,
      children: items.map((item) {
        return Container(
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(item['icon'] as IconData, size: 32, color: item['color'] as Color),
              const SizedBox(height: 8),
              Text(item['title'] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class RiskGrid extends StatelessWidget {
  const RiskGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final risks = [
      {'level': 'Critical', 'count': 2, 'color': Colors.redAccent},
      {'level': 'Moderate', 'count': 5, 'color': Colors.orangeAccent},
      {'level': 'Low', 'count': 18, 'color': Colors.green},
    ];

    return GridView.custom(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 1,
        mainAxisSpacing: 12,
        childAspectRatio: 4.0,
      ),
      childrenDelegate: SliverChildBuilderDelegate(
        (BuildContext context, int index) {
          return Container(
            decoration: BoxDecoration(color: risks[index]['color'] as Color, borderRadius: BorderRadius.circular(12)),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(risks[index]['level'] as String, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                Text('${risks[index]['count']} Issues', style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
          );
        },
        childCount: risks.length,
      ),
    );
  }
}

class AssetListGrid extends StatelessWidget {
  const AssetListGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 2.5,
      ),
      itemCount: 16,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
          child: ListTile(
            leading: const Icon(Icons.dns, color: Color(0xFF1E3A8A)),
            title: Text('SRV-00${index + 1}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
            trailing: const Icon(Icons.check_circle, color: Colors.green, size: 16),
          ),
        );
      },
    );
  }
}

class EvidenceGalleryGrid extends StatelessWidget {
  const EvidenceGalleryGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.extent(
      maxCrossAxisExtent: 150,
      padding: const EdgeInsets.all(16),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      children: List.generate(12, (index) {
        return Container(
          decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(12)),
          child: const Center(child: Icon(Icons.camera_alt, color: Colors.grey)),
        );
      }),
    );
  }
}