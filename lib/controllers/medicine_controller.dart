import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:medicine_reminder/data/model/medicine_model.dart';
import 'package:medicine_reminder/services/notification_services.dart';

class MedicineController extends GetxController {
  RxList<MedicineModel> medicineList = <MedicineModel>[].obs;
  final nameController = TextEditingController();
  final doseController = TextEditingController();
  var selectedTime = Rxn<DateTime>();

  late Box<MedicineModel> medicineBox;

  @override
  void onInit() {
    super.onInit();
    medicineBox = Hive.box<MedicineModel>('medicines');
    loadMedicine();
  }

  void updateSelectedTime(DateTime time) {
    selectedTime.value = time;
  }

  void loadMedicine() {
    // sort them by time
    List<MedicineModel> items = medicineBox.values.toList();
    items.sort((a, b) => a.time.compareTo(b.time));
    medicineList.assignAll(items);
  }


  Future<void> addMedicine(MedicineModel medicine) async {
   
    await medicineBox.add(medicine);

    NotificationService.scheduleNotification(
      medicine.id,
      "Medicine Reminder \u{1F48A}",
      "Time to take ${medicine.name} (${medicine.dose})",
      medicine.time,
    );

    //UI Cleanup
    nameController.clear();
    doseController.clear();
    selectedTime.value = null;

    //Refresh the list
    loadMedicine();
  }

  Future<void> deleteMedicine(int index) async {
    final medicine = medicineList[index];
    
    await NotificationService.cancelNotification(medicine.id);

    final key = medicineBox.keys.firstWhere(
    (k) => medicineBox.get(k)?.id == medicine.id, 
    orElse: () => null,
  );
    if (key != null) {
      await medicineBox.delete(key);
      
      
      
      loadMedicine(); // Refresh the sorted list
      Get.snackbar(
        "Deleted", 
        "${medicine.name} has been removed.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.teal.withOpacity(0.8),
        colorText: Colors.white,
      );
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    doseController.dispose();
    super.onClose();
  }
}