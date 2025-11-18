import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../domains/model/pageination/Results.dart';

class Items extends StatelessWidget {
  Items({super.key, required this.item});
  final Results item;

  @override
  Widget build(BuildContext context) {
    final discount = item.runningEditionDetails?.discount;
    final discountPrice = item.runningEditionDetails?.discountPrice;
    final mainPrice = item.runningEditionDetails?.mainPrice;

/*    double? discountPercent;
    if (discountPrice != null && mainPrice != null) {
      final double main = double.tryParse(mainPrice.toString()) ?? 0;
      final double discount = double.tryParse(discountPrice.toString()) ?? 0;

      if (main > 0) {
        discountPercent = ((main - discount) / main) * 100;
      }
    }*/


    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 3,
      child: Container(
        height: 300, // fix height
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Book Image
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                    child: CachedNetworkImage(
                      imageUrl: item.image ?? "",
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      memCacheWidth: 300,
                      memCacheHeight: 400,
                      placeholder: (context, url) => Shimmer.fromColors(
                        baseColor: Colors.grey.shade300,
                        highlightColor: Colors.grey.shade100,
                        child: Container(
                          color: Colors.grey,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      ),
                      errorWidget: (context, url, error) =>
                      const Icon(Icons.image, size: 50),
                    ),
                  ),
                  // Discount Badge
                  if (discount != null)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.redAccent,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          "$discount% OFF",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Book Info
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Book Name
                  Center(
                    child: Text(
                      item.name ?? "No Name",
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const SizedBox(height: 4),

                  // Price Logic
                  if (discountPrice != null && mainPrice != null)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min, // <-- Add this
                      children: [
                        Text(
                          "৳$mainPrice",
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                            decoration: TextDecoration.lineThrough,
                          ),
                          overflow: TextOverflow.ellipsis, // <-- Add this
                        ),
                        const SizedBox(width: 6),
                        Text(
                          "৳$discountPrice",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis, // <-- Add this
                        ),
                      ],
                    )
                  else if (mainPrice != null)
                    Text(
                      "৳$mainPrice",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis, // <-- Add this
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

