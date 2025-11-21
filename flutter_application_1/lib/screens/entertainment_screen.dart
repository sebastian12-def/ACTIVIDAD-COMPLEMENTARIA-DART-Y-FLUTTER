import 'package:flutter/material.dart';
import '../models/news_item.dart';
import '../widgets/news_card.dart';

class EntertainmentScreen extends StatelessWidget {
  final List<NewsItem> entertainmentNews = [
    NewsItem(
      title: "Nueva película anunciada",
      imageUrl: "https://cdn.pixabay.com/photo/2016/06/03/12/42/popcorn-1433332_1280.jpg",
      description: "El tráiler ya está disponible y emocionó a los fans.",
    ),
    NewsItem(
      title: "Concierto internacional",
      imageUrl: "https://s3.amazonaws.com/rtvc-assets-qa-sistemasenalcolombia.gov.co/noticias/cdle-internacionales.jpg",
      description: "Un artista global anuncia su gira mundial.",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: entertainmentNews.length,
      itemBuilder: (context, index) => NewsCard(item: entertainmentNews[index]),
    );
  }
}
