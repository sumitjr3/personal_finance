import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/category_controller.dart';

class CategoriesScreen extends StatelessWidget {
   CategoriesScreen({super.key});

  TextEditingController addCategoryNameController=TextEditingController();
   CategoryController categoryController = Get.put(CategoryController());


  @override
  Widget build(BuildContext context) {


    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title:  Text(
          "Categories",
          style: Theme.of(context).appBarTheme.titleTextStyle,
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: addCategoriesDialog,
        backgroundColor: Theme.of(context).colorScheme.secondary,
        foregroundColor: Theme.of(context).colorScheme.onSecondary,
        child: Icon(Icons.add),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Default Categories",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 10),
              Text(
                "these categories are built-in and cannot be deleted",
                style: Theme.of(context).textTheme.labelMedium,
              ),
              SizedBox(height: 10),

              Obx(
                () => GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 200,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 3,
                  ),
                  itemCount: categoryController.allDefaultCategoriesList.length,
                  itemBuilder: (context, index) {
                    final category =
                        categoryController.allDefaultCategoriesList[index];
                    return Card(
                      elevation: 2,
                      color: Theme.of(context).colorScheme.secondary.withOpacity(0.15),
                      child: Center(
                        child: Text(
                          category.name,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                    );
                  },
                ),
              ),

              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Custom Categories",
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),

                  // TextButton.icon(
                  //   label: Text("Add"),
                  //   icon: Icon(Icons.add),
                  //   style: TextButton.styleFrom(foregroundColor: Colors.green),
                  //   onPressed: addCategoriesDialog,
                  // ),
                ],
              ),

              // SizedBox(height: 5),
              Text(
                "Custome categories you have created",
                style: Theme.of(context).textTheme.labelMedium,
              ),
              SizedBox(height: 10),

              Obx(
                () =>
                    (categoryController.allCustomCategoriesList.isNotEmpty)
                        ? GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 200,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 3,
                      ),
                      itemCount: categoryController.allCustomCategoriesList.length,
                      itemBuilder: (context, index) {
                        final category =
                        categoryController.allCustomCategoriesList[index];
                        return Card(
                          elevation: 2,
                          color: Theme.of(context).colorScheme.secondary.withOpacity(0.15),
                          child: Center(
                            child: Text(
                              category.name,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
                            ),
                          ),
                        );
                      },
                    )
                        : Card(
                          color: Theme.of(context).cardColor,
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.category_outlined,
                                    size: 50,
                                    color: Theme.of(context).iconTheme.color?.withOpacity(0.5),
                                  ),
                                  Text(
                                    "No Custome categories",
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      color: Theme.of(context).textTheme.labelMedium?.color,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    'Create custom categories to better organize your transactions',
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.labelMedium,
                                  ),
                                  const SizedBox(height: 16),
                                  ElevatedButton.icon(
                                    onPressed: addCategoriesDialog,
                                    icon: const Icon(Icons.add),
                                    label: const Text('Add Category'),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
              ),
            ],
          ),
        ),
      ),
    );
  }

   Future addCategoriesDialog() {
     return Get.dialog(
       AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: Theme.of(Get.context!).colorScheme.surface,
         title: Row(
           children: [
            Icon(Icons.category, color: Theme.of(Get.context!).colorScheme.secondary),
             SizedBox(width: 8),
             Text(
               "Add New Category",
              style: Theme.of(Get.context!).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
             ),
           ],
         ),
         content: SingleChildScrollView(
           child: Column(
             mainAxisSize: MainAxisSize.min,
             children: [
               TextField(
                 controller: addCategoryNameController,
                 decoration: InputDecoration(
                  prefixIcon: Icon(Icons.edit, color: Theme.of(Get.context!).colorScheme.secondary),
                   hintText: "Enter category name",
                  filled: true,
                  fillColor: Theme.of(Get.context!).colorScheme.surface,
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Theme.of(Get.context!).colorScheme.secondary),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Theme.of(Get.context!).colorScheme.secondary, width: 2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                 ),
               ),
             ],
           ),
         ),
         actionsPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
         actions: [
          TextButton.icon(
             onPressed: () {
               Get.back();
               addCategoryNameController.clear();
             },
            icon: Icon(Icons.cancel, color: Theme.of(Get.context!).colorScheme.secondary),
            label: Text("Cancel", style: TextStyle(color: Theme.of(Get.context!).colorScheme.secondary)),
           ),
           ElevatedButton.icon(
             onPressed: () {
               final name = addCategoryNameController.text.trim();
               if (name.isNotEmpty) {
                 categoryController.addNewCategory(name);
                 addCategoryNameController.clear();
                 Get.back();
               } else {
                 Get.snackbar(
                   "Input Required",
                   "Please enter a category name.",
                  backgroundColor: Theme.of(Get.context!).colorScheme.error.withOpacity(0.1),
                  colorText: Theme.of(Get.context!).colorScheme.onError,
                  icon: Icon(Icons.warning, color: Theme.of(Get.context!).colorScheme.error),
                 );
               }
             },
             icon: Icon(Icons.check),
             label: Text("Add"),
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
           ),
         ],
       ),
     );
   }


}
