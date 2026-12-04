part of 'order_details_cubit.dart';

@immutable
sealed class OrderDetailsState {}

final class OrderDetailsInitial extends OrderDetailsState {}

final class AddGuards extends OrderDetailsState {}

final class MinusGuards extends OrderDetailsState {}

final class AddHours extends OrderDetailsState {}

final class MinusHours extends OrderDetailsState {}

final class AddExtraHours extends OrderDetailsState {}

final class MinusExtraHours extends OrderDetailsState {}

final class ChangeClothesIndex extends OrderDetailsState {}

final class ChangeLanguageIndex extends OrderDetailsState {}

final class ChangeCoordinatorAnswer  extends OrderDetailsState {}
