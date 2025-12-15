import 'package:get_storage/get_storage.dart';
import 'package:rankdmeesuk/app/modules/consent/models/information.dart';

abstract class IInformationRepository {
  Information? getInformation();
  Future<void> save(Information information) async {
    await Future.value();
  }

  Future<void> delete() async {
    await Future.value();
  }
}

class InformationRepository implements IInformationRepository {
  final box = GetStorage();

  @override
  Future<void> save(Information info) async {
    await box.write("information", info.toJson());
  }

  @override
  Information? getInformation() {
    final auth = box.read('information');
    if (auth != null) {
      return Information.fromJson(auth);
    }
    return null;
  }

  @override
  Future<void> delete() async {
    box.remove('information');
  }
}
