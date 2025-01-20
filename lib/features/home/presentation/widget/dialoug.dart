import 'package:flutter/material.dart';
import 'package:information_security/core/theme/colors.dart';
import 'package:information_security/core/utils/style_manager.dart';
import 'package:information_security/core/widgets/custom_text_form_field.dart';
import 'package:information_security/features/home/presentation/bloc/bloc.dart';
import 'package:information_security/features/home/presentation/bloc/event.dart';

import '../../../../core/utils/validator_manager.dart';

void showAddDialog(BuildContext context) {
  TextEditingController spotNumberController = TextEditingController();
  showDialog(
    context: context,
    builder: (BuildContext ss) {
      return AlertDialog(
        backgroundColor: ColorsManager.white,
        title: Text("Add Parking Spot",
          style:
          StyleManager.mediumPoppinsStyle(color: ColorsManager.primary),),
        content:  CustomTextFormField(
          controller: spotNumberController,
          hintText: "Tap Spot Number Here",
          inputBorder: StyleManager.withoutBorderFields(),
          filled: true,
          keyboardType: TextInputType.number,
          validator: (value) =>
              ValidatorManager.instance.validateName(spotNumberController.text),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text("Cancel", style: StyleManager.mediumPoppinsStyle(color: ColorsManager.primary),),
          ),
          TextButton(
            onPressed: () {
              HomeBloc.get(context).add(AddParkingSpotEvent(spotNumberController.text));
              Navigator.of(context).pop();
            },
            child: Text("Add", style: StyleManager.mediumPoppinsStyle(color: ColorsManager.primary),),
          ),
        ],
      );
    },
  );
}
