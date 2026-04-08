import 'package:flutter/material.dart';

class CategoryView extends StatefulWidget {
  const CategoryView({super.key});

  @override
  State<CategoryView> createState() => _CategoryViewState();
}

class _CategoryViewState extends State<CategoryView> {
  int cIndex = 0;
  final List categories = ['ESTUDOS', 'TAREFAS', 'AFAZERES', 'ROTINAS'];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded),
          color: Colors.white,
          disabledColor: Colors.white24,
          onPressed: cIndex == 0 ? null : () => setState(() => cIndex--),
        ),
        Text(
          categories[cIndex],
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        IconButton(
          icon: Icon(Icons.arrow_forward_ios_rounded),
          color: Colors.white,
          disabledColor: Colors.white24,
          onPressed: cIndex == categories.length - 1 ? null : () => setState(() => cIndex++),
        ),
      ],
    );
  }
}
