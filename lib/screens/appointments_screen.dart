import 'package:flutter/material.dart';

import '../contract/keys.dart';
import '../contract/service_scope.dart';
import '../models/appointment.dart';

class AppointmentsScreen extends StatefulWidget {
  const AppointmentsScreen({super.key});

  @override
  State<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends State<AppointmentsScreen> {
  Future<List<Appointment>>? _appointmentsFuture;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _appointmentsFuture ??= ServiceScope.of(context).store.getAll();
  }

  void _refresh() {
    setState(() {
      _appointmentsFuture = ServiceScope.of(context).store.getAll();
    });
  }

  Future<void> _confirmDelete(Appointment appt) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete booking'),
        content: Text('Delete appointment for ${appt.patientName}?'),
        actions: [
          TextButton(
            key: K.cancelDelete,
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            key: K.confirmDelete,
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true && appt.id != null && mounted) {
      await ServiceScope.of(context).store.delete(appt.id!);
      _refresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My appointments')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FutureBuilder<List<Appointment>>(
          future: _appointmentsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            final items = snapshot.data ?? [];
            if (items.isEmpty) {
              return const Center(
                child: Text(
                  'No bookings yet.',
                  key: K.emptyAppointments,
                  style: TextStyle(fontSize: 16, color: Color(0xFF757575)),
                ),
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Total: ${items.length}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: ListView.separated(
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final appt = items[index];
                      return Card(
                        key: appt.id != null
                            ? K.appointmentCard(appt.id!)
                            : null,
                        margin: EdgeInsets.zero,
                        child: ListTile(
                          title: Text(
                            appt.patientName,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            'Dr. ${appt.doctorName}\n${appt.date} · ${appt.time}',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF757575),
                            ),
                          ),
                          isThreeLine: true,
                          trailing: IconButton(
                            key: appt.id != null
                                ? K.appointmentDelete(appt.id!)
                                : null,
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _confirmDelete(appt),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
