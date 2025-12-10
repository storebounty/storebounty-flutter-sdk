class ProductsQueryParams {
  final int page;
  final int size;
  final String? collectionId;
  final String? categoryId;
  final String? q;

  const ProductsQueryParams({
    this.page = 0,
    this.size = 20,
    this.collectionId,
    this.categoryId,
    this.q,
  });

  Map<String, String> toQueryParams() {
    final params = <String, String>{
      'page': page.toString(),
      'size': size.toString(),
    };
    if (collectionId != null) {
      params['collectionId'] = collectionId!;
    }
    if (categoryId != null) {
      params['categoryId'] = categoryId!;
    }
    if (q != null) {
      params['q'] = q!;
    }
    return params;
  }
}