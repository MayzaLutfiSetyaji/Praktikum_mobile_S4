import 'package:flutter/material.dart';
import 'package:news_app/news_services.dart';
import 'package:news_app/news_model.dart';

class NewsListScreen extends StatefulWidget {
  const NewsListScreen({super.key});

  @override
  State<NewsListScreen> createState() => _NewsListScreenState();
}

class _NewsListScreenState extends State<NewsListScreen> {
  final NewsServices _newsService = NewsServices();

  //Future yang menyimpan hasil pemanggilan API
  late Future<List<NewsModel>> _newsFuture;

  //Fungsi load akan dieksekusi saat halaman dibuka
  @override
  void initState() {
    super.initState();
    _loadNews();
  }

  //Memanggil API dan menyimpan hasilnya ke _articlesFuture
  void _loadNews() {
    setState(() {
      _newsFuture = _newsService.fetchSources();
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
