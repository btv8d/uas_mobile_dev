import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:uas_mobile_dev/models/team_model.dart';

class LeagueController extends GetxController {
  final String apiUrl =
      "https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=English%20Premier%20League";

  var isLoading = false.obs;
  var errorMessage = "".obs;
  var teams = <Team>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchTeams();
  }

  Future<void> fetchTeams() async {
    try {
      isLoading.value = true;
      errorMessage.value = "";

      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final parsed = premierLeagueModelFromJson(response.body);
        teams.assignAll(parsed.teams);
      } else {
        errorMessage.value = "Gagal memuat data (Kode: ${response.statusCode})";
      }
    } catch (e) {
      errorMessage.value = "Terjadi kesalahan saat mengambil data: $e";
    } finally {
      isLoading.value = false;
    }
  }

  void showTeamDetail(Team team) {
    Get.dialog(
      AlertDialog(
        title: Row(
          children: [
            if (team.strBadge.isNotEmpty)
              Image.network(
                team.strBadge,
                width: 36,
                height: 36,
                errorBuilder: (_, __, ___) => const Icon(Icons.shield),
              ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                team.strTeam,
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Stadion: ${team.strStadium.isNotEmpty ? team.strStadium : '-'}",
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 10),
              Text(
                team.strDescriptionEn.isNotEmpty
                    ? team.strDescriptionEn
                    : "Deskripsi klub belum tersedia.",
                maxLines: 8,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 13),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("Tutup"),
          ),
        ],
      ),
    );
  }
}