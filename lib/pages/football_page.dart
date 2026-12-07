import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latihan_flutter/controllers/football_ctr.dart';
import 'package:latihan_flutter/routes/routes.dart';

class FootballPage extends GetView<FootballCtr> {
  const FootballPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.canPop(context)
              ? Get.back()
              : Get.offAllNamed(Routes.kalkulator),
        ),
        title: const Text('List Players'),
      ),
      body: ListView.builder(
        itemCount: controller.players.length,
        itemBuilder: (context, index) {
          final p = controller.players[index];
          return Card(
            child: ListTile(
              title: Text(p.name),
              subtitle: Text('${p.position} · ${p.team}'),
            ),
          );
        },
      ),
    );
  }
}
