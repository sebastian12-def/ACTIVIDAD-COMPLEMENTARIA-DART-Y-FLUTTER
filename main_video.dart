import 'video.dart';

void main() {
  VideoPlatform vp = VideoPlatform(
    videos: {},
    subscribers: 1500,
  );

  vp.uploadVideo("Introducción a Dart", 10);
  vp.uploadVideo("Flutter Widgets", 25);

  vp.displayVideos();

  vp.removeVideo("Introducción a Dart");

  print("\nLuego de eliminar un video:\n");
  vp.displayVideos();
}
