import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/add_transaction_controller.dart';
import 'package:intl/intl.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  AddTransactionController addTransactionController = Get.put(
    AddTransactionController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          "Add Transactions",
          style: Theme.of(context).appBarTheme.titleTextStyle,
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Card(
                color: Theme.of(context).cardColor,
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 10,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        child: Text(
                          "Select Transaction Type",
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),

                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      //   children: [
                      //     Expanded(
                      //       child: Padding(
                      //         padding: const EdgeInsets.symmetric(
                      //           horizontal: 10,
                      //           vertical: 5,
                      //         ),
                      //         child: Card(
                      //           color: Colors.white,
                      //           elevation: 2,
                      //           child: Padding(
                      //             padding: const EdgeInsets.all(10),
                      //             child: Column(
                      //               crossAxisAlignment: CrossAxisAlignment.start,
                      //               children: [
                      //                 Padding(
                      //                   padding: const EdgeInsets.symmetric(
                      //                     horizontal: 10,
                      //                     vertical: 10,
                      //                   ),
                      //                   child: Row(
                      //                     children: [
                      //                       Icon(
                      //                         Icons.arrow_upward,
                      //                         color: Colors.green,
                      //                       ),
                      //                       SizedBox(width: 5),
                      //                       Text("Income"),
                      //                     ],
                      //                   ),
                      //                 ),
                      //               ],
                      //             ),
                      //           ),
                      //         ),
                      //       ),
                      //     ),
                      //
                      //     Expanded(
                      //       child: Padding(
                      //         padding: const EdgeInsets.symmetric(
                      //           horizontal: 10,
                      //           vertical: 5,
                      //         ),
                      //         child: Card(
                      //           color: Colors.white,
                      //           elevation: 2,
                      //           child: Padding(
                      //             padding: const EdgeInsets.all(10),
                      //             child: Column(
                      //               crossAxisAlignment: CrossAxisAlignment.start,
                      //               children: [
                      //                 Padding(
                      //                   padding: const EdgeInsets.symmetric(
                      //                     horizontal: 10,
                      //                     vertical: 10,
                      //                   ),
                      //                   child: Row(
                      //                     children: [
                      //                       Icon(
                      //                         Icons.arrow_downward,
                      //                         color: Colors.green,
                      //                       ),
                      //                       SizedBox(width: 5),
                      //                       Text("Expense"),
                      //                     ],
                      //                   ),
                      //                 ),
                      //               ],
                      //             ),
                      //           ),
                      //         ),
                      //       ),
                      //     ),
                      //   ],
                      // ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          // Income Card
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              child: GestureDetector(
                                onTap: () {
                                  addTransactionController.isIncome.value =
                                      true;
                                },
                                child: Obx(
                                  () => Container(
                                    decoration: BoxDecoration(
                                      color: addTransactionController.isIncome.value
                                          ? Theme.of(context).colorScheme.secondary.withOpacity(0.15)
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: addTransactionController.isIncome.value
                                            ? Theme.of(context).colorScheme.secondary
                                            : Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
                                        width: 2,
                                      ),
                                    ),
                                    padding: const EdgeInsets.all(10),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.arrow_upward,
                                          color: addTransactionController.isIncome.value
                                              ? Theme.of(context).colorScheme.secondary
                                              : Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                                        ),
                                        SizedBox(width: 8),
                                        Text(
                                          "Income",
                                          style: TextStyle(
                                            color: addTransactionController.isIncome.value
                                                ? Theme.of(context).colorScheme.secondary
                                                : Theme.of(context).textTheme.labelMedium?.color,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),

                          // Expense Card
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              child: GestureDetector(
                                onTap: () {
                                  addTransactionController.isIncome.value =
                                      false;
                                },
                                child: Obx(
                                  () => Container(
                                    decoration: BoxDecoration(
                                      color: !addTransactionController.isIncome.value
                                          ? Theme.of(context).colorScheme.error.withOpacity(0.15)
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: !addTransactionController.isIncome.value
                                            ? Theme.of(context).colorScheme.error
                                            : Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
                                        width: 2,
                                      ),
                                    ),
                                    padding: const EdgeInsets.all(10),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.arrow_downward,
                                          color: !addTransactionController.isIncome.value
                                              ? Theme.of(context).colorScheme.error
                                              : Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                                        ),
                                        SizedBox(width: 8),
                                        Text(
                                          "Expense",
                                          style: TextStyle(
                                            color: !addTransactionController.isIncome.value
                                                ? Theme.of(context).colorScheme.error
                                                : Theme.of(context).textTheme.labelMedium?.color,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 24),

              TextField(
                controller:
                    addTransactionController.transactionAmountController,
                decoration: const InputDecoration(
                  labelText: 'Amount',
                  hintText: 'Enter amount',
                  prefixText: '₹ ',
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),

              SizedBox(height: 16),

              TextField(
                controller:
                    addTransactionController.transactionDescriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  hintText: 'Enter description',
                ),
              ),

              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Category',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  // TextButton.icon(
                  //   onPressed: () {},
                  //   icon: const Icon(Icons.add),
                  //   label: const Text('Add Category'),
                  // ),
                ],
              ),

              SizedBox(height: 10),
              Obx(
                () => DropdownButtonFormField<String>(
                  value:
                      addTransactionController.selectedCategory.isEmpty
                          ? null
                          : addTransactionController.selectedCategory.value,
                  decoration: const InputDecoration(
                    hintText: 'Select category',
                  ),
                  items:
                      addTransactionController.allCategoriesList
                          .map(
                            (category) => DropdownMenuItem<String>(
                              value: category.name,
                              child: Text(category.name),
                            ),
                          )
                          .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      addTransactionController.selectedCategory.value = value;
                    }
                  },
                  validator:
                      (value) =>
                          value == null ? 'Please select a category' : null,
                ),
              ),

              const SizedBox(height: 16),

              InkWell(
                onTap: _showDatePicker,
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Date',
                    suffixIcon: Icon(Icons.calendar_today),
                  ),
                  child: Obx(
                    () => Text(
                      DateFormat(
                        'dd-MM-yyyy',
                      ).format(addTransactionController.selectedDate.value),
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (addTransactionController
                            .transactionAmountController
                            .text
                            .trim()
                            .isNotEmpty &&
                        addTransactionController
                            .transactionDescriptionController
                            .text
                            .trim()
                            .isNotEmpty &&
                        addTransactionController.selectedCategory.value
                            .trim()
                            .isNotEmpty) {
                      print("All fields are filled correctly");

                      addTransactionController.addNewTransaction(
                        double.tryParse(
                              addTransactionController
                                  .transactionAmountController
                                  .text
                                  .trim(),
                            ) ??
                            0.0,
                        addTransactionController
                            .transactionDescriptionController
                            .text
                            .trim()
                            .toString(),
                        addTransactionController.selectedCategory.value
                            .trim()
                            .toString(),
                        addTransactionController.selectedDate.toString(),
                        addTransactionController.isIncome.value,
                      );
                    } else {
                      print("Some fields are missing or invalid");
                      Get.snackbar("Error", "Please enter all details...");
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Save Transaction',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDatePicker() async {
    final selectedDate = await showDatePicker(
      context: Get.context!,
      initialDate: addTransactionController.selectedDate.value,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );

    if (selectedDate != null) {
      addTransactionController.selectedDate.value = selectedDate;
    }
  }
}
