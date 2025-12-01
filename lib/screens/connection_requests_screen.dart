import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../services/static_data_service.dart';
import '../utils/constants.dart';
import '../widgets/connection_request_card.dart';

class ConnectionRequestsScreen extends StatefulWidget {
  @override
  _ConnectionRequestsScreenState createState() => _ConnectionRequestsScreenState();
}

class _ConnectionRequestsScreenState extends State<ConnectionRequestsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }
  
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Connections'),
        automaticallyImplyLeading: false,
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppConstants.primaryColor,
          unselectedLabelColor: AppConstants.textSecondary,
          indicatorColor: AppConstants.primaryColor,
          tabs: [
            Tab(text: 'Incoming'),
            Tab(text: 'Outgoing'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildIncomingRequests(),
          _buildOutgoingRequests(),
        ],
      ),
    );
  }
  
  Widget _buildIncomingRequests() {
    return Consumer<StaticDataService>(
      builder: (context, dataService, child) {
        final incomingRequests = dataService.incomingRequests;
        
        if (incomingRequests.isEmpty) {
          return _buildEmptyState(
            icon: Icons.inbox,
            title: 'No incoming requests',
            subtitle: 'When investors or startups want to connect\nwith you, they\'ll appear here',
          );
        }
        
        return ListView.builder(
          padding: AppConstants.defaultPadding,
          itemCount: incomingRequests.length,
          itemBuilder: (context, index) {
            final request = incomingRequests[index];
            return ConnectionRequestCard(
              request: request,
              onAccept: () => _handleAcceptRequest(request.id, dataService),
              onDecline: () => _handleDeclineRequest(request.id, dataService),
              isIncoming: true,
            );
          },
        );
      },
    );
  }
  
  Widget _buildOutgoingRequests() {
    return Consumer<StaticDataService>(
      builder: (context, dataService, child) {
        final outgoingRequests = dataService.outgoingRequests;
        
        if (outgoingRequests.isEmpty) {
          return _buildEmptyState(
            icon: Icons.send,
            title: 'No outgoing requests',
            subtitle: 'Connection requests you send to others\nwill appear here',
          );
        }
        
        return ListView.builder(
          padding: AppConstants.defaultPadding,
          itemCount: outgoingRequests.length,
          itemBuilder: (context, index) {
            final request = outgoingRequests[index];
            return ConnectionRequestCard(
              request: request,
              onCancel: () => _handleCancelRequest(request.id, dataService),
              isIncoming: false,
            );
          },
        );
      },
    );
  }
  
  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 80,
            color: AppConstants.textSecondary.withOpacity(0.5),
          ),
          SizedBox(height: 16),
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: AppConstants.textSecondary,
            ),
          ),
          SizedBox(height: 8),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppConstants.textSecondary.withOpacity(0.7),
            ),
          ),
          SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              DefaultTabController.of(context).animateTo(0);
            },
            icon: Icon(Icons.explore),
            label: Text('Discover Connections'),
          ),
        ],
      ),
    );
  }
  
  void _handleAcceptRequest(String requestId, StaticDataService dataService) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Accept Connection'),
          content: Text('Are you sure you want to accept this connection request?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                dataService.acceptConnectionRequest(requestId);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Connection request accepted!'),
                    backgroundColor: AppConstants.successColor,
                  ),
                );
              },
              child: Text('Accept'),
            ),
          ],
        );
      },
    );
  }
  
  void _handleDeclineRequest(String requestId, StaticDataService dataService) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Decline Connection'),
          content: Text('Are you sure you want to decline this connection request?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppConstants.errorColor,
              ),
              onPressed: () {
                Navigator.pop(context);
                dataService.declineConnectionRequest(requestId);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Connection request declined'),
                    backgroundColor: AppConstants.errorColor,
                  ),
                );
              },
              child: Text('Decline'),
            ),
          ],
        );
      },
    );
  }
  
  void _handleCancelRequest(String requestId, StaticDataService dataService) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Cancel Request'),
          content: Text('Are you sure you want to cancel this connection request?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Keep Request'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppConstants.errorColor,
              ),
              onPressed: () {
                Navigator.pop(context);
                dataService.declineConnectionRequest(requestId);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Connection request cancelled')),
                );
              },
              child: Text('Cancel Request'),
            ),
          ],
        );
      },
    );
  }
}