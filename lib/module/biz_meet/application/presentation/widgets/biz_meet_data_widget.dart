import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class MeetingCard extends StatelessWidget {
  final String title;
  final String date;
  final String time;
  final String organizer;
  final String location;
  final List<String> participantImages;
  final int additionalParticipants;
  final String status;
  final VoidCallback? onMessageTap;
  final VoidCallback? onFolderTap;
  final VoidCallback? onJoinTap;
  final VoidCallback? navigateMeetingDetail;

  const MeetingCard({
    Key? key,
    required this.title,
    required this.date,
    required this.time,
    required this.organizer,
    required this.location,
    required this.participantImages,
    this.additionalParticipants = 0,
    this.status = 'Ongoing',
    this.onMessageTap,
    this.onFolderTap,
    this.onJoinTap,
    this.navigateMeetingDetail,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:navigateMeetingDetail,
      child: Container(
        // height: 200.h,
        // margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border(
            left: BorderSide(
              color: status == 'Ongoing'
                  ? Colors.green.shade400
                  : Colors.blue.shade400,
              width: 4,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with title and status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(status,
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(color: kgreen, fontSize: 12)),
                ),
              ],
            ),
      
            const SizedBox(height: 10),
      
            // Meeting details
            _buildDetailRow(Icons.calendar_today_outlined, date, context),
      
            const SizedBox(height: 5),
      
            _buildDetailRow(Icons.access_time_outlined, time, context),
      
            const SizedBox(height: 5),
      
            _buildDetailRow(Icons.person_outline, organizer, context),
      
            const SizedBox(height: 5),
      
            _buildDetailRow(Icons.location_on_outlined, location, context),
      
            const SizedBox(height: 10),
      
            // Bottom section with participants and actions
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Participant avatars
                _buildParticipantAvatars(),
      
                // Action buttons
                Row(
                  children: [
                    _buildActionButton(
                      Icons.message_outlined,
                      onMessageTap,
                    ),
                    const SizedBox(width: 12),
                    _buildActionButton(
                      Icons.folder_outlined,
                      onFolderTap,
                    ),
                    const SizedBox(width: 12),
                    _buildJoinButton(),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String text, BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 15,
          color: Colors.grey.shade600,
        ),
        const SizedBox(width: 8),
        Text(text, style: Theme.of(context).textTheme.titleSmall),
      ],
    );
  }

  Widget _buildParticipantAvatars() {
    return Row(
      children: [
        // Stack avatars with overlap
        SizedBox(
          width: participantImages.length * 24.0 + 16,
          height: 32,
          child: Stack(
            children: [
              ...participantImages.asMap().entries.map((entry) {
                int index = entry.key;
                return Positioned(
                  left: index * 24.0,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: 2,
                      ),
                    ),
                    child: CircleAvatar(
                      radius: 14,
                      backgroundColor: Colors.grey.shade300,
                      child: Text(
                        String.fromCharCode(65 + index), // A, B, C...
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ],
          ),
        ),

        // Additional participants count
        if (additionalParticipants > 0)
          CircleAvatar(
            radius: 14,
            backgroundColor: Colors.grey.shade300,
            child: Text(
              '+$additionalParticipants',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade600,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildActionButton(IconData icon, VoidCallback? onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: 18,
          color: Colors.grey.shade600,
        ),
      ),
    );
  }

  Widget _buildJoinButton() {
    return GestureDetector(
      onTap: onJoinTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: Colors.green.shade400,
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(
          Icons.arrow_forward,
          size: 18,
          color: Colors.white,
        ),
      ),
    );
  }
}
