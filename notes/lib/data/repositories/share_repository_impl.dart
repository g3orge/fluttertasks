import 'package:notes/data/datasource/share_datasource.dart';
import 'package:notes/domain/repositories/share_repository.dart';

class ShareRepositoryImpl implements ShareRepository {
  final ShareDatasource datasource;

  ShareRepositoryImpl(this.datasource);

  @override
  Future<void> shareText(String text) => datasource.shareText(text);
}
