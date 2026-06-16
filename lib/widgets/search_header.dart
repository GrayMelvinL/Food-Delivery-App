import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

class SearchHeader extends StatelessWidget {
  final VoidCallback onTap;

  const SearchHeader({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.09,
      child: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              color: kOrange,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
          ),
          Positioned(
            left: 15,
            right: 15,
            top: 12,
            child: GestureDetector(
              onTap: onTap,
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(left: 18),
                        child: Text(
                          'Search',
                          style: TextStyle(color: Colors.black45),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(right: 8),
                      child: Icon(Icons.search, color: kOrange),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
