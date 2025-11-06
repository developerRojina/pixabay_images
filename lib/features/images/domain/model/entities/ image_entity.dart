import 'package:equatable/equatable.dart';

class ImageEntity extends Equatable {
  final int id;
  final String user;
  final String imageUrl;
  final int imageSize;

  const ImageEntity({
    required this.id,
    required this.user,
    required this.imageUrl,
    required this.imageSize,
  });

  @override
  List<Object?> get props => [id, user, imageUrl, imageSize];
}
