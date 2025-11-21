class VideoPlatform {
  Map<String, int> videos;
  int subscribers;

  VideoPlatform({
    required this.videos,
    required this.subscribers,
  });

  void uploadVideo(String title, int duration) {
    videos[title] = duration;
  }

  void removeVideo(String title) {
    videos.remove(title);
  }

  void displayVideos() {
    print("Lista de videos:");
    videos.forEach((title, duration) {
      print("$title → $duration minutos");
    });
  }
}
