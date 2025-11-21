import 'package:flutter/material.dart';
import '../models/news_item.dart';
import '../widgets/news_card.dart';

class TechScreen extends StatelessWidget {
  final List<NewsItem> techNews = [
    NewsItem(
      title: "Nuevo smartphone lanzado",
      imageUrl: "https://fotografias.lasexta.com/clipping/cmsimages01/2025/01/03/3AC51DAB-ABD3-4E79-8D1B-D21E314D8C8D/nuevo-hmd-key_69.jpg?crop=1300,731,x0,y8&width=1280&height=720&optimize=low&format=jpg",
      description: "La última generación de teléfonos ya está disponible.",
    ),
    NewsItem(
      title: "IA revoluciona la industria",
      imageUrl: "https://media.istockphoto.com/id/1334591614/photo/man-using-digital-tablet-online-connect-to-internet-banking-currency-exchange-online-shopping.jpg?s=612x612&w=is&k=20&c=L3jyLgr9Hea5sty0QgBBx0nkOGp1NQ6uRitdbM5jimI=",
      description: "La inteligencia artificial ahora es más avanzada.",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: techNews.length,
      itemBuilder: (context, index) => NewsCard(item: techNews[index]),
    );
  }
}
