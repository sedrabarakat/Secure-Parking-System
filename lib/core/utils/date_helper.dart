import 'package:easy_localization/easy_localization.dart';

class DateHelper{

  static String dateFormatYYMMDD({
    DateTime  ? pickedDate
}){
    if(pickedDate!=null){
      String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
      return formattedDate;
    }
   return pickedDate.toString();
    }
}