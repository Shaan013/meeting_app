import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:my_quotes/core/constant/appAssersSrc.dart';
import 'package:my_quotes/core/theme/app_colors.dart';
import 'package:my_quotes/data/db_services/meeting_services.dart';
import 'package:my_quotes/data/model/meeting_model.dart';
import 'package:my_quotes/data/services/app_validation.dart';
import 'package:my_quotes/data/services/date_picker.dart';
import 'package:my_quotes/data/services/get_month_name.dart';
import 'package:my_quotes/data/services/image_picker.dart';
import 'package:my_quotes/feature/add_quotes/widgets/time_picker.dart';

import '../../../core/widgets/app_cutome_back_button.dart';
import '../../../core/widgets/full_width_elevatid_button.dart';

class AddQuotesScreen extends StatefulWidget {
  const AddQuotesScreen({super.key});

  @override
  State<AddQuotesScreen> createState() => _AddQuotesScreenState();
}

class _AddQuotesScreenState extends State<AddQuotesScreen> {
  late MeetingServices ms;
  File? imageFile;
  bool isEdit = false;
  MeetingModel? oldModel;
  int? oldModelIndex;
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _dateController = TextEditingController();
  final _startTimeController = TextEditingController();
  final _endTimeController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    ms = MeetingServices();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final meeting = ModalRoute.of(context)!.settings.arguments;
    log("object");
    if (meeting is Map<int, MeetingModel> && isEdit == false) {
      oldModel = meeting.values.first;
      oldModelIndex = meeting.keys.first;
      handleEdit(oldModel!);
      isEdit = true;
    }
  }

  SnackBar upperSnackBar(String message) {
    return SnackBar(
      // behavior: .floating,
      backgroundColor: AppColors.fadedWhite,
      content: Text(message, style: TextTheme.of(context).bodyLarge),
    );
  }

  Future<void> handleImage() async {
    final temp = await AppImagePicker.getImagePicker();

    setState(() {
      imageFile = temp;
    });
    print("visiblity true");
  }

  Future<void> handleTime({required TextEditingController controller}) async {
    TimeOfDay time = await timePicker(context);
    setState(() {
      controller.text = "${time.hour}:${time.minute}";
    });
  }

  MeetingModel getMeet() {
    return MeetingModel(
      _titleController.text,
      _dateController.text,
      _startTimeController.text,
      _endTimeController.text,
      _descriptionController.text,
      imageFile!.path,
    );
  }

  Future<void> handleSubmit() async {
    // M ms = MeetingServices();
    ms.addMeeting(getMeet());
    final ros = await ms.getAllMeetingInfo();
    print("ros :$ros");
  }

  // void handleEdit();
  void handleTrySubmit() {
    final res = _formKey.currentState!.validate();
    if (!res) return;
    if (imageFile == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(upperSnackBar("please select image "));
      return;
    }
    if (res && imageFile != null) {
      if (isEdit == true) {
        ms.edited(getMeet(), oldModelIndex!);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(upperSnackBar("edit succesfully "));
        Navigator.pop(context, true);
        return;
      } else {
        handleSubmit();
        ScaffoldMessenger.of(context).showSnackBar(upperSnackBar("adden New"));
        Navigator.pop(context, true);

        return;
      }
    } else {}
  }

  Future<void> handleDate(BuildContext cotext) async {
    DateTime dateTime = await datepicker(context);
    final month = getMonthName(dateTime.month);
    setState(() {
      _dateController.text = "${dateTime.day} $month, ${dateTime.year}";
    });

    debugPrint("date  : ${_dateController.text}");
  }

  void handleEdit(MeetingModel model) {
    _titleController.text = model.title;
    _descriptionController.text = model.description;
    _dateController.text = model.date;
    _startTimeController.text = model.startTime;
    _endTimeController.text = model.endTime;
    imageFile = File(model.imagePath);
    isEdit = true;
  }

  @override
  Widget build(BuildContext context) {
    // for easy to use
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = TextTheme.of(context);

    // main page scaffold
    return Scaffold(
      appBar: buildAppBar(context),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 13).r,
              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 27).r,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(13).r,
                color: colorScheme.secondaryContainer,
              ),
              child: Form(
                autovalidateMode: .onUserInteraction,
                key: _formKey,
                child: Column(
                  spacing: 20.r,
                  children: [
                    buildAddImage(colorScheme),
                    TextFormField(
                      style: TextTheme.of(context).titleMedium,
                      validator: (value) => AppValidation.NotEmpty(value),
                      controller: _titleController,
                      decoration: buildInputDecoration(
                        hintText: "Enter New Meeting Title",
                        labelText: "Meeting Title",
                      ),
                    ),
                    TextFormField(
                      style: TextTheme.of(context).titleMedium,
                      readOnly: true,
                      onTap: () => handleDate(context),
                      validator: (value) => AppValidation.NotEmpty(value),
                      controller: _dateController,
                      decoration: buildInputDecoration(
                        labelText: "Meeting Date",
                        hintText: "Enter Date",
                      ),
                    ),
                    TextFormField(
                      style: TextTheme.of(context).titleMedium,
                      validator: (value) => AppValidation.NotEmpty(value),
                      readOnly: true,
                      controller: _startTimeController,
                      onTap: () => handleTime(controller: _startTimeController),
                      decoration: buildInputDecoration(
                        labelText: "Start Time",
                        hintText: "Start Time",
                      ),
                    ),
                    TextFormField(
                      style: TextTheme.of(context).titleMedium,
                      validator: (value) => AppValidation.NotEmpty(value),
                      controller: _endTimeController,
                      readOnly: true,
                      onTap: () => handleTime(controller: _endTimeController),
                      decoration: buildInputDecoration(
                        labelText: "End Time",
                        hintText: "End Time",
                      ),
                    ),
                    TextFormField(
                      style: TextTheme.of(context).titleMedium,
                      validator: (value) => AppValidation.NotEmpty(value),
                      maxLines: 6,
                      controller: _descriptionController,
                      decoration: buildInputDecoration(
                        labelText: "Description",
                        hintText: "Enter description about Meeting ",
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 18.0,
                vertical: 8,
              ).r,
              child: fullWidthElevatedButton(
                context,
                child1: Text("Add", style: textTheme.labelLarge),
                onTap: handleTrySubmit,
              ),
            ),
          ],
        ),
      ),
    );
  }

  //custom input dacoration
  InputDecoration buildInputDecoration({
    required String labelText,
    required String hintText,
  }) {
    return InputDecoration(
      floatingLabelBehavior: .always,
      label: Text(labelText),
      hintText: hintText,
    );
  }

  //image add fuction
  Widget buildAddImage(ColorScheme colorScheme) {
    return GestureDetector(
      onTap: handleImage,
      child: Container(
        width: 285,
        height: 170,
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(8).r,
        ),
        child: (imageFile != null)
            ? Image.file(imageFile!, fit: .cover)
            : buildImagePlaceHolder(),
      ),
    );
  }

  Center buildImagePlaceHolder() {
    return Center(
      child: Column(
        spacing: 3.r,
        mainAxisSize: .min,
        mainAxisAlignment: .start,
        children: [
          SvgPicture.asset(Appasserssrc.meetingSvg),
          Text(
            "Add Image",
            style: TextTheme.of(context).labelMedium!.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }

  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      leading: buildCustomBackButton(context),
      centerTitle: true,
      title: Text("Add Quotes", style: TextTheme.of(context).headlineMedium),
    );
  }
}
