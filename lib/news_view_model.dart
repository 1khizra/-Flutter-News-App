import 'package:newsapp_project/categories_news_model.dart';
import 'package:newsapp_project/news_channel_headlines_model.dart';
import 'package:newsapp_project/news_repository.dart';

class NewsViewModel {
  final rep = NewsRepository();

  Future<NewsChannelsHeadlinesModel> fetchNewsChannelsApi(
      String channelName) async {
    final response = await rep.fetchNewsChannelsApi(channelName);

    return response;
  }

  Future<CategoriesNewsModel> fetchCategoriesNewsApi(String category) async {
    final response = await rep.fetchNCategoriesNewsApi(category);

    return response;
  }
}
