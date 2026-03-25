import 'package:hive/hive.dart';
import 'package:my_quotes/core/constant/appDbBox.dart';
import 'package:my_quotes/data/model/meeting_model.dart';

class MeetingServices {
  Box<MeetingModel> get _db => Hive.box(AppDbBox.meeting);

  Future<List<MeetingModel>> getAllMeetingInfo() async {
    return _db.values.toList();
  }

  List<MeetingModel> getallInfo() {
    return _db.values.toList();
  }

  Stream<List<MeetingModel>> getStreemMeeting() {
    return _db.watch().map((event) {
      return _db.values.toList();
    });
  }

  void edited(MeetingModel meeting, int key) async {
    _db.put(key, meeting);
  }

  void allClear() {
    _db.clear();
  }

  void deleteMeeting(int index){
    _db.delete(index);
  }

  Future<void> addMeeting(MeetingModel meeting) async {
    var add = await _db.add(meeting);
    print("affexted line $add");
  }
}
