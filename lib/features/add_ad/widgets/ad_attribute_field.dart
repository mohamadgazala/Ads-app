import 'dart:convert';
import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/data/model/apis/ad_attribute_model.dart';
import 'package:Ads_app/features/add_ad/add_ad_controller.dart';
import 'package:Ads_app/features/add_ad/widgets/ad_controls.dart';
import 'package:Ads_app/features/add_ad/widgets/ad_options_sheet.dart';
import 'package:Ads_app/shared/widget/app_Text_Field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdAttributeField extends StatelessWidget {
  const AdAttributeField({
    super.key,
    required this.field,
    required this.controller,
  });
  final AdAttributeModel field;
  final AddAdController controller;

  Future<void> _select(BuildContext context, bool multiple) async {
    final key = field.key!;
    final values =
        multiple
            ? controller.selectedOptions(key)
            : [
              if (controller.attributeValues[key] != null)
                controller.attributeValues[key]!,
            ];
    final result = await Get.bottomSheet<List<String>>(
      AdOptionsSheet(
        title: controller.attributeLabel(field),
        options: field.options,
        label: controller.optionLabel,
        selected: values,
        multiple: multiple,
      ),
      isScrollControlled: true,
    );
    if (result == null) return;
    if (result.isEmpty)
      controller.attributeValues.remove(key);
    else
      controller.attributeValues[key] =
          multiple ? jsonEncode(result) : result.first;
  }

  @override
  Widget build(BuildContext context) {
    final key = field.key;
    if (key == null) return const SizedBox.shrink();
    final label = controller.attributeLabel(field);
    final optional = field.isRequired == true ? '' : translation('ad_optional');
    final type = field.inputType;
    Widget input;
    if (type == 'text' || type == 'number') {
      input = AppTextField(
        hintText: '$label $optional',
        labelText: label,
        controller: controller.attributeText[key],
        keyboardType:
            type == 'number'
                ? const TextInputType.numberWithOptions(decimal: true)
                : TextInputType.text,
        suffixIcon:
            field.unit == null
                ? null
                : Padding(
                  padding: EdgeInsets.all(10.r(context)),
                  child: Text(
                    controller.unitLabel(field),
                    style: AppTextStyle.s12_w400(color: AppColors.black),
                  ),
                ),
        validator: (value) {
          if (type == 'number') {
            return controller.numberValidator(
              value,
              required: field.isRequired == true,
            );
          }
          return field.isRequired == true
              ? controller.requiredText(value)
              : null;
        },
      );
    } else if (type == 'toggle' || type == 'boolean') {
      final options = type == 'boolean' ? ['true', 'false'] : field.options;
      input = Obx(() {
        final selected = controller.attributeValues[key];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              '$label $optional',
              style: AppTextStyle.s14_w500(color: AppColors.black),
            ),
            SizedBox(height: 8.h(context)),
            Wrap(
              spacing: 8.w(context),
              runSpacing: 8.h(context),
              children:
                  options
                      .map(
                        (value) => AdChoice(
                          text:
                              type == 'boolean'
                                  ? translation(
                                    value == 'true'
                                        ? 'general_yes'
                                        : 'general_no',
                                  )
                                  : controller.optionLabel(value),
                          selected: selected == value,
                          onTap: () {
                            if (selected == value && field.isRequired != true) {
                              controller.attributeValues.remove(key);
                            } else {
                              controller.attributeValues[key] = value;
                            }
                          },
                        ),
                      )
                      .toList(),
            ),
          ],
        );
      });
    } else if (type == 'select' || type == 'multi_select') {
      input = Obx(() {
        final selected = controller.attributeValues[key];
        final values =
            type == 'multi_select'
                ? controller.selectedOptions(key)
                : [if (selected != null) selected];
        return InkWell(
          onTap: () => _select(context, type == 'multi_select'),
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: '$label $optional',
              labelStyle: AppTextStyle.s12_w400(color: AppColors.black),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r(context)),
              ),
              suffixIcon: const Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.primary,
              ),
            ),
            child: Text(
              values.isEmpty
                  ? translation('ad_tap_to_choose')
                  : values.map(controller.optionLabel).join('، '),
              maxLines: 5,
              style: AppTextStyle.s12_w400(color: AppColors.black),
            ),
          ),
        );
      });
    } else {
      input = Text(
        translation('ad_unsupported_field'),
        style: AppTextStyle.s14_w400(color: AppColors.primary),
      );
    }
    return Padding(
      padding: EdgeInsets.only(bottom: 24.h(context)),
      child: input,
    );
  }
}
