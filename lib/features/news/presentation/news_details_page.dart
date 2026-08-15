import 'package:flutter/material.dart';
import 'package:news_app/features/news/domain/models/news_model_entity.dart';

class NewsDetailsPage extends StatelessWidget {
  const NewsDetailsPage({
    super.key,
    required this.article,
  });

  final NewsEntity article;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),

                // Кнопка назад
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(
                    Icons.arrow_back,
                    size: 26,
                  ),
                ),

                const SizedBox(height: 12),

                // Изображение
                Center(
                  child: Hero(
                    tag: article,
                    child: Container(
                      width: 230,
                      height: 300,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE3E5EA),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: _ArticleImage(
                        article: article,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Заголовок
                Text(
                  article.title,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF242424),
                    height: 1.15,
                  ),
                ),

                const SizedBox(height: 8),

                // Автор
                Text(
                  article.author.isEmpty
                      ? 'Unknown author'
                      : article.author,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Color(0xFF777777),
                  ),
                ),

                const SizedBox(height: 24),

                // Информация
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _InfoItem(
                        title: 'Author',
                        value: article.author.isEmpty
                            ? '-'
                            : article.author,
                      ),
                    ),
                    Expanded(
                      child: _InfoItem(
                        title: 'Published',
                        value: _formatDate(
                          article.publishedAt,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // Description
                const Text(
                  'Description',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF999999),
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  article.description.isEmpty
                      ? 'No description'
                      : article.description,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Color(0xFF444444),
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 24),

                // Content
                const Text(
                  'Content',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF999999),
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  article.content.isEmpty
                      ? 'No content'
                      : article.content,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Color(0xFF444444),
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 24),

                // URL
                const Text(
                  'Article URL',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF999999),
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  article.url,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.blue,
                    height: 1.4,
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}.'
        '${date.month.toString().padLeft(2, '0')}.'
        '${date.year}';
  }
}

class _InfoItem extends StatelessWidget {
  const _InfoItem({
    required this.title,
    required this.value,
  });

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF999999),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xFF242424),
            ),
          ),
        ],
      ),
    );
  }
}

class _ArticleImage extends StatelessWidget {
  const _ArticleImage({
    required this.article,
  });

  final NewsEntity article;

  @override
  Widget build(BuildContext context) {
    if (article.urlToImage.isEmpty) {
      return const Center(
        child: Icon(
          Icons.image_not_supported_outlined,
          size: 45,
        ),
      );
    }

    return Image.network(
      article.urlToImage,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) {
        return const Center(
          child: Icon(
            Icons.image_not_supported_outlined,
            size: 45,
          ),
        );
      },
    );
  }
}