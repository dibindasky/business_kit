class SocketEndpoints {
  // ----------------------------------------------------------------------------
  // common modules
  static const notification = '';

  // ----------------------------------------------------------------------------
  // Task Module

  // [ Local base url for chat  ]
    // static const taskChat =
    //     'wss://9jdcxxr1-10000.inc1.devtunnels.ms/ws/task/{task_id}/';
    // static const messageCount =
    //     'wss://9jdcxxr1-10000.inc1.devtunnels.ms/ws/messages/tasks/';
    // static const taskDetail =
    //     'wss://9jdcxxr1-10000.inc1.devtunnels.ms/ws/task_detail/{task_id}/';
    // static const bizcardNotification =
    //     'wss://9jdcxxr1-10000.inc1.devtunnels.ms/ws/messages/bizcards/';
    // static const attendanceNotification =
    //     'wss://9jdcxxr1-10000.inc1.devtunnels.ms/ws/messages/attendance/';

  // [ Render base url for chat  ]
  // static const taskChat = 'ws://bizkit.onrender.com/ws/task/{task_id}/';
  // static const messageCount = 'ws://bizkit.onrender.com/ws/messages/tasks/';
  // static const taskDetail =
  //     'ws://bizkit.onrender.com/ws/task_detail/{task_id}/';
  // static const bizcardNotification =
  //     'ws://bizkit.onrender.com/ws/messages/bizcards/';
  // static const attendanceNotification =
  //     'ws://bizkit.onrender.com/ws/messages/attendance/';

  // ----------------------------------------------------------------------------
  // [ AWS base url for chat  ]
  // static const taskChat = 'ws://3.111.38.64/ws/task/{task_id}/';
  // static const messageCount = 'ws://3.111.38.64/ws/messages/tasks/';
  // static const taskDetail = 'ws://3.111.38.64/ws/task_detail/{task_id}/';
  // static const bizcardNotification = 'ws://3.111.38.64/ws/messages/bizcards/';
  // static const attendanceNotification = 'ws://3.111.38.64/ws/messages/attendance/';

  // ----------------------------------------------------------------------------
  // [ beta launch AWS base url for chat  ]
  static const taskChat = 'wss://bizkit.club/ws/task/{task_id}/';
  static const messageCount = 'wss://bizkit.club/ws/messages/tasks/';
  static const taskDetail = 'wss://bizkit.club/ws/task_detail/{task_id}/';
  static const bizcardNotification = 'wss://bizkit.club/ws/messages/bizcards/';
  static const attendanceNotification =
      'wss://bizkit.club/ws/messages/attendance/';
}
