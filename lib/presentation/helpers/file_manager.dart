// import 'dart:convert';
// import 'dart:io';

// import 'package:path_provider/path_provider.dart';
// import 'package:random_numbers/domain/entities/lottery.dart';


// // ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// class FileManager {
//   static FileManager? _instance;

//   FileManager._internal() {
//     _instance = this;
//   }

//   factory FileManager() => _instance ?? FileManager._internal();

//   Future<String> get _directoryPath async {
//     Directory directory = await getApplicationDocumentsDirectory();
//     return directory.path;
//   }

//   Future<File> get _jsonFile async {
//     final path = await _directoryPath;
//     return File('$path/lottery.json');
//   }

//   Future<Map<String, dynamic>?> readJsonFile() async {
//     String fileContent;

//     File file = await _jsonFile;

//     if (await file.exists()) {
//       try {
//         fileContent = await file.readAsString();
//         return json.decode(fileContent);
//       } catch (e) {
//         // ignore: avoid_print
//         print(e);
//       }
//     }

//     return null;
//   }

//   Future<Lottery> writeJsonFile({
//     required int id,
//     required String lotteryName,
//     required int numberWinners,
//     required int drawn,
//     required bool soundEfect,
//     required bool music,
//     required bool permitRemovalNotice,
//     required bool resultsResetNotice,
//     required bool allowDuplicateWinner,
//   }) async {
//     final Lottery lottery = Lottery(
//       id,
//       lotteryName,
//       numberWinners,
//       drawn,
//       soundEfect,
//       music,
//       permitRemovalNotice,
//       resultsResetNotice,
//       allowDuplicateWinner,
//     );

//     File file = await _jsonFile;
//     await file.writeAsString(json.encode(lottery));
//     return lottery;
//   }

  
// }
// // ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
