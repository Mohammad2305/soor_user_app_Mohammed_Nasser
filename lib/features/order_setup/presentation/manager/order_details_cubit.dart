import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:soor_user_app/core/functions/dates.dart';

part 'order_details_state.dart';

class OrderDetailsCubit extends Cubit<OrderDetailsState> {
  OrderDetailsCubit() : super(OrderDetailsInitial());

  GlobalKey<FormState> detailsForm = GlobalKey<FormState>();
  TextEditingController dateTimePicker = TextEditingController();
  TextEditingController notes = TextEditingController();
  int guardNumbers = 1;

  int durationHours = 1;
  int extraDuration = 0;
  int selectedClothesIndex = 0;
  int selectedLanguage = 0;
  int isThereCoordinator = 0;

  void openDatePicker({required BuildContext context}) async {
    DateTime nowDate = DateTime.now();
    TimeOfDay nowTime = TimeOfDay.now();
    final selectedDate = await showDatePicker(
      context: context,
      currentDate: nowDate,
      firstDate: nowDate,
      lastDate: DateTime(nowDate.year + 2),
    );

    final selectedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    dateTimePicker.text = AppDates.timeDateText(
      AppDates.dateAndTime(selectedDate!, selectedTime!)
    );
  }

  void addGuards() {
    guardNumbers++;
    emit(AddGuards());
  }

  void addHours() {
    durationHours++;
    emit(AddHours());
  }

  void addExtraHours() {
    extraDuration++;
    emit(AddExtraHours());
  }

  void minusGuards() {
    if (guardNumbers == 1) {
      return;
    }
    guardNumbers--;
    emit(MinusGuards());
  }

  void minusHours() {
    if (durationHours == 1) {
      return;
    }
    durationHours--;
    emit(MinusHours());
  }

  void minusExtraHours() {
    if (extraDuration == 1) {
      return;
    }
    durationHours--;
    emit(MinusExtraHours());
  }

  void changeSelectedIndex({required int index, required String choiceLabel}) {
    if (choiceLabel == "clothing type") {
      selectedClothesIndex = index;
      emit(ChangeClothesIndex());
    } else if (choiceLabel == "required language") {
      selectedLanguage = index;
      emit(ChangeLanguageIndex());
    } else if (choiceLabel == "Is there a coordinator on your end?") {
      isThereCoordinator = index;
      emit(ChangeCoordinatorAnswer());
    } else {
      return;
    }
  }

  @override
  Future<void> close() {
    dateTimePicker.dispose();
    notes.dispose();
    return super.close();
  }
}
