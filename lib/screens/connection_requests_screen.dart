import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../controllers/data_controller.dart';
import '../utils/constants.dart';
import '../widgets/connection_request_card.dart';

class ConnectionRequestsScreen extends StatefulWidget {
  const ConnectionRequestsScreen({super.key});

  @override
  State<ConnectionRequestsScreen> createState() => _ConnectionRequestsScreenState();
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
    return Consumer<DataController>(
      builder: (context, dataController, child) {
        if (dataController.isLoading) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppConstants.primaryColor,
            ),
          );
        }

        return Column(
          children: [
            _buildTabBar(dataController),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildIncomingRequests(dataController),
                  _buildOutgoingRequests(dataController),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTabBar(DataController dataController) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          color: AppConstants.primaryColor,
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        ),
        labelColor: Colors.white,
        unselectedLabelColor: AppConstants.textSecondary,
        labelStyle: const TextStyle(fontWeight: FontWeight.w600),
        tabs: [
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Incoming'),
                if (dataController.incomingRequests.isNotEmpty) ..[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${dataController.incomingRequests.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Outgoing'),
                if (dataController.outgoingRequests.isNotEmpty) ..[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.orange[400],
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${dataController.outgoingRequests.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIncomingRequests(DataController dataController) {
    final incomingRequests = dataController.incomingRequests;

    if (incomingRequests.isEmpty) {
      return _buildEmptyState(
        icon: Icons.inbox_outlined,
        title: 'No incoming requests',
        subtitle: 'Connection requests from others will appear here',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: incomingRequests.length,
      itemBuilder: (context, index) {
        final request = incomingRequests[index];
        return ConnectionRequestCard(
          request: request,
          isIncoming: true,
          onAccept: () => _showConfirmationDialog(
            context,
            'Accept Connection Request',
            'Are you sure you want to accept this connection request from ${request.fromUser.name}?',
            () => dataController.acceptConnectionRequest(request.id),
          ),
          onDecline: () => _showConfirmationDialog(
            context,
            'Decline Connection Request',
            'Are you sure you want to decline this connection request from ${request.fromUser.name}?',
            () => dataController.declineConnectionRequest(request.id),
          ),
        );
      },
    );
  }

  Widget _buildOutgoingRequests(DataController dataController) {
    final outgoingRequests = dataController.outgoingRequests;

    if (outgoingRequests.isEmpty) {
      return _buildEmptyState(
        icon: Icons.send_outlined,
        title: 'No outgoing requests',
        subtitle: 'Connection requests you send will appear here',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: outgoingRequests.length,
      itemBuilder: (context, index) {
        final request = outgoingRequests[index];
        return ConnectionRequestCard(
          request: request,
          isIncoming: false,
          onCancel: () => _showConfirmationDialog(
            context,
            'Cancel Connection Request',
            'Are you sure you want to cancel your connection request to ${request.toUser.name}?',
            () => dataController.declineConnectionRequest(request.id),
          ),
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
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _showConfirmationDialog(
    BuildContext context,
    String title,
    String content,
    VoidCallback onConfirm,
  ) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(content),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                onConfirm();
                Navigator.of(context).pop();
                _showSuccessSnackbar(context);
              },
              child: const Text('Confirm'),
            ),
          ],
        );
      },
    );
  }

  void _showSuccessSnackbar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Action completed successfully!'),
        backgroundColor: AppConstants.primaryColor,
        duration: Duration(seconds: 2),
      ),
    );
  }
}