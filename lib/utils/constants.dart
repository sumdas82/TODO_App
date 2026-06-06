import 'package:flutter/material.dart';

class AppColors {
  //Primary colors
  static const Color primary = Color(0xFF6366F1);
  static const Color primaryLight = Color(0xFFE0E7FF);
  static const Color primaryDark = Color(0xFF4F46E5);

  //Background colors
  static const Color background = Color(0XFFFFFFFF);
  static const Color cardBackground = Color(0xFFF8FAFC);

  // Text colors

  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textLight = Color(0xFFA1A1A1);

  // Priority colors
  static const Color highPriority = Color(0xFFEF4444);
  static const Color mediumPriority = Color(0xFFF59E0B);
  static const Color lowPriority = Color(0xFF10B981);

  // Status colors
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);

  // Border & divider
  static const Color border = Color(0xFFE2E8F0);
}

class AppTextStyles {
  //App title/header
  static const TextStyle appTitle = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );
  // Task titles
  static const TextStyle taskTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  // Task subtitle/metadata
  static const TextStyle taskSubtitle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );

  // Button text
  static const TextStyle buttonText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  // Form labels
  static const TextStyle label = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  // Body text
  static const TextStyle body = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
  );
}

class AppSpacing {
  static const double xs = 4.0; // Extra small
  static const double sm = 8.0; // Small
  static const double md = 16.0; // Medium (most common)
  static const double lg = 24.0; // Large
  static const double xl = 32.0; // Extra large
}

class AppBorderRadius {
  static const double sm = 8.0; // Small rounded corners
  static const double md = 12.0; // Medium
  static const double lg = 16.0; // Large
  static const double full = 100.0; // Fully rounded
}

class AppStrings {
  // App name
  static const String appName = 'TaskFlow';

  // Button labels
  static const String addTask = 'Add Task';
  static const String editTask = 'Edit Task';
  static const String deleteTask = 'Delete Task';
  static const String save = 'Save';
  static const String cancel = 'Cancel';
  static const String delete = 'Delete';

  // Messages
  static const String deleteConfirm =
      'Are you sure you want to delete this task?';
  static const String noTasks = 'No tasks yet. Create one to get started!';

  // Form labels
  static const String search = 'Search tasks';
  static const String taskTitle = 'Task Title';
  static const String taskDescription = 'Description (Optional)';
  static const String category = 'Category';
  static const String priority = 'Priority';
  static const String dueDate = 'Due Date';
  static const String noDueDate = 'No due date';

  // Priority labels
  static const String low = 'Low';
  static const String medium = 'Medium';
  static const String high = 'High';
}
