import 'package:flutter/material.dart';

class HourlyForCaseItem extends StatelessWidget {
  final String time;
  final String temprature;
  final IconData icon;
  const HourlyForCaseItem({super.key,
  required this.icon,
  required this. temprature,
  required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
                    elevation: 6,
                    child: Container(
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12)
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child:  Column(
                          children: [
                            Text(time,style: const TextStyle(fontSize: 16,fontWeight: FontWeight.bold),maxLines: 1,
                            overflow: TextOverflow.ellipsis,),
                            const SizedBox(height: 8,),
                            Icon(icon,size: 40),
                              const SizedBox(height: 8,),
                             Text(temprature),
                          ],
                        ),
                      ),
                    ),
                  );
  }
}