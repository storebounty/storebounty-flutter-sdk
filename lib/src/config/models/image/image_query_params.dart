enum EntityType {
  product,
  category,
  banner,
}

enum ImageSize {
  medium,
  resized,
}

class ImageQueryParams {
  final String entitiesId;
  final EntityType entity;
  final ImageSize size;

  const ImageQueryParams({
    required this.entitiesId,
    this.entity = EntityType.product,
    this.size = ImageSize.medium,
  });

  String get entityValue => entity.name;
  String get sizeValue => size.name;
}