/*
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../domains/model/pageination/Results.dart';
import '../../domains/repo/home_repo.dart';

class HomeController extends GetxController {
  final HomeRepo homeRepo;
  HomeController( this.homeRepo);

  var resultsList = <Results>[].obs;
  var nextPageUrl = Rx<String?>(null);
  var isLoading = false.obs;
  var isMoreLoading = false.obs;

  final scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    fetchData();

    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent &&
          nextPageUrl.value != null &&
          !isMoreLoading.value) {
        fetchMore();
      }
    });
  }

  Future<void> fetchData() async {
    isLoading.value = true;

    final result = await homeRepo.getData(nextPageUrl.value);
    result.fold(
          (failure) => print("❌ Error: ${failure.message}"),
          (page) {
        resultsList.assignAll(page.results ?? []);
        nextPageUrl.value = page.next;
      },
    );

    isLoading.value = false;
  }

  Future<void> fetchMore() async {
    if (nextPageUrl.value == null) return;

    isMoreLoading.value = true;

    final result = await homeRepo.getData(nextPageUrl.value);
    result.fold(
          (failure) => print("❌ Error: ${failure.message}"),
          (page) {
        resultsList.addAll(page.results ?? []);
        nextPageUrl.value = page.next;
      },
    );

    isMoreLoading.value = false;
  }
}
*/

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domains/model/pageination/Results.dart';
import '../../domains/repo/home_repo.dart';

class HomeController extends GetxController {
  final HomeRepo homeRepo;
  HomeController(this.homeRepo);

  var resultsList = <Results>[].obs;
  var nextPageUrl = Rx<String?>(null);
  var isLoading = false.obs;
  var isMoreLoading = false.obs;

  final scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    fetchData();

    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 100 &&
          nextPageUrl.value != null &&
          !isMoreLoading.value) {
        fetchMore();
      }
    });
  }

  // Initial load
  Future<void> fetchData() async {
    isLoading.value = true;
    try {
      final result = await homeRepo.getData(nextPageUrl.value);
      result.fold(
            (failure) => print("❌ Error: ${failure.message}"),
            (page) {
          resultsList.assignAll(page.results ?? []);
          nextPageUrl.value = page.next;
        },
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Pagination fetch
  Future<void> fetchMore() async {
    if (nextPageUrl.value == null) return;

    isMoreLoading.value = true;
    try {
      final result = await homeRepo.getData(nextPageUrl.value);
      result.fold(
            (failure) => print("❌ Error: ${failure.message}"),
            (page) {
          resultsList.addAll(page.results ?? []);
          nextPageUrl.value = page.next;
        },
      );
    } finally {
      isMoreLoading.value = false;
    }
  }
}

