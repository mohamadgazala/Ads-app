import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/features/add_ad/widgets/ad_controls.dart';
import 'package:Ads_app/shared/widget/app_Text_Field.dart';
import 'package:flutter/material.dart';

class AdOptionsSheet extends StatefulWidget {
  const AdOptionsSheet({
    super.key,
    required this.title,
    required this.options,
    required this.label,
    required this.selected,
    this.multiple = false,
  });
  final String title;
  final List<String> options;
  final String Function(String) label;
  final List<String> selected;
  final bool multiple;

  @override
  State<AdOptionsSheet> createState() => _AdOptionsSheetState();
}

class _AdOptionsSheetState extends State<AdOptionsSheet> {
  late final List<String> selected = List.of(widget.selected);
  String search = '';

  @override
  Widget build(BuildContext context) {
    final options =
        widget.options
            .where(
              (value) => widget
                  .label(value)
                  .toLowerCase()
                  .contains(search.toLowerCase()),
            )
            .toList();
    return Container(
      height: MediaQuery.of(context).size.height * 0.82,
      padding: EdgeInsets.fromLTRB(
        18.w(context),
        20.h(context),
        18.w(context),
        MediaQuery.of(context).viewInsets.bottom + 16.h(context),
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(18.r(context)),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.title,
              style: AppTextStyle.s16_w600(color: AppColors.black),
            ),
            SizedBox(height: 16.h(context)),
            AppTextField(
              hintText: translation('ad_search_options'),
              onChanged: (value) => setState(() => search = value),
            ),
            Expanded(
              child:
                  options.isEmpty
                      ? Center(
                        child: Text(
                          translation('ad_no_options'),
                          style: AppTextStyle.s14_w400(color: AppColors.black),
                        ),
                      )
                      : ListView.builder(
                        itemCount: options.length,
                        itemBuilder: (context, index) {
                          final value = options[index];
                          return CheckboxListTile(
                            value: selected.contains(value),
                            activeColor: AppColors.primary,
                            title: Text(
                              widget.label(value),
                              style: AppTextStyle.s14_w400(
                                color: AppColors.black,
                              ),
                            ),
                            onChanged: (checked) {
                              if (!widget.multiple) {
                                Navigator.pop(context, [value]);
                                return;
                              }
                              setState(() {
                                if (checked == true)
                                  selected.add(value);
                                else
                                  selected.remove(value);
                              });
                            },
                          );
                        },
                      ),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, <String>[]),
              child: Text(
                translation('ad_clear_selection'),
                style: AppTextStyle.s12_w400(color: AppColors.primary),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: AdActionButton(
                    text: translation('general_confirm'),
                    onPressed: () => Navigator.pop(context, selected),
                  ),
                ),
                SizedBox(width: 16.w(context)),
                Expanded(
                  child: AdActionButton(
                    text: translation('general_cancel'),
                    secondary: true,
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
