import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/biz_meet/application/presentation/widgets/biz_meet_data_widget.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class BizMeetHomePage extends StatelessWidget {
  const BizMeetHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: SafeArea(
        child: Scaffold(
          floatingActionButton: Padding(
            padding: EdgeInsets.only(
                bottom: 50.h), // Adjust this based on nav bar height
            child: FloatingActionButton.extended(
              onPressed: () {
                GoRouter.of(context).pushNamed(Routes.createMeet);
              },
              label: const Text('New'),
              icon: const Icon(Icons.add),
              backgroundColor: kyellow,
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// 🔍 Search Field and Notification Icon Row
                Row(
                  children: [
                    /// ☰ Drawer Menu Button
                    const Icon(
                      Icons.menu,
                      size: 30,
                    ),
                    kWidth10,

                    /// 🔍 Search Field
                    Expanded(
                      child: SizedBox(
                        height: 30.h,
                        child: TextFormField(
                          decoration: InputDecoration(
                            hintText: 'Search',
                            hintStyle: const TextStyle(color: Colors.grey),
                            suffixIcon:
                                const Icon(Icons.search, color: Colors.grey),
                            // Fully rounded border
                            border: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.circular(50), // Super rounded
                              borderSide: const BorderSide(color: Colors.grey),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(50),
                              borderSide: const BorderSide(color: Colors.grey),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(50),
                              borderSide: const BorderSide(color: Colors.grey),
                            ),

                            // Smaller padding inside
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 0),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    /// 🔔 Notification
                    const CircleAvatar(
                      backgroundColor: kyellow,
                      child: Icon(Icons.notifications_active_outlined,
                          color: Colors.black),
                    )
                  ],
                ),

                kHeight10,

                /// 🔘 Filter Chips Row
                Row(
                  children: List.generate(
                    items.length,
                    (index) => Container(
                      margin: const EdgeInsets.only(right: 10),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: klightGreyNormal,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(
                        items[index],
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ),
                  ),
                ),

                kHeight10,

                /// 📌 TabBar (scrollable)
                const TabBar(
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  dividerColor: knill,
                  indicatorColor: kyellow,
                  labelColor: kyellow,
                  tabs: [
                    Tab(text: 'Upcoming'),
                    Tab(text: 'Invites'),
                    Tab(text: 'Rejected'),
                    Tab(text: 'Past'),
                  ],
                ),
                kHeight10,

                /// 📄 Tab content
                Expanded(
                  child: TabBarView(
                    children: [
                      ListView.separated(
                        itemCount: 2,
                        itemBuilder: (context, index) {
                          return MeetingCard(
                            title: 'Business Strategy Presentation',
                            date: 'June 6, 2025',
                            time: '10:00 AM - 11:15 AM',
                            organizer: 'Emily Johnson',
                            location: 'Conference Room A',
                            navigateMeetingDetail: () => GoRouter.of(context)
                                .pushReplacementNamed(Routes.bizMeetDetails),
                            participantImages: const [
                              'user1',
                              'user2',
                              'user3'
                            ], // Placeholder for actual image URLs
                            additionalParticipants: 1,
                            status: 'Ongoing',
                            onMessageTap: () => print('Message tapped'),
                            onFolderTap: () => print('Folder tapped'),
                            onJoinTap: () => print('Join tapped'),
                          );
                        },
                        separatorBuilder: (context, index) => kHeight20,
                      ),
                      Center(
                        child: Text(
                          'Content for Tab 2',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      Center(
                        child: Text(
                          'Content for Tab 3',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      Center(
                        child: Text(
                          'Content for Tab 4',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

List<String> items = ['All', 'Participants', 'Topic', 'Contents'];
