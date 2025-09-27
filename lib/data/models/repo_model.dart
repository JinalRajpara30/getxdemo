class RepoModel {
  final int id;
  final String name;
  final String fullName;
  final String? description;
  final String? language;
  final int stargazersCount;
  final int forksCount;
  final String htmlUrl;
  final String ownerLogin;

  const RepoModel({
    required this.id,
    required this.name,
    required this.fullName,
    required this.stargazersCount,
    required this.forksCount,
    required this.htmlUrl,
    required this.ownerLogin,
    this.description,
    this.language,
  });

  factory RepoModel.fromJson(Map<String, dynamic> json) {
    final owner = (json['owner'] as Map<String, dynamic>?) ?? <String, dynamic>{};
    return RepoModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      fullName: json['full_name'] as String? ?? '',
      description: json['description'] as String?,
      language: json['language'] as String?,
      stargazersCount: json['stargazers_count'] as int? ?? 0,
      forksCount: json['forks_count'] as int? ?? 0,
      htmlUrl: json['html_url'] as String? ?? '',
      ownerLogin: owner['login'] as String? ?? '',
    );
  }
}


