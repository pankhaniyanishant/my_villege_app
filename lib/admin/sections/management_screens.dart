import 'package:flutter/material.dart';
import 'package:my_village/admin/sections/content_management_screen.dart';

class EducationManagement extends StatelessWidget {
  const EducationManagement({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentManagementScreen(
      title: 'Education Management',
      category: 'education',
      icon: Icons.school,
      fetchFunction: (adminService) => adminService.getEducation(),
      createFunction: (adminService, content) => adminService.createEducation(content),
      updateFunction: (adminService, content) => adminService.updateEducation(content),
      deleteFunction: (adminService, id) => adminService.deleteEducation(id),
    );
  }
}

class HealthManagement extends StatelessWidget {
  const HealthManagement({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentManagementScreen(
      title: 'Health & Emergency Management',
      category: 'health',
      icon: Icons.local_hospital,
      fetchFunction: (adminService) => adminService.getHealth(),
      createFunction: (adminService, content) => adminService.createHealth(content),
      updateFunction: (adminService, content) => adminService.updateHealth(content),
      deleteFunction: (adminService, id) => adminService.deleteHealth(id),
    );
  }
}

class JobsBusinessManagement extends StatelessWidget {
  const JobsBusinessManagement({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentManagementScreen(
      title: 'Jobs & Business Management',
      category: 'jobs',
      icon: Icons.work,
      fetchFunction: (adminService) => adminService.getJobBusiness(),
      createFunction: (adminService, content) => adminService.createJobBusiness(content),
      updateFunction: (adminService, content) => adminService.updateJobBusiness(content),
      deleteFunction: (adminService, id) => adminService.deleteJobBusiness(id),
    );
  }
}

class AgricultureManagement extends StatelessWidget {
  const AgricultureManagement({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentManagementScreen(
      title: 'Agriculture Management',
      category: 'agriculture',
      icon: Icons.agriculture,
      fetchFunction: (adminService) => adminService.getAgriculture(),
      createFunction: (adminService, content) => adminService.createAgriculture(content),
      updateFunction: (adminService, content) => adminService.updateAgriculture(content),
      deleteFunction: (adminService, id) => adminService.deleteAgriculture(id),
    );
  }
}

class ServicesManagement extends StatelessWidget {
  const ServicesManagement({super.key});

  @override
  Widget build(BuildContext context) {
    return ContentManagementScreen(
      title: 'Services Management',
      category: 'services',
      icon: Icons.miscellaneous_services,
      fetchFunction: (adminService) => adminService.getServices(),
      createFunction: (adminService, content) => adminService.createService(content),
      updateFunction: (adminService, content) => adminService.updateService(content),
      deleteFunction: (adminService, id) => adminService.deleteService(id),
    );
  }
}
