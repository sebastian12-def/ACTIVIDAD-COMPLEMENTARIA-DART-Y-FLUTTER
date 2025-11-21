import 'package:flutter/material.dart';
import '../models/news_item.dart';
import '../widgets/news_card.dart';

class SportsScreen extends StatelessWidget {
  final List<NewsItem> sportsNews = [
    NewsItem(
      title: "Final de Champions League",
      imageUrl: "https://espnpressroom.com/latinamerica/files/2025/05/ESPN_D_UCL_Final_PR2025--1024x576.jpg",
      description: "El partido más esperado del año se juega este fin de semana.",
    ),
    NewsItem(
      title: "Nuevo récord mundial",
      imageUrl: "https://cdn.pixabay.com/photo/2021/02/04/15/56/shoe-5981770_1280.jpg",
      description: "Un atleta rompe una marca histórica.",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: sportsNews.length,
      itemBuilder: (context, index) => NewsCard(item: sportsNews[index]),
    );
  }
}
