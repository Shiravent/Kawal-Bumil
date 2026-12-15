import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/bumil_list_bidan_controller.dart';

class BumilListBidanView extends GetView<BumilListBidanController> {
  const BumilListBidanView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BumilListBidanView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'BumilListBidanView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
