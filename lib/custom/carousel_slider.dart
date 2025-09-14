// ignore_for_file: invalid_use_of_protected_member

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getwidget/components/carousel/gf_carousel.dart';
import 'package:rummy/repository/banner.dart';

class Carousel extends StatefulWidget {
  final double height;
  final String position;
  final List<Widget>? children;
  const Carousel({
    super.key,
    required this.height,
    this.children,
    required this.position,
  });

  @override
  State<Carousel> createState() => _CarouselState();
}

class _CarouselState extends State<Carousel> {
  RxList<String> imageList = [
    "https://cdn.pixabay.com/photo/2017/12/03/18/04/christmas-balls-2995437_960_720.jpg",
    "https://cdn.pixabay.com/photo/2017/12/13/00/23/christmas-3015776_960_720.jpg",
    "https://cdn.pixabay.com/photo/2019/12/19/10/55/christmas-market-4705877_960_720.jpg",
    "https://cdn.pixabay.com/photo/2019/12/20/00/03/road-4707345_960_720.jpg",
    "https://cdn.pixabay.com/photo/2019/12/22/04/18/x-mas-4711785__340.jpg",
    "https://cdn.pixabay.com/photo/2016/11/22/07/09/spruce-1848543__340.jpg"
  ].obs;

  // getDisplayBanners() {
  //   imageList.value.clear();
  //   for (var value in bannerData!.banners!) {
  //     if (value.bannerPosition == widget.position) {
  //       log("banner image is ${value.bannerImage!.toList().toString()}");
  //       imageList.value.addAll(value.bannerImage!);
  //     }
  //   }
  //   log("imageList is ${imageList.toList().toString()}");
  // }
  getDisplayBanners() {
    if (bannerData == null || bannerData!.banners == null) {
      log("bannerData or its banners are null");
      return;
    }

    imageList.value.clear();
    for (var value in bannerData!.banners!) {
      if (value.bannerPosition == widget.position) {
        if (value.bannerImage != null) {
          log("banner image is ${value.bannerImage!.toList().toString()}");
          imageList.value.addAll(value.bannerImage!);
        } else {
          log("No banner images available for position ${widget.position}");
        }
      }
    }

    log("imageList is ${imageList.toList().toString()}");
  }

  @override
  void initState() {
    super.initState();
    getDisplayBanners();
    imageList.refresh();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => GFCarousel(
        hasPagination: true,
        autoPlay: true,
        viewportFraction: 0.9,
        enlargeMainPage: true,
        items: widget.children ??
            imageList.map(
              (url) {
                return Container(
                  margin: const EdgeInsets.all(8.0),
                  width: 400,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(
                      Radius.circular(5.0),
                    ),
                    child: Image.network(
                      url,
                      fit: BoxFit.fill,
                      width: 1000.0,
                      height: widget.height,
                    ),
                  ),
                );
              },
            ).toList(),
        onPageChanged: (index) {
          setState(() {
            index;
          });
        },
      ),
    );
  }
}
