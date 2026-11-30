import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/features/add_ad/add_ad_controller.dart';
import 'package:Ads_app/features/add_ad/ad_result_view.dart';
import 'package:Ads_app/features/add_ad/steps/ad_details_step.dart';
import 'package:Ads_app/features/add_ad/steps/ad_photos_step.dart';
import 'package:Ads_app/features/add_ad/widgets/ad_controls.dart';
import 'package:Ads_app/features/add_ad/widgets/ad_options_sheet.dart';
import 'package:Ads_app/features/add_ad/widgets/ad_selection_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddAdScreen extends StatelessWidget {
  const AddAdScreen({super.key, this.adId});
  final String? adId;

  Future<bool> _back(BuildContext context, AddAdController controller) async {
    if (controller.isSending.value || controller.isPicking.value) return false;
    if (controller.showResult.value) return true;
    if (controller.step.value > 0) {
      controller.step.value--;
      return false;
    }
    if (controller.title.text.isEmpty && controller.createdId == null)
      return true;
    return confirmAdAction(context, 'ad_exit_confirm');
  }

  Future<void> _subcategory(AddAdController controller) async {
    if (controller.isEditing || controller.subcategories.isEmpty) return;
    final result = await Get.bottomSheet<List<String>>(
      AdOptionsSheet(
        title: translation('ad_choose_subcategory'),
        options: controller.subcategories.map((item) => item.id!).toList(),
        label: (id) {
          final item = controller.subcategories.firstWhere(
            (item) => item.id == id,
          );
          return controller.subcategoryName(item);
        },
        selected: [
          if (controller.subcategory.value?.id != null)
            controller.subcategory.value!.id!,
        ],
      ),
      isScrollControlled: true,
    );
    if (result != null && result.isNotEmpty) {
      controller.subcategory.value = controller.subcategories.firstWhere(
        (item) => item.id == result.first,
      );
    }
  }

  Widget _retry(BuildContext context, String key, VoidCallback onRetry) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            translation(key),
            maxLines: 4,
            textAlign: TextAlign.center,
            style: AppTextStyle.s14_w400(color: AppColors.primary),
          ),
          SizedBox(height: 16.h(context)),
          AdActionButton(text: translation('retry'), onPressed: onRetry),
        ],
      ),
    );
  }

  Widget _selectionStep(BuildContext context, AddAdController controller) {
    if (controller.isLookupLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (controller.lookupError.value) {
      return _retry(context, 'something_went_wrong', controller.loadLookups);
    }
    final isGovernorate = controller.step.value == 0;
    final selectedGovernorateId = controller.governorate.value?.id;
    final selectedCategoryId = controller.category.value?.id;
    final count =
        isGovernorate
            ? controller.governorates.length
            : controller.categories.length;
    if (count == 0) {
      return _retry(context, 'ad_no_choices', controller.loadLookups);
    }
    final subcategory = controller.subcategory.value;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!isGovernorate && controller.isEditing)
          Padding(
            padding: EdgeInsets.only(bottom: 12.h(context)),
            child: Text(
              translation('ad_category_locked'),
              maxLines: 3,
              style: AppTextStyle.s12_w400(color: AppColors.primary),
            ),
          ),
        Expanded(
          child: GridView.builder(
            padding: EdgeInsets.symmetric(vertical: 8.h(context)),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 16.w(context),
              mainAxisSpacing: 24.h(context),
              mainAxisExtent: 50.h(context),
            ),
            itemCount: count,
            itemBuilder: (context, index) {
              if (isGovernorate) {
                final item = controller.governorates[index];
                return AdSelectionCard(
                  label: controller.localizedName(
                    ar: item.nameAr,
                    en: item.nameEn,
                  ),
                  url: item.imageUrl,
                  isGovernorate: true,
                  selected: item.id != null && selectedGovernorateId == item.id,
                  onTap: () {
                    if (item.id != null) controller.governorate.value = item;
                  },
                );
              }
              final item = controller.categories[index];
              return AdSelectionCard(
                label: controller.localizedName(
                  ar: item.nameAr,
                  en: item.nameEn,
                ),
                url: item.iconUrl ?? item.imageUrl,
                selected: item.id != null && selectedCategoryId == item.id,
                onTap: () async {
                  if (controller.isEditing || controller.isFieldsLoading)
                    return;
                  await controller.selectCategory(item);
                  if (!controller.isClosed &&
                      controller.step.value == 1 &&
                      controller.category.value?.id == item.id &&
                      !controller.fieldsError.value) {
                    await _subcategory(controller);
                  }
                },
              );
            },
          ),
        ),
        if (!isGovernorate && controller.isFieldsLoading)
          const Center(child: CircularProgressIndicator()),
        if (!isGovernorate && controller.fieldsError.value)
          AdActionButton(
            text: translation('retry'),
            onPressed: controller.loadCategoryFields,
          ),
        if (!isGovernorate && controller.subcategories.isNotEmpty)
          Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h(context)),
            child: AdActionButton(
              enabled: !controller.isEditing && !controller.isFieldsLoading,
              text:
                  subcategory == null
                      ? translation('ad_choose_subcategory')
                      : controller.subcategoryName(subcategory),
              onPressed: () => _subcategory(controller),
            ),
          ),
      ],
    );
  }

  Widget _header(BuildContext context, AddAdController controller) {
    final step = controller.step.value;
    const titles = [
      'select_governorate',
      'ad_choose_category',
      'ad_details_heading',
      'ad_photos_heading',
    ];
    return Padding(
      padding: EdgeInsets.only(bottom: 24.h(context)),
      child: Row(
        children: [
          SizedBox(
            width: 44.r(context),
            height: 44.r(context),
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox.expand(
                  child: CircularProgressIndicator(
                    value: (step + 1) / 4,
                    strokeWidth: 2.r(context),
                    color: AppColors.primary,
                    backgroundColor: AppColors.secondary,
                  ),
                ),
                Text(
                  translation('ad_progress_${step + 1}'),
                  style: AppTextStyle.s10_w400(color: AppColors.black),
                ),
              ],
            ),
          ),
          SizedBox(width: 12.w(context)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  translation('add_ad_title'),
                  style: AppTextStyle.s16_w700(color: AppColors.black),
                ),
                Text(
                  translation(titles[step]),
                  maxLines: 2,
                  style: AppTextStyle.s12_w400(color: AppColors.black),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _submit(BuildContext context, AddAdController controller) async {
    if (controller.isSending.value || Get.isDialogOpen == true) return;
    FocusScope.of(context).unfocus();
    if (controller.createdId == null && controller.retryMayDuplicate.value) {
      if (!await confirmAdAction(context, 'ad_retry_create_confirm')) return;
    }
    await controller.submit();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddAdController>(
      init: addAdController,
      initState: (_) {
        final controller = addAdController;
        if (adId != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!controller.isClosed) controller.loadExisting(adId!);
          });
        }
      },
      builder:
          (controller) => WillPopScope(
            onWillPop: () => _back(context, controller),
            child: Scaffold(
              backgroundColor: AppColors.white,
              body: SafeArea(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    18.w(context),
                    20.h(context),
                    18.w(context),
                    12.h(context),
                  ),
                  child: Obx(() {
                    if (controller.showResult.value)
                      return AdResultView(controller: controller);
                    final step = controller.step.value;
                    final busy = controller.isSending.value;
                    var canContinue =
                        !busy &&
                        !controller.isFieldsLoading &&
                        !controller.isPicking.value &&
                        !controller.isLocating.value;
                    if (controller.existingAdError.value) canContinue = false;
                    if (step == 0 &&
                        (controller.governorate.value == null ||
                            controller.isLookupLoading ||
                            controller.lookupError.value)) {
                      canContinue = false;
                    }
                    if (step == 1 &&
                        (controller.category.value == null ||
                            controller.fieldsError.value ||
                            (controller.subcategories.isNotEmpty &&
                                controller.subcategory.value == null))) {
                      canContinue = false;
                    }
                    Widget body;
                    if (controller.existingAdError.value) {
                      body = _retry(
                        context,
                        'something_went_wrong',
                        () => controller.loadExisting(controller.createdId!),
                      );
                    } else if (step < 2)
                      body = _selectionStep(context, controller);
                    else if (step == 2)
                      body = AdDetailsStep(controller: controller);
                    else
                      body = AdPhotosStep(controller: controller);
                    return AbsorbPointer(
                      absorbing: busy,
                      child: Column(
                        children: [
                          _header(context, controller),
                          Expanded(child: body),
                          SizedBox(height: 16.h(context)),
                          if (busy) ...[
                            const CircularProgressIndicator(),
                            SizedBox(height: 8.h(context)),
                            Text(
                              translation('ad_sending'),
                              style: AppTextStyle.s12_w400(
                                color: AppColors.primary,
                              ),
                            ),
                            SizedBox(height: 12.h(context)),
                          ],
                          Row(
                            children: [
                              Expanded(
                                child: AdActionButton(
                                  text: translation('ad_previous'),
                                  secondary: true,
                                  enabled: !busy,
                                  onPressed: () async {
                                    if (await _back(context, controller))
                                      Get.back();
                                  },
                                ),
                              ),
                              SizedBox(width: 18.w(context)),
                              Expanded(
                                child: AdActionButton(
                                  text: translation(
                                    step == 3
                                        ? (controller.isEditing
                                            ? 'ad_save_changes'
                                            : 'ad_publish')
                                        : 'ad_next',
                                  ),
                                  enabled: canContinue,
                                  onPressed: () {
                                    FocusScope.of(context).unfocus();
                                    if (step < 3)
                                      controller.nextStep();
                                    else
                                      _submit(context, controller);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ),
            ),
          ),
    );
  }
}
