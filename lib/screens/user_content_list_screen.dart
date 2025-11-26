import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_village/services/user_data_service.dart';
import 'package:my_village/models/admin/content_model.dart';
import 'package:my_village/models/admin/event_model.dart';

class UserContentListScreen extends StatefulWidget {
  final String title;
  final Color gradientStart;
  final Color gradientEnd;
  final IconData icon;
  final dynamic Function(UserDataService) fetchFunction;

  const UserContentListScreen({
    super.key,
    required this.title,
    required this.gradientStart,
    required this.gradientEnd,
    required this.icon,
    required this.fetchFunction,
  });

  @override
  State<UserContentListScreen> createState() => _UserContentListScreenState();
}

class _UserContentListScreenState extends State<UserContentListScreen> {
  final UserDataService _userDataService = UserDataService();
  List<dynamic> contentList = [];
  bool _isLoading = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadContent();
  }

  Future<void> _loadContent() async {
    try {
      setState(() => _isLoading = true);
      final content = await widget.fetchFunction(_userDataService);
      setState(() {
        contentList = content;
        _isLoading = false;
        _errorMessage = '';
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [widget.gradientStart, widget.gradientEnd],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        centerTitle: true,
        title: Text(
          widget.title,
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _errorMessage.isNotEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 64,
                        color: Colors.redAccent,
                      ),
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Text(
                          'Error: $_errorMessage',
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: _loadContent,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                )
              : contentList.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            widget.icon,
                            size: 64,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No content available',
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: contentList.length,
                      itemBuilder: (context, index) {
                        final content = contentList[index];
                        return _buildContentCard(context, content, isDark);
                      },
                    ),
    );
  }

  Widget _buildContentCard(BuildContext context, dynamic content, bool isDark) {
    final isEvent = content is EventModel;
    late EventModel eventModel;
    late ContentModel contentModel;
    late DateTime dateToDisplay;
    late String title;
    late String description;

    if (isEvent) {
      eventModel = content;
      dateToDisplay = eventModel.eventDate;
      title = eventModel.title;
      description = eventModel.description;
    } else {
      contentModel = content;
      dateToDisplay = contentModel.createdAt;
      title = contentModel.title;
      description = contentModel.description;
    }

    final formattedDate = '${dateToDisplay.day}/${dateToDisplay.month}/${dateToDisplay.year}';

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 12),

            // Description
            Text(
              description,
              style: GoogleFonts.poppins(
                fontSize: 14,
                height: 1.5,
                color: isDark ? Colors.grey[400] : Colors.grey[700],
              ),
            ),
            const SizedBox(height: 12),

            // For Events: Show organizer and date
            if (isEvent) ...[
              if (eventModel.organizerName != null && eventModel.organizerName!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Icon(
                        Icons.person,
                        size: 16,
                        color: isDark ? Colors.blueAccent : Colors.blue,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          '${eventModel.organizerName} (${eventModel.organizerContact ?? 'No contact'})',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: isDark ? Colors.blueAccent : Colors.blue,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              if (eventModel.location != null && eventModel.location!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 16,
                        color: Colors.redAccent,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          eventModel.location!,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: isDark ? Colors.grey[300] : Colors.grey[700],
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
            ] else ...[
              // For ContentModel: Show contact and location
              if (contentModel.contactInfo != null && contentModel.contactInfo!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Icon(
                        Icons.phone,
                        size: 16,
                        color: isDark ? Colors.blueAccent : Colors.blue,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          contentModel.contactInfo!,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: isDark ? Colors.blueAccent : Colors.blue,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              if (contentModel.location != null && contentModel.location!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 16,
                        color: Colors.redAccent,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          contentModel.location!,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: isDark ? Colors.grey[300] : Colors.grey[700],
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
            ],

            // Date
            Row(
              children: [
                Icon(
                  Icons.calendar_today,
                  size: 14,
                  color: isDark ? Colors.grey[500] : Colors.grey[500],
                ),
                const SizedBox(width: 6),
                Text(
                  formattedDate,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: isDark ? Colors.grey[500] : Colors.grey[600],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
