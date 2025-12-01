import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/message.dart';
import '../services/static_data_service.dart';
import '../utils/constants.dart';

class MessageBubble extends StatelessWidget {
  final Message message;
  
  const MessageBubble({Key? key, required this.message}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Consumer<StaticDataService>(
      builder: (context, dataService, child) {
        final isCurrentUser = message.senderId == dataService.currentUser?.id;
        
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 4),
          child: Row(
            mainAxisAlignment: isCurrentUser ? MainAxisAlignment.end : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!isCurrentUser) ...
              [
                CircleAvatar(
                  radius: 16,
                  backgroundImage: NetworkImage(message.senderImageUrl),
                ),
                SizedBox(width: 8),
              ],
              Flexible(
                child: Container(
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width * 0.7,
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: isCurrentUser 
                        ? AppConstants.primaryColor 
                        : AppConstants.backgroundColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                      bottomLeft: isCurrentUser ? Radius.circular(16) : Radius.circular(4),
                      bottomRight: isCurrentUser ? Radius.circular(4) : Radius.circular(16),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (!isCurrentUser)
                        Text(
                          message.senderName,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppConstants.primaryColor,
                          ),
                        ),
                      if (!isCurrentUser) SizedBox(height: 2),
                      Text(
                        message.content,
                        style: TextStyle(
                          color: isCurrentUser ? Colors.white : AppConstants.textPrimary,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 4),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            DateFormat('HH:mm').format(message.timestamp),
                            style: TextStyle(
                              color: isCurrentUser 
                                  ? Colors.white.withOpacity(0.7) 
                                  : AppConstants.textSecondary,
                              fontSize: 10,
                            ),
                          ),
                          if (isCurrentUser) ...
                          [
                            SizedBox(width: 4),
                            Icon(
                              message.isRead ? Icons.done_all : Icons.done,
                              size: 12,
                              color: message.isRead 
                                  ? Colors.blue[300] 
                                  : Colors.white.withOpacity(0.7),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              if (isCurrentUser) ...
              [
                SizedBox(width: 8),
                CircleAvatar(
                  radius: 16,
                  backgroundImage: NetworkImage(message.senderImageUrl),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}