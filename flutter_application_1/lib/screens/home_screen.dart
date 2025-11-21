import 'package:flutter/material.dart';
import '../models/news_item.dart';
import '../widgets/news_card.dart';

class HomeScreen extends StatelessWidget {
  final List<NewsItem> news = [
    NewsItem(
      title: "Bienvenido a la Aplicación de Noticias",
      imageUrl: "https://images.vexels.com/media/users/3/144598/raw/96a2d7aa32ed86c5e4bd089bdfbd341c-encabezado-de-banner-de-noticias-de-ultima-hora.jpg",
      description: "Aquí encontrarás noticias de Deportes, Tecnología y Entretenimiento.",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: news.length,
      itemBuilder: (context, index) => NewsCard(item: news[index]),
    );
  }
}
