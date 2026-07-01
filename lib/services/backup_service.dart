import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sqflite/sqflite.dart';

class BackupService {
  Future<void> backupDatabase() async {
    final dbPath = await getDatabasesPath();

    final source = join(dbPath, 'rosca.db');

    final directory = await getApplicationDocumentsDirectory();

    final backupPath = join(directory.path, 'rosca_backup.db');

    final backupFile = File(backupPath);

    await backupFile.writeAsBytes(await File(source).readAsBytes());

    await Share.shareXFiles([XFile(backupPath)]);
  }

  Future<bool> restoreDatabase() async {
    final result = await FilePicker.platform.pickFiles();

    if (result == null) {
      return false;
    }

    final path = result.files.single.path;

    if (path == null) {
      return false;
    }

    final dbPath = await getDatabasesPath();

    final target = join(dbPath, 'rosca.db');

    await File(path).copy(target);

    return true;
  }
}
