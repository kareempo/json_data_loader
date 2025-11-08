class JsonSource {
  final String pathOrUrl;
  final bool isAsset;
  final bool isNetwork;

  const JsonSource._({required this.pathOrUrl, required this.isAsset, required this.isNetwork});

  factory JsonSource.asset(String path) => JsonSource._(pathOrUrl: path, isAsset: true, isNetwork: false);
  factory JsonSource.network(String url) => JsonSource._(pathOrUrl: url, isAsset: false, isNetwork: true);
}
