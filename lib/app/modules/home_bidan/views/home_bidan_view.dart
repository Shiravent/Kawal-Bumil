import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:kawal_bumil/app/modules/bumil-list-bidan/views/bumil_list_bidan_view.dart';

import '../controllers/home_bidan_controller.dart';

class HomeBidanViews extends GetView<HomeBidanController> {
  const HomeBidanViews({super.key});

  static const pages = [HomeBidanView(), BumilListBidanView()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => SafeArea(
          child: IndexedStack(
            index: controller.navIndex.value,
            children: pages,
          ),
        ),
      ),

      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.navIndex.value,
          onTap: (value) => controller.navIndex.value = value,
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.home_rounded),
              label: 'Beranda',
            ),

            BottomNavigationBarItem(
              icon: const Icon(Icons.person_2_rounded),
              label: 'Bumil',
            ),
          ],
        ),
      ),
    );
  }
}

class HomeBidanView extends GetView<HomeBidanController> {
  const HomeBidanView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('HomeBidanView'), centerTitle: true),
      body: const Center(
        child: Text('HomeBidanView is working', style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
