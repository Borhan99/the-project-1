import 'package:flutter/material.dart';
import '../../domain/models/entities/medical_model.dart';

class HospitalCard extends StatelessWidget {
  final MedicalModel hospital; 

  const HospitalCard({super.key, required this.hospital});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.65,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          Expanded(
            flex: 3,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(8),
              ),
              child: hospital.image != null
                  ? Image.network(
                      hospital.image!,

                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Container(color: Colors.grey[200]),
                    )
                  : Container(color: Colors.grey[200]),
            ),
          ),
          
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    hospital.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      fontFamily: "inter",
                      color: Color(0xFF4B5563),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 14,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          hospital.location.toString(),
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        "${hospital.rating}.0",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          fontFamily: "inter",
                          color: Color(0xFF6B7280),
                        ),
                      ),

                      const SizedBox(width: 4),
                      ...List.generate(
                        5,
                        (index) => Icon(
                          Icons.star,
                          size: 12,
                          color: index < hospital.rating
                              ? Colors.amber
                              : Colors.grey[300],
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        "( ${hospital.reviewsCount} Reviews )",
                        style: const TextStyle(
                          fontWeight: FontWeight.w100,
                          fontSize: 12,
                          fontFamily: "inter",
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                  
                  Expanded(child: Divider(color: Color(0xFFE5E7EB))),
                  
                  SizedBox(
                    
                    
                    child: Row(
                      children: [
                        
                        Builder(
                          builder: (context) {
                            return Expanded(
                              child: SizedBox(
                                height: 16,
                                width: 16,
                                child: Image.asset(
                                  "assets/images/routing.png",
                                  height: 5,
                                  width: 5,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            );
                          },
                        ),
                        SizedBox(width: 2),
                        Text(
                          hospital.distance,
                          style: const TextStyle(
                            fontWeight: FontWeight.w100,
                            fontSize: 10,
                            fontFamily: "inter",
                            color: Color(0xFF6B7280),
                          ),
                        ),
                        SizedBox(width: 75),
                        
                        
                        
                        
                        
                        Builder(
                          builder: (context) {
                            return Expanded(
                              child: SizedBox(
                                height: 15,
                                width: 15,
                                child: Image.asset(
                                  "assets/images/hospital.png",
                                  height: 5,
                                  width: 5,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            );
                          },
                        ),
                        SizedBox(width: 2),
                        Text(
                          "Hospital",
                          style: const TextStyle(
                            fontWeight: FontWeight.w100,
                            fontSize: 10,
                            fontFamily: "inter",
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
