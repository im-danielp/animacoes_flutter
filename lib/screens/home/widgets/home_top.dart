import 'package:animacoes_flutter/screens/home/widgets/category_view.dart';
import 'package:flutter/material.dart';

class HomeTop extends StatelessWidget {
  final Animation<double> containerGrow;

  const HomeTop({
    super.key,
    required this.containerGrow,
  });

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Container(
      height: screenSize.height * 0.35,
      decoration: BoxDecoration(
        color: Colors.black,
        image: DecorationImage(
          image: AssetImage('assets/images/mountain.png'),
          fit: .cover,
          opacity: 0.5,
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisAlignment: .spaceEvenly,
          children: [
            Text(
              'Bem-vindo, Daniel!',
              style: TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
            Container(
              alignment: .topRight,
              width: containerGrow.value * 120,
              height: containerGrow.value * 120,
              decoration: BoxDecoration(
                shape: .circle,
                image: DecorationImage(
                  image: AssetImage('assets/images/gato_de_gravata.jpg'),
                  fit: .cover,
                ),
              ),
              child: Container(
                width: containerGrow.value * 35,
                height: containerGrow.value * 35,
                margin: .only(left: 80),
                decoration: BoxDecoration(shape: .circle, color: Colors.blue[900]),
                child: Center(
                  child: Text(
                    '2',
                    style: TextStyle(
                      fontSize: containerGrow.value * 15,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            CategoryView(),
          ],
        ),
      ),
    );
  }
}
