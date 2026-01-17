import 'dart:convert';

import 'package:http/http.dart' as http;
const List<String> currenciesList = [
  'AUD',
  'BRL',
  'CAD',
  'CNY',
  'EUR',
  'GBP',
  'HKD',
  'IDR',
  'ILS',
  'INR',
  'JPY',
  'MXN',
  'NOK',
  'NZD',
  'PLN',
  'RON',
  'RUB',
  'SEK',
  'SGD',
  'USD',
  'ZAR'
];

const List<String> cryptoList = [
  'BTC',
  'ETH',
  'LTC',
];


const coinAPIURL = 'https://rest.coinapi.io/v1/exchangerate';
const apiKey = 'YOUR-API-KEY-HERE';

class CoinData {

  Future getCoinData(String selectedCurrency) async{
    String getRequest = '$coinAPIURL/BTC/USD?apikey=$apiKey';
    http.Response response = await http.get(getRequest as Uri);

    if(response.statusCode == 200){

      var decodedData = jsonDecode(response.body);

      var lastPrice = decodedData['rate'];
      return lastPrice;
    }
    else{
      print(response.statusCode);
      throw Exception('Failed to load data');
    }

  }
}