import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_village/services/admin_service.dart';
import 'package:my_village/models/admin/content_model.dart';
import 'package:my_village/admin/sections/forms/content_form_page.dart';

// Generic Content Management Screen
class ContentManagementScreen extends StatefulWidget {
  final String title;
  final String category;
  final IconData icon;
  final Function(AdminService) fetchFunction;
  final Function(AdminService, ContentModel) createFunction;
  final Function(AdminService, ContentModel) updateFunction;
  final Function(AdminService, String) deleteFunction;

  const ContentManagementScreen({
    super.key,
    required this.title,
    required this.category,
    required this.icon,
    required this.fetchFunction,
    required this.createFunction,
    required this.updateFunction,
    required this.deleteFunction,
  });

  @override
  State<ContentManagementScreen> createState() => _ContentManagementScreenState();
}

class _ContentManagementScreenState extends State<ContentManagementScreen> {
  final AdminService _adminService = AdminService();
  List<ContentModel> contentList = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadContent();
  }

  Future<void> _loadContent() async {
    try {
      setState(() => _isLoading = true);
      final list = await widget.fetchFunction(_adminService);
      setState(() {
        contentList = list;
        _isLoading = false;
      });
    } catch (e) {
      _showSnackBar('Error loading content: $e', Colors.red);
      setState(() => _isLoading = false);
    }
  }

  void _showSnackBar(String message, Color bgColor) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: bgColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _navigateToContentForm({ContentModel? content}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ContentFormPage(
          contentType: widget.category,
          title: widget.title,
          content: content,
        ),
      ),
    );
    if (result == true) {
      _loadContent();
    }
  }

  void _deleteContent(String contentId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).cardColor,
        title: const Text('Delete Content'),
        content: const Text('Are you sure you want to delete this content?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CANCEL'),
          ),
          ElevatedButton(
            onPressed: () async {
              try {
                await widget.deleteFunction(_adminService, contentId);
                Navigator.pop(context);
                _loadContent();
                _showSnackBar('✅ Content deleted successfully!', Colors.green);
              } catch (e) {
                _showSnackBar('Error: $e', Colors.red);
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('DELETE'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        title: Text(
          widget.title,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToContentForm(),
        backgroundColor: Colors.blueAccent,
        child: const Icon(Icons.add),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : contentList.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        widget.icon,
                        size: 64,
                        color: isDark ? Colors.grey[600] : Colors.grey[400],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No content yet',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          color: isDark ? Colors.grey[400] : Colors.grey[600],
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
                    return Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        title: Text(
                          content.title,
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            color: isDark ? Colors.white : Colors.black,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              content.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: isDark ? Colors.grey[400] : Colors.grey[600],
                              ),
                            ),
                            if (content.location != null)
                              Text(
                                '📍 ${content.location}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: isDark ? Colors.grey[500] : Colors.grey[500],
                                ),
                              ),
                          ],
                        ),
                        trailing: PopupMenuButton(
                          itemBuilder: (context) => [
                            PopupMenuItem(
                              child: const Text('Edit'),
                              onTap: () => _navigateToContentForm(content: content),
                            ),
                            PopupMenuItem(
                              child: const Text('Delete'),
                              onTap: () => _deleteContent(content.id),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
