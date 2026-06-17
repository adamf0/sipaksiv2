import 'package:flutter/material.dart';
import 'package:sipaksi/ShareKernel/Component/EmptyCircle.dart';
import 'package:sipaksi/ShareKernel/Component/ExtraCircle.dart';

class Person {
  final String name;
  Person(this.name);
}

class CirclePersonStack extends StatelessWidget {
  final List<Person> people;
  final double size;
  final int maxDisplayed;
  final double overlap;
  final Color borderColor;
  final double borderWidth;
  final Color backgroundColor;
  final Color iconColor;

  const CirclePersonStack({
    super.key,
    required this.people,
    this.size = 44,
    this.maxDisplayed = 5,
    this.overlap = -14,
    this.borderColor = Colors.white,
    this.borderWidth = 2,
    this.backgroundColor = Colors.blue,
    this.iconColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    final displayCount =
        people.length <= maxDisplayed ? people.length : maxDisplayed - 1;
    final extra = people.length - displayCount;

    List<Widget> stackChildren = [];

    for (int i = 0; i < displayCount; i++) {
      final left = i * (size + overlap);
      stackChildren.add(Positioned(
        left: left,
        child: Tooltip(
          message: people[i].name,
          child: InkWell(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(people[i].name)),
              );
            },
            child: _buildCircleIcon(),
          ),
        ),
      ));
    }

    // kalau ada sisa lebih dari maxDisplayed - tampilkan +N
    if (extra > 0) {
      final left = displayCount * (size + overlap);
      stackChildren.add(Positioned(
        left: left,
        child: ExtraCircle(
          size: size,
          text: '+$extra',
          strokeWidth: borderWidth,
          color: Colors.grey,
        ),
      ));
    }
    if (people.isEmpty) {
      stackChildren.add(Positioned(
        left: 0,
        child: EmptyCircle(
          size: size,
          strokeWidth: borderWidth,
          color: Colors.grey,
        ),
      ));
    }

    final totalItems = displayCount + (extra > 0 ? 1 : 0);
    double width =
        totalItems == 0 ? 0 : size + (totalItems - 1) * (size + overlap);

    return SizedBox(
      width: width,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: stackChildren,
      ),
    );
  }

  Widget _buildCircleIcon() {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
        border: Border.all(color: borderColor, width: borderWidth),
      ),
      child: Icon(Icons.person, size: size * 0.6, color: iconColor),
    );
  }
}
