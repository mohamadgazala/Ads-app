import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/features/add_ad/add_ad_controller.dart';
import 'package:Ads_app/features/add_ad/widgets/ad_attribute_field.dart';
import 'package:Ads_app/shared/widget/app_Text_Field.dart';
import 'package:flutter/material.dart';

class AdDetailsStep extends StatelessWidget {
  const AdDetailsStep({super.key, required this.controller});
  final AddAdController controller;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.detailsFormKey,
      child: SingleChildScrollView(
        child: Column(
          children: [
            AppTextField(
              hintText: translation('ad_title'),
              labelText: translation('ad_title'),
              controller: controller.title,
              validator: controller.requiredText,
            ),
            SizedBox(height: 24.h(context)),
            ...controller.attributes.map(
              (field) => AdAttributeField(field: field, controller: controller),
            ),
            AppTextField(
              hintText: controller.priceLabel,
              labelText: controller.priceLabel,
              controller: controller.price,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: (value) => controller.numberValidator(value),
            ),
            SizedBox(height: 24.h(context)),
            AppTextField(
              hintText: translation('ad_description'),
              labelText: translation('ad_description'),
              controller: controller.description,
              maxLines: 5,
              keyboardType: TextInputType.multiline,
            ),
            SizedBox(height: 16.h(context)),
          ],
        ),
      ),
    );
  }
}
