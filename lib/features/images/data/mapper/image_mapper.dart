import '../../domain/model/entities/ image_entity.dart';
import '../response/image_response.dart';

class ImageMapper {
  static ImageEntity fromResponse(ImageResponse image) {
    return ImageEntity(
      id: image.id,
      user: image.user,
      imageUrl: image.imageUrl,
      imageSize: image.imageSize,
    );
  }

  static List<ImageEntity> fromApiResponse(List<ImageResponse> apiResponse) {
    return apiResponse.map(fromResponse).toList();
  }
}
