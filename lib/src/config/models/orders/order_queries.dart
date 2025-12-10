class OrdersQueryParams {
  final int page;
  final int size;
  final String? status;

  const OrdersQueryParams({
    this.page = 0,
    this.size = 20,
    this.status,
  });

  Map<String, String> toQueryParams() {
    final params = <String, String>{
      'page': page.toString(),
      'size': size.toString(),
    };
    if (status != null) {
      params['status'] = status!;
    }
    return params;
  }
}