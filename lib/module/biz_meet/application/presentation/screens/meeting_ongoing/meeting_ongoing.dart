import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class PresentationPage extends StatefulWidget {
  const PresentationPage({super.key});

  @override
  _PresentationPageState createState() => _PresentationPageState();
}

class _PresentationPageState extends State<PresentationPage> {
  double currentTime = 5.0; // 5 minutes out of 60

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: CustomScrollView(
          slivers: [
            // App Bar Sliver
            SliverAppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              leading: Container(
                margin: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.arrow_back, color: Colors.black54),
              ),
              actions: [
                Icon(Icons.more_vert, color: Colors.black54),
                SizedBox(width: 16),
              ],
              pinned: false,
              floating: true,
            ),
      
            // Main Content Sliver
            SliverToBoxAdapter(
              child: Column(
                children: [
                  // Presentation Card
                  Container(
                    margin: EdgeInsets.all(16),
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: kyellow),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Business Strategy Presentation',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'June 05, Tue  10:00 - 11:00 AM',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.green[100],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'Ongoing',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.green[700],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                border: Border.all(color: kyellow),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Text(
                                'Attendance',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: kyellow,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Spacer(),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                border: Border.all(color: kyellow),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Text(
                                'Pause',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: kyellow,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
      
            // Timer and Progress Sliver
            SliverPersistentHeader(
              pinned: true,
              delegate: _TimerSliverDelegate(),
            ),
      
            // Agenda Items Sliver
            SliverToBoxAdapter(
              child: Container(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Agendas',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.amber[700],
                          ),
                        ),
                        Container(
                          padding:
                              EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.amber),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Next',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.amber[700],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(width: 4),
                              Icon(Icons.arrow_forward,
                                  size: 14, color: Colors.amber[700]),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
      
                    // Agenda Items
                    _buildAgendaItem(
                        '10:40', 'Execution Plan', '10 minutes', false),
                    _buildAgendaItem(
                        '10:50', 'KPIs & Metrics', '10 minutes', true),
                    _buildAgendaItem('11:00', 'Timeline', '10 minutes', false),
                    _buildAgendaItem('11:10', 'Q&A', '10 minutes', false),
      
                    SizedBox(height: 24),
      
                    // Details Section
                    Container(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Details',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.amber[700],
                            ),
                          ),
                          SizedBox(height: 16),
                          Text(
                            'Title',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.amber[700],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Welcome & Introductions',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black87,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 16),
                          Text(
                            'Description',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.amber[700],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Lorem ipsum dolor sit amet consectetur. Et molestie pharetra vitae consequat.',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                              height: 1.4,
                            ),
                          ),
                          SizedBox(height: 16),
                          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                children: [
                                  Text(
                                    'Speaker',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.amber[700],
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'Ahmed',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[600],
                                      height: 1.4,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Text(
                                    'Time',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.amber[700],
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    '10:00-11:00',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[600],
                                      height: 1.4,
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                          SizedBox(height: 16,),
                            Text(
                                    'Attachments',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.amber[700],
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                          Container(
                            height: 40,
                            decoration: BoxDecoration(border: Border.all(color: kGreyNormal),borderRadius: BorderRadius.circular(5)),
                            child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Icon(Icons.document_scanner),
                                Text('Agenda Document',style: Theme.of(context).textTheme.titleSmall),
                                Icon(Icons.download)
                              ],
                            ),
                          ),
                          SizedBox(height: 4,),
                          Container(
                            height: 40,
                            decoration: BoxDecoration(border: Border.all(color: kGreyNormal),borderRadius: BorderRadius.circular(5)),
                            child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Icon(Icons.document_scanner),
                                Text('Agenda Document',style: Theme.of(context).textTheme.titleSmall),
                                Icon(Icons.download)
                              ],
                            ),
                          ),
                          SizedBox(height: 16,),
                          CommentsSection() 
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      
        // Bottom Navigation
      ),
    );
  }

