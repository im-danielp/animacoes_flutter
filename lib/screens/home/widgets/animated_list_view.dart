import 'package:animacoes_flutter/screens/home/widgets/list_data.dart';
import 'package:flutter/material.dart';

class AnimatedListView extends StatelessWidget {
  final Animation<EdgeInsets> listSlidePosition;

  const AnimatedListView({
    super.key,
    required this.listSlidePosition,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        ListData(
          title: 'Estudar Flutter',
          subTitle: 'Com o curso da Udemy',
          image: AssetImage('assets/images/gato_de_gravata.jpg'),
          margin: listSlidePosition.value * 4,
        ),
        ListData(
          title: 'Estudar Flutter 2',
          subTitle: 'Com o curso da Udemy 2',
          image: AssetImage('assets/images/gato_de_gravata.jpg'),
          margin: listSlidePosition.value * 3,
        ),
        ListData(
          title: 'Estudar Flutter 2',
          subTitle: 'Com o curso da Udemy 2',
          image: AssetImage('assets/images/gato_de_gravata.jpg'),
          margin: listSlidePosition.value * 2,
        ),
        ListData(
          title: 'Estudar Flutter 2',
          subTitle: 'Com o curso da Udemy 2',
          image: AssetImage('assets/images/gato_de_gravata.jpg'),
          margin: listSlidePosition.value * 1,
        ),
        ListData(
          title: 'Estudar Flutter 2',
          subTitle: 'Com o curso da Udemy 2',
          image: AssetImage('assets/images/gato_de_gravata.jpg'),
          margin: listSlidePosition.value * 0,
        ),
      ],
    );
  }
}
