import 'package:storebounty_sdk/src/config/models/products/product_models.dart' as productModel;
import 'package:storebounty_sdk/src/config/models/products/product_details.dart' as productDetailsModel;
import 'package:storebounty_sdk/storebounty_sdk.dart';

class UtilsService {


  String getCurrency(String? amount) {
  return amount?.getCurrencySymbol ?? '';
}

  String calculatePrice(productModel.Product value, {String? currencySymbol}) {
    // Test the extension method
    String testCurrency = "NGN";
    var symbol = getCurrency(currencySymbol ?? testCurrency);
    
    
      if (value.hasVariants == false) {
        if (value.pricing?.onSales == false) {
          return "${symbol}${value.pricing!.currentPrice.toString().moneyFormatCompact}";
        } else {
          return "${symbol}${value.pricing!.salesPrice.toString().moneyFormatCompact}";
        }
      } else {
        List<double> priceList = [];
        for (var variant in value.variantCombinations!) {
          priceList.add((variant.onSales ?? false) ? variant.salesPrice!.toDouble() : variant.currentPrice!.toDouble());
        }
        priceList.sort();
        if (priceList.first == priceList.last) {
          return "${symbol}${priceList.first.toString().moneyFormatCompact}";
        }
        return "${symbol}${priceList.first.toString().moneyFormatCompact} - ${symbol}${priceList.last.toString().moneyFormatCompact}";
      }
    }

    String calculateProductPrice(productDetailsModel.Details value, {String? currencySymbol}) {
      if (value.hasVariants == false) {
        if (value.pricing?.onSales == false) {
          return "${currencySymbol ?? ''}${value.pricing!.currentPrice.toString().moneyFormat}";
        } else {
          return "${currencySymbol ?? ''}${value.pricing!.salesPrice.toString().moneyFormat}";
        }
      } else {
        List<double> priceList = [];
        for (var variant in value.variantCombinations!) {
          priceList.add((variant.onSales ?? false) ? variant.salesPrice?.toDouble() ?? 0.0 : variant.currentPrice?.toDouble() ?? 0.0);
        }
        priceList.sort();
        if (priceList.first == priceList.last) {
          return "${currencySymbol ?? ''}${priceList.first.toString().moneyFormat}";
        }
        return "${currencySymbol ?? ''}${priceList.first.toString().moneyFormat} - ${currencySymbol ?? ''}${priceList.last.toString().moneyFormat}";
      }
    }
}