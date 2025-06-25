import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/biz_meet/application/presentation/screens/meeting_ongoing/meeting_ongoing.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MeetingDetailsPage extends StatefulWidget {
  const MeetingDetailsPage({super.key});

  @override
  _MeetingDetailsPageState createState() => _MeetingDetailsPageState();
}

class _MeetingDetailsPageState extends State<MeetingDetailsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedTab = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with Details and Start Meeting button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Details',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: kyellow,
                      ),
                ),
                ElevatedButton(
                  onPressed: () {
                    GoRouter.of(context).pushNamed(Routes.bizMeetOnGoing);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFD700),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 12),
                  ),
                  child: Text(
                    'Start Meeting',
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(color: kwhite, fontSize: 14),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            // Meeting Title
            Text(
              'Business Strategy Presentation',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 16,
                    // fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
            ),

            const SizedBox(height: 8),

            // Meeting Description
            Text(
              'Lorem ipsum dolor sit amet consectetur. Et molestie pharetra quam cras mauris cursus.',
              style: Theme.of(context).textTheme.titleSmall,
            ),

            const SizedBox(height: 24),

            // Meeting Details Grid
            Row(
              children: [
                Expanded(
                  child: _buildDetailItem(
                    icon: Icons.calendar_today,
                    label: 'Date',
                    value: 'June 06, Tue',
                    color: const Color(0xFFFFD700),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildDetailItem(
                    icon: Icons.access_time,
                    label: 'Time',
                    value: '10:00 - 11:00 AM',
                    color: const Color(0xFFFFD700),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: _buildDetailItem(
                    icon: Icons.person,
                    label: 'Mode',
                    value: 'Offline',
                    color: const Color(0xFFFFD700),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildDetailItem(
                    icon: Icons.schedule,
                    label: 'Buffer Time',
                    value: '15 minutes',
                    color: const Color(0xFFFFD700),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            _buildDetailItem(
              icon: Icons.location_on,
              label: 'Venue',
              value: 'Conference Room A, XYZ Street,',
              color: const Color(0xFFFFD700),
              fullWidth: true,
            ),

            const SizedBox(height: 32),

            // Agenda Section
            Text(
              'Agenda',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(color: kyellow),
            ),

            const SizedBox(height: 16),

            // Agenda Items
            _buildAgendaItem('01', 'Welcome & Introductions'),
            _buildAgendaItem('02', 'Concept Overview'),
            _buildAgendaItem('03', 'Market Analysis'),
            _buildAgendaItem('04', 'Strategic Goals'),

            const SizedBox(height: 32),

            // Participants Section
            Text(
              'Participants (08)',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(color: kyellow),
            ),

            const SizedBox(height: 16),

            // Participants Tabs
            Container(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Colors.grey[200]!, width: 1),
                ),
              ),
              child: Row(
                children: [
                  _buildTabItem('Accepted', 0),
                  _buildTabItem('Rejected', 1),
                  _buildTabItem('Yet to Respond', 2),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Participants List
            if (_selectedTab == 0) ...[
              _buildParticipantItem('Alexandra Jose', '(Me)', true),
              _buildParticipantItem('Floyd Miles', '', false),
              _buildParticipantItem('Jacob Jones', '', false),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
    bool fullWidth = false,
  }) {
    return Container(
      width: fullWidth ? double.infinity : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 8),
              Text(
                label,
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(color: color),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: 24),
            child: Text(value, style: Theme.of(context).textTheme.titleSmall),
          ),
        ],
      ),
    );
  }

  Widget _buildAgendaItem(String number, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 24,
            child: Text(
              number,
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
          Icon(
            Icons.chevron_right,
            color: Colors.grey[400],
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildTabItem(String title, int index) {
    bool isSelected = _selectedTab == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTab = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? const Color(0xFFFFD700) : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            color: isSelected ? const Color(0xFFFFD700) : Colors.grey[600],
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildParticipantItem(String name, String subtitle, bool isMe) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          CircleAvatar(
            radius: 15,
            backgroundColor: const Color(0xFFFFD700),
            child: Text(
              name[0],
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: RichText(
              text: TextSpan(
                text: name,
                style: Theme.of(context).textTheme.titleSmall,
                children: [
                  if (subtitle.isNotEmpty)
                    TextSpan(
                      text: ' $subtitle',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
