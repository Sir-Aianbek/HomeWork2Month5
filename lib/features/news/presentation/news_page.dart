import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/di/service_locator.dart';
import 'package:news_app/features/news/domain/models/news_model_entity.dart';
import 'package:news_app/features/news/presentation/bloc/news_bloc.dart';

import 'news_details_page.dart';
import 'widgets/everything_news_tile.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<NewsBloc>()
        ..add(
          GetNewsEvent(),
        ),
      child: Scaffold(
        body: Center(
          child: BlocBuilder<NewsBloc, NewsState>(
            builder: (context, state) {
              if (state is LoadedNewsState) {
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: state.news.length,
                  itemBuilder: (context, index) {
                    final NewsEntity news = state.news[index];

                    return Padding(
                      padding: const EdgeInsets.only(
                        bottom: 12,
                      ),
                      child: EverythingNewsTile(
                        article: news,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return NewsDetailsPage(
                                  article: news,
                                );
                              },
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              }

              if (state is ErrorNewsState) {
                return Center(
                  child: Text(
                    state.message,
                  ),
                );
              }

              return const CircularProgressIndicator.adaptive();
            },
          ),
        ),
      ),
    );
  }
}