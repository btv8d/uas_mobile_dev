import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uas_mobile_dev/controllers/league_controller.dart';
import 'package:uas_mobile_dev/models/team_model.dart';

class FeatPage extends StatelessWidget {
  const FeatPage({super.key});

  @override
  Widget build(BuildContext context) {
    final LeagueController controller = Get.put(LeagueController());

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "English Premier League",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: controller.fetchTeams,
            icon: const Icon(Icons.refresh),
            tooltip: "Muat Ulang",
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (controller.errorMessage.value.isNotEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    controller.errorMessage.value,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.red),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: controller.fetchTeams,
                    child: const Text("Coba Lagi"),
                  ),
                ],
              ),
            ),
          );
        }

        if (controller.teams.isEmpty) {
          return const Center(
            child: Text("Data klub tidak ditemukan."),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.teams.length,
          itemBuilder: (context, index) {
            final Team team = controller.teams[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 2,
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                leading: SizedBox(
                  width: 48,
                  height: 48,
                  child: team.strBadge.isNotEmpty
                      ? Image.network(
                          team.strBadge,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => const Icon(
                            Icons.sports_soccer,
                            size: 32,
                            color: Colors.blue,
                          ),
                        )
                      : const Icon(
                          Icons.sports_soccer,
                          size: 32,
                          color: Colors.blue,
                        ),
                ),
                title: Text(
                  team.strTeam,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                subtitle: Text(
                  team.strStadium.isNotEmpty ? team.strStadium : "Stadion tidak diketahui",
                  style: TextStyle(color: Colors.grey[700], fontSize: 13),
                ),
                onTap: () => controller.showTeamDetail(team),
              ),
            );
          },
        );
      }),
    );
  }
}