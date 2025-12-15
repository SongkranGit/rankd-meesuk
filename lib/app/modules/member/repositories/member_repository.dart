import 'package:get_storage/get_storage.dart';
import 'package:rankdmeesuk/app/modules/member/models/member.dart';

abstract class IMemberRepository {
  Member? getMember();
  Future<void> save(Member member) async {
    await Future.value();
  }

  Future<void> delete() async {
    await Future.value();
  }
}

class MemberRepository implements IMemberRepository {
  final box = GetStorage();

  @override
  Future<void> save(Member member) async {
    await box.write("member", member.toJson());
  }

  @override
  Member? getMember() {
    final member = box.read('member');
    if (member != null) {
      return Member.fromJson(member);
    }
    return null;
  }

  @override
  Future<void> delete() async {
    box.remove('member');
  }
}
