class SliderModel {
  final String image;
  final String tag;
  final String title;

  SliderModel({
    required this.image,
    required this.tag,
    required this.title,
  });
}
final List<SliderModel> sliderList = [
  SliderModel(
    image:
    "assets/images/offer1.jpg",
    tag: "NEW",
    title: "Special Offer",
  ),
  SliderModel(
    image:"assets/images/offer2.jpg",
    tag: "HOT",
    title: "Burger Deal",
  ),
  SliderModel(
    image:"assets/images/offer3.jpg",
    tag: "SALE",
    title: "Pizza Offer",
  ),
];
