import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:my_quotes/core/route/app_routes.dart';
import 'package:my_quotes/data/model/meeting_model.dart';

class QuotesCardWidget extends StatelessWidget {
  final MeetingModel meet;
  final int index;

  const QuotesCardWidget({super.key, required this.meet, required this.index});

  void handleEdit(BuildContext context, MeetingModel meeting) {
    Navigator.pushNamed(
      context,
      AppRoutes.addQuotes,
      arguments: {index: meeting},
    );
  }

  @override
  Widget build(BuildContext context) {
    // late final MeetingModel?  _meeting = ModalRoute.of(context)?.settings.arguments as MeetingModel;
    final colorsScheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        20.verticalSpace,
        Stack(
          clipBehavior: .none,
          children: [
            Container(
              // margin: EdgeInsets.,
              padding: EdgeInsets.only(
                // left: 22,
                right: 22,
                top: 24,
                bottom: 14,
              ).r,
              clipBehavior: .none,
              decoration: BoxDecoration(
                color: colorsScheme.primaryContainer,
                borderRadius: BorderRadius.circular(11.r),
              ),

              child: Row(
                children: [
                  SizedBox(width: 166.w),
                  Expanded(
                    child: Column(
                      spacing: 5.r,
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          meet.title,
                          style: TextTheme.of(
                            context,
                          ).headlineSmall!.copyWith(fontWeight: .w700),
                        ),

                        Text(
                          "${meet.date} • ${meet.startTime}-${meet.endTime}",
                          style: TextTheme.of(context).labelMedium!.copyWith(
                            color:Colors.black26
                          ),
                          maxLines: 2,
                        ),

                        6.verticalSpace,
                        Row(
                          spacing: 4.r,
                          children: [
                            SvgPicture.asset("assets/svg/meeting.svg"),
                            Text(
                              "12 Members",
                              style: TextTheme.of(context).titleSmall,
                            ),
                          ],
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: colorsScheme.tertiary,
                          ),
                          onPressed: () => handleEdit(context, meet),
                          child: Text(
                            "Edit",
                            style: TextTheme.of(context).labelMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: -14.h,
              left: 11.w,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12).r,
                child: Image.file(
                  File(meet.imagePath),
                  height: 172.h,
                  width: 140.w,
                  fit: .cover,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
