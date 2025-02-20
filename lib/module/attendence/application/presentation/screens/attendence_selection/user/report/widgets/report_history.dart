import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/report/widgets/report_history_appbar.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AttendenceReportHistoryScreen extends StatefulWidget {
  const AttendenceReportHistoryScreen({super.key});

  @override
  _AttendenceReportHistoryScreenState createState() => _AttendenceReportHistoryScreenState();
}

class _AttendenceReportHistoryScreenState extends State<AttendenceReportHistoryScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, String>> messages = [];

  void _sendMessage() {
    if (_messageController.text.isNotEmpty) {
      setState(() {
        messages.add({
          "sender": "user",
          "text": _messageController.text,
          "time": TimeOfDay.now().format(context),
        });
        _messageController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AttendenceReportHistoryAppBar(title: 'Report History'),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final message = messages[index];
                  final isUser = message["sender"] == "user";

                  return Align(
                    alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                    child: Column(
                      crossAxisAlignment:
                          isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 240.w,
                          padding: EdgeInsets.symmetric(vertical: 15, horizontal: 16),
                          margin: EdgeInsets.symmetric(vertical: 5),
                          decoration: BoxDecoration(
                            color: isUser ? klightred : kneon.withOpacity(0.1),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(24),
                              topRight: Radius.circular(24),
                              bottomRight: isUser ? Radius.circular(4) : Radius.circular(24),
                              bottomLeft: isUser ? Radius.circular(24) : Radius.circular(4),
                            ),
                          ),
                          child: Text(
                            message["text"]!,
                            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                                  color: isUser ? kred : null,
                                ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: isUser ? 0 : 8, right: isUser ? 8 : 0),
                          child: Text(
                            message["time"]!,
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _messageController,
                      decoration: InputDecoration(
                        hintText: "Type your message...",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.send, color: kneon),
                    onPressed: _sendMessage,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
