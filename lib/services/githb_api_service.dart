import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/env.dart';
import '../data/models/user_model.dart';
import '../data/models/repo_model.dart';

class SearchUsersResponse {
  final int totalCount;
  final bool incompleteResults;
  final List<UserModel> items;

  const SearchUsersResponse({
    required this.totalCount,
    required this.incompleteResults,
    required this.items,
  });
}

class GithubApiService {
  final http.Client httpClient;

  GithubApiService({http.Client? httpClient}) : httpClient = httpClient ?? http.Client();

  Map<String, String> _buildHeaders() {
    final headers = <String, String>{
      'Accept': 'application/vnd.github+json',
      'X-GitHub-Api-Version': '2022-11-28',
      'User-Agent': 'getxdemo',
    };
    if (Env.githubToken.isNotEmpty) {
      headers['Authorization'] = 'Bearer ${Env.githubToken}';
    }
    return headers;
  }

  Uri _uri(String path, [Map<String, dynamic>? queryParameters]) {
    return Uri.parse(Env.githubApiBase).replace(
      path: path,
      queryParameters: queryParameters?.map((k, v) => MapEntry(k, '$v')),
    );
  }

  Future<SearchUsersResponse> searchUsers(
    String query, {
    int page = 1,
    int perPage = 30,
  }) async {
    final uri = _uri(
      '/search/users',
      {
        'q': query,
        'page': page,
        'per_page': perPage,
      },
    );
    final res = await httpClient.get(uri, headers: _buildHeaders());
    if (res.statusCode != 200) {
      throw Exception('GitHub search failed: ${res.statusCode} ${res.body}');
    }
    final Map<String, dynamic> body = json.decode(res.body) as Map<String, dynamic>;
    final items = (body['items'] as List<dynamic>? ?? <dynamic>[])
        .map((e) => UserModel.fromSearchJson(e as Map<String, dynamic>))
        .toList();
    return SearchUsersResponse(
      totalCount: body['total_count'] as int? ?? 0,
      incompleteResults: body['incomplete_results'] as bool? ?? false,
      items: items,
    );
  }

  Future<UserModel> getUser(String username) async {
    final uri = _uri('/users/$username');
    final res = await httpClient.get(uri, headers: _buildHeaders());
    if (res.statusCode != 200) {
      throw Exception('GitHub user fetch failed: ${res.statusCode} ${res.body}');
    }
    final Map<String, dynamic> body = json.decode(res.body) as Map<String, dynamic>;
    return UserModel.fromJson(body);
  }

  Future<List<RepoModel>> getUserRepos(
    String username, {
    int page = 1,
    int perPage = 30,
    String sort = 'updated',
  }) async {
    final uri  = _uri(
      '/users/$username/repos',
      {
        'sort': sort,
        'page': page,
        'per_page': perPage,
      },
    );
    final res = await httpClient.get(uri, headers: _buildHeaders());
    if (res.statusCode != 200) {
      throw Exception('GitHub repos fetch failed: ${res.statusCode} ${res.body}');
    }
    final List<dynamic> body = json.decode(res.body) as List<dynamic>;
    return body.map((e) => RepoModel.fromJson(e as Map<String, dynamic>)).toList();
  }
}


