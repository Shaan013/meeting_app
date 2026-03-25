import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_quotes/core/route/app_routes.dart';
import 'package:my_quotes/core/theme/app_colors.dart';
import 'package:my_quotes/data/db_services/meeting_services.dart';
import 'package:my_quotes/data/model/meeting_model.dart';
import 'package:my_quotes/feature/home_screen/widgets/dailog_fuction.dart';
import 'package:my_quotes/feature/home_screen/widgets/quotes_card_widget.dart';

class MyHomeScreen extends StatefulWidget {
  const MyHomeScreen({super.key});

  @override
  State<MyHomeScreen> createState() => _MyHomeScreenState();
}

class _MyHomeScreenState extends State<MyHomeScreen> {
  late MeetingServices meetingServices;

  @override
  void initState() {
    super.initState();
    meetingServices = MeetingServices();
  }

  void getlistofmeeting() async {
    final info = await meetingServices.getAllMeetingInfo();

    print("you ms info ${info[0].description}");
  }

  @override
  Widget build(BuildContext context) {
    getlistofmeeting();
    return Scaffold(
      appBar: buildAppBar(context),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20).r,

        child: StreamBuilder<List<MeetingModel>>(
          stream: meetingServices.getStreemMeeting(),
          initialData: meetingServices.getallInfo(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Text(" data error  :${snapshot.error}", maxLines: 10);
            }
            if (snapshot.hasData) {
              final data = snapshot.data;
              return ListView.separated(
                itemCount: data!.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onLongPress: () => buildDeleteMeeting(context, index),
                    child: QuotesCardWidget(meet: data[index], index: index),
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return 10.verticalSpace;
                },
              );
            }
            return Text("nothing fount ");
          },
        ),
      ),
    );
  }

  void buildDeleteMeeting(BuildContext context, int index) {
    return appShowMyDialog(
                    context,
                    messege: "do you want to delete this meeting ",
                    onAgree: () => meetingServices.deleteMeeting(index),
                  );
  }

  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      actionsPadding: EdgeInsets.all(8),
      title: buildTitle(context),
      actions: [
        GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, AppRoutes.addQuotes);
          },
          child: Icon(Icons.add, color: AppColors.red, size: 38),
        ),
      ],
    );
  }

  GestureDetector buildTitle(BuildContext context) {
    return GestureDetector(
      onTap: () => appShowMyDialog(
        context,
        messege: "are you want to cleare all meeting",
        onAgree: () => meetingServices.allClear(),
      ),
      child: Text(
        "My Meeting ",
        style: TextTheme.of(context).headlineLarge,
        maxLines: 1,
      ),
    );
  }
}
