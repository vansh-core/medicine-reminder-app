import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medicine_reminder/controllers/medicine_controller.dart';
import 'package:intl/intl.dart';
import 'package:medicine_reminder/modules/home/add_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final MedicineController controller = Get.put(MedicineController());

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text("Medicine Reminder",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
        backgroundColor: Colors.teal,
        centerTitle: true,
        elevation: 4,
      ),
      body: Obx(() {
        if (controller.medicineList.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.medication_liquid, size: 100, color: Colors.teal.withOpacity(0.2)),
                const SizedBox(height: 20),
                const Text("Your medicine cabinet is empty.",
                    style: TextStyle(fontSize: 18, color: Colors.blueGrey, fontWeight: FontWeight.w500)),
                const Text("Tap the + button to add your first dose.",
                    style: TextStyle(fontSize: 14, color: Colors.grey)),
              ],
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            Container(
              padding: const EdgeInsets.all(20),
              child: Text(
                "Today's Schedule (${controller.medicineList.length} doses)",
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal),
              ),
            ),
            
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.only(bottom: 80),
                itemCount: controller.medicineList.length,
                itemBuilder: (context, index) {
                  final medicine = controller.medicineList[index];
                  
                  
                  return Dismissible(
                    key: Key(medicine.id.toString()),
                    direction: DismissDirection.endToStart,
                    onDismissed: (direction) => controller.deleteMedicine(index),
                    background: Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 20),
                      color: Colors.redAccent,
                      child: const Icon(Icons.delete, color: Colors.white),
                    ),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(16),
                        leading: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.teal.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.medication, color: Colors.teal, size: 30),
                        ),
                        title: Text(
                          medicine.name, 
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Row(
                            children: [
                              const Icon(Icons.water_drop, size: 16, color: Colors.grey),
                              const SizedBox(width: 4),
                              Text(medicine.dose, style: const TextStyle(fontSize: 14)),
                            ],
                          ),
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              DateFormat.jm().format(medicine.time),
                              style: const TextStyle(
                                color: Colors.teal, 
                                fontWeight: FontWeight.bold, 
                                fontSize: 16
                              ),
                            ),
                            const Text("REMINDER", style: TextStyle(fontSize: 10, color: Colors.grey)),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Get.to(() => const AddView());
        },
        backgroundColor: Colors.orange,
        elevation: 4,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("ADD MEDICINE", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }
}