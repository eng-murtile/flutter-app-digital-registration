import 'package:flutter/material.dart';
import '../../services/api_service.dart';
import '../../models/birth_record_model.dart';
import '../../models/id_request_model.dart';

class StatusScreen extends StatefulWidget {
  const StatusScreen({super.key});

  @override
  State<StatusScreen> createState() => _StatusScreenState();
}

class _StatusScreenState extends State<StatusScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<BirthRecord> _birthRecords = [];
  List<IDRequest> _idRequests = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _fetchData();
  }

  Future<void> _fetchData() async {
    setState(() => _isLoading = true);
    try {
      final birthData = await ApiService.get('/birth-records/my-records');
      final idData = await ApiService.get('/id-requests/my-requests');

      if (!mounted) return;
      
      setState(() {
        _birthRecords = (birthData as List).map((e) => BirthRecord.fromJson(e)).toList();
        _idRequests = (idData as List).map((e) => IDRequest.fromJson(e)).toList();
        _isLoading = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to load data: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Application Status'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Birth Records'),
            Tab(text: 'ID Requests'),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
              controller: _tabController,
              children: [
                _buildBirthList(),
                _buildIdList(),
              ],
            ),
    );
  }

  Widget _buildBirthList() {
    if (_birthRecords.isEmpty) {
      return const Center(child: Text('No birth records found.'));
    }
    return ListView.builder(
      itemCount: _birthRecords.length,
      itemBuilder: (context, index) {
        final record = _birthRecords[index];
        return Card(
          margin: const EdgeInsets.all(8.0),
          child: ListTile(
            title: Text(record.childFullName),
            subtitle: Text('Born: ${record.dateOfBirth.toLocal().toString().split(' ')[0]}'),
            trailing: Chip(
              label: Text(record.status),
              backgroundColor: _getStatusColor(record.status),
            ),
          ),
        );
      },
    );
  }

  Widget _buildIdList() {
    if (_idRequests.isEmpty) {
      return const Center(child: Text('No ID applications found.'));
    }
    return ListView.builder(
      itemCount: _idRequests.length,
      itemBuilder: (context, index) {
        final request = _idRequests[index];
        return Card(
          margin: const EdgeInsets.all(8.0),
          child: ListTile(
            title: Text(request.fullName),
            subtitle: Text('Phone: ${request.phoneNumber}'),
            trailing: Chip(
              label: Text(request.status),
              backgroundColor: _getStatusColor(request.status),
            ),
          ),
        );
      },
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return Colors.green.shade100;
      case 'rejected':
        return Colors.red.shade100;
      default:
        return Colors.orange.shade100;
    }
  }
}
