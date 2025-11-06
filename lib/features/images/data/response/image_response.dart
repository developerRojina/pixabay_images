class ImageResponse {
  final int id;
  final String user;
  final String imageUrl;
  final int imageSize;

  ImageResponse({
    required this.id,
    required this.user,
    required this.imageUrl,
    required this.imageSize,
  });

  factory ImageResponse.fromJson(Map<String, dynamic> json) {
    return ImageResponse(
      id: json['id'],
      user: json['user'],
      imageUrl: json['webformatURL'],
      imageSize: json['imageSize'],
    );
  }

  ImageResponse toEntity() {
    return ImageResponse(
      id: id,
      user: user,
      imageUrl: imageUrl,
      imageSize: imageSize,
    );
  }
}
