import 'package:intl/intl.dart';
import 'package:jiffy/jiffy.dart';


extension CustomString on String {
  String get dayMonthYear {
    try {
      var date = DateTime.parse(this);
      return Jiffy.parseFromMap({
        Unit.year: date.year,
        Unit.month: date.month,
        Unit.day: date.day,
      }).format(pattern: "do MMM, yyyy");
    } catch (e) {
      return "-";
    }
  }

  String get date {
    var date = DateTime.parse(this);
    return Jiffy.parseFromMap({
      Unit.year: date.year,
      Unit.month: date.month,
      Unit.day: date.day,
      Unit.hour: date.hour,
    }).format(pattern: "do MMM, yyyy h:mm a");
  }

  String get datePlusOne {
    var date = DateTime.parse(this);
    return Jiffy.parseFromMap({
      Unit.year: date.year,
      Unit.month: date.month,
      Unit.day: date.day,
      Unit.hour: date.hour,
    }).add(hours: 1).format(pattern: "do MMM, yyyy h:mm a");
  }

  String get time {
    var date = DateTime.parse(this);
    return Jiffy.parseFromMap({
      Unit.year: date.year,
      Unit.month: date.month,
      Unit.day: date.day,
      Unit.hour: date.hour,
      Unit.minute: date.minute,
    }).format(pattern: "h:mm a");

    // h:mm:ss a
  }

  String get simpleDate {
    var date = DateTime.parse(this);
    return Jiffy.parseFromMap({
      Unit.year: date.year,
      Unit.month: date.month,
      Unit.day: date.day,
    }).format(pattern: "yyyy-MM-dd");
  }

  String get simpleDateSlash {
    var date = DateTime.parse(this);
    return Jiffy.parseFromMap({
      Unit.year: date.year,
      Unit.month: date.month,
      Unit.day: date.day,
    }).format(pattern: "dd/MM/yyyy");
  }

  get moneyFormat {
    return double.parse(this).toMoney();
  }

  get formatInt{
    final absStr = int.parse(this).abs().toString();
    final n = absStr.length;
    final sb = StringBuffer();

    for (var i = 0; i < n; i++) {
      final remaining = n - i; // digits left including current
      sb.write(absStr[i]);
      // Insert a comma after this digit if it's at a 1-based position
      // where groups of 3 remain (and we're not at the last digit).
      if (remaining % 3 == 1 && i != n - 1) {
        sb.write(',');
      }
    }

    final formatted = sb.toString();
    return int.parse(this) < 0 ? '-$formatted' : formatted;
  }

  String get moneyFormatCompact {
    var formatter = NumberFormat.compactCurrency(
      decimalDigits: 0,
      locale: "en_NG",
      symbol: '',
    );

    return formatter.format(double.parse(this));
  }


  String get getStoreDomainFromUrl {
    var text = this.substring(8);
    var end = text.split('.');
    // final endIndex = text.indexOf(end, 0);
    // return text.substring(0, endIndex);
    return end[0];
  }

  String get getCurrencySymbol {
    var format = NumberFormat.simpleCurrency(name: this);
    return format.currencySymbol;
  }
}

extension CustomDouble on double {
  String toMoney() {
    final formatter = NumberFormat('#,##0.00');
    return formatter.format(this);
  }
}
