

import 'package:image_picker/image_picker.dart';
import 'package:teslo_app_renovate/features/shared/infrastructure/services/camera_gallery_services.dart';

class CameraGalleryServicesImpl extends CameraGalleryServices{

  final ImagePicker _picker = ImagePicker();

  @override
  Future<String?> selectPhoto() async {
    final XFile? photo = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if ( photo == null ) return null;

    print('Photo path: ${photo.path}');

    return photo.path;
  }

  @override
  Future<String?> takePhoto() async {
    final XFile? photo = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
      preferredCameraDevice: CameraDevice.rear,
    );

    if (photo == null) return null;

    print('Photo path: ${photo.path}');

    return photo.path;

  }

}