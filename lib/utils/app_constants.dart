//const baseUrl = "https://doob.smartcodemm.com/api/";
import 'package:intl/intl.dart';

const baseUrl = "http://www.sarpaynantaw.com/api/";

const String songs = "customer/songs";
const String randomsongs = "customer/songs/feed/random";
const String exchangRate = "v1/exchange-rates";



final dateFormat = DateFormat("dd/MM/yyyy");
final mdyFormat = DateFormat("MM/dd/yyyy");
final dymFormat = DateFormat("dd-MM-yyyy");
final ymdFormat = DateFormat("yyyy-MM-dd");
final mmdFormat = DateFormat('MMM d');
final mMMYEEEEFormat = DateFormat('MMM y EEEE');



enum TransactionType { expense, income, transfer }
