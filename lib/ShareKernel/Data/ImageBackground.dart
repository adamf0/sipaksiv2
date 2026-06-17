import 'dart:math';

class ImageBackground {
  ImageBackground();

  String getRandomImageAsset() {
    List<String> list = [
      "assets/default.png",
      "assets/hukum.jpg",
      "assets/kimia.jpg",
      "assets/mtk.png",
      "assets/sosial.jpg",
      "assets/teknik.jpg",
      "assets/teknologi.jpg",
    ];

    return list[Random().nextInt(list.length)];
  }

  String getRandomAvatarAsset(bool isMale) {
    List<String> listMan = [
      "assets/man1.jpg",
      "assets/man2.jpg",
    ];
    List<String> listGirl = [
      "assets/girl.jpeg",
    ];

    return isMale ? listMan[Random().nextInt(listMan.length)] : listGirl[0];
  }
}