  Widget _buildAgendaItem(
      String time, String title, String duration, bool isActive) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 60,
            height: 32,
            decoration: BoxDecoration(
              color: isActive ? Colors.amber : Colors.grey[100],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Text(
                time,
                style: TextStyle(
                  fontSize: 12,
                  color: isActive ? Colors.white : Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          SizedBox(width: 16),
          Container(
            width: 2,
            height: 40,
            color: isActive ? Colors.amber : Colors.grey[300],
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  duration,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TimerSliverDelegate extends SliverPersistentHeaderDelegate {
  @override
  double get minExtent => 80.0;

  @override
  double get maxExtent => 80.0;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          // Timer Display
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                '0 m',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                '10:05',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.amber[700],
                ),
              ),
              Text(
                '01 hr',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 12),

          // Progress Bar
          Container(
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(2),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: 0.67, // Approximately 10 minutes out of 60
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}


class CommentsSection extends StatefulWidget {
  const CommentsSection({super.key});

  @override
  _CommentsSectionState createState() => _CommentsSectionState();
}

class _CommentsSectionState extends State<CommentsSection> {
  int selectedTab = 0; // 0: Public, 1: Private, 2: Personal Notes
  TextEditingController commentController = TextEditingController();
  
  List<Comment> comments = [
    Comment(
      author: "Anjali Rao, Marketing Team",
      content: "I suggest we allocate more budget to influencer partnerships since last quarter's campaign brought in 28% more engagement.",
      time: "10:30 AM",
      type: CommentType.Public,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Comments Header
        Text(
          'Comments',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 4),
        
        // Tab Bar
        Container(
          child: Row(
            children: [
              Expanded(child: _buildTab('Public', 0)),
              Expanded(child: _buildTab('Private (Moderator)', 1)),
              Expanded(child: _buildTab('Personal Notes', 2)),
            ],
          ),
        ),
        SizedBox(height: 16),
        
        // Comments List
        _buildCommentsList(),
        
        SizedBox(height: 16),
        
        // Add Comment Section
        Row(
          children: [
            Expanded(
              child: Container(
                height: 40,
                child: TextField(
                  controller: commentController,
                  decoration: InputDecoration(
                    hintText: 'Add a Comment...',
                    hintStyle: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[500],
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey[300]!),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey[300]!),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.amber),
                    ),
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                ),
              ),
            ),
            SizedBox(width: 8),
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: Colors.amber,
                borderRadius: BorderRadius.circular(8),
              ),
              child: IconButton(
                onPressed: _addComment,
                icon: Icon(Icons.send, color: Colors.white, size: 18),
                padding: EdgeInsets.zero,
              ),
            ),
          ],
        ),
      ],
    );
  }
  
  Widget _buildTab(String title, int index) {
    bool isSelected = selectedTab == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = index;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        margin: EdgeInsets.only(right: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.amber.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: isSelected ? Border.all(color: Colors.amber) : null,
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 12,
            color: isSelected ? Colors.amber[700] : Colors.grey[600],
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
  
  Widget _buildCommentsList() {
    List<Comment> filteredComments = comments.where((comment) {
      switch (selectedTab) {
        case 0:
          return comment.type == CommentType.Public;
        case 1:
          return comment.type == CommentType.Private;
        case 2:
          return comment.type == CommentType.PersonalNotes;
        default:
          return false;
      }
    }).toList();
    
    if (filteredComments.isEmpty) {
      return Container(
        height: 60,
        child: Center(
          child: Text(
            'No comments yet',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
        ),
      );
    }
    
    return Column(
      children: filteredComments.map((comment) => _buildCommentItem(comment)).toList(),
    );
  }
  
  Widget _buildCommentItem(Comment comment) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                comment.author,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              Text(
                comment.time,
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
          SizedBox(height: 6),
          Text(
            comment.content,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey[700],
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
  
  void _addComment() {
    if (commentController.text.trim().isNotEmpty) {
      setState(() {
        CommentType type;
        switch (selectedTab) {
          case 0:
            type = CommentType.Public;
            break;
          case 1:
            type = CommentType.Private;
            break;
          case 2:
            type = CommentType.PersonalNotes;
            break;
          default:
            type = CommentType.Public;
        }
        
        comments.add(Comment(
          author: "You",
          content: commentController.text.trim(),
          time: "${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')} ${DateTime.now().hour >= 12 ? 'PM' : 'AM'}",
          type: type,
        ));
        commentController.clear();
      });
    }
  }
}

enum CommentType {
  Public,
  Private,
  PersonalNotes,
}

class Comment {
  final String author;
  final String content;
  final String time;
  final CommentType type;
  
  Comment({
    required this.author,
    required this.content,
    required this.time,
    required this.type,
  });
}