import 'package:crudanimationbloc/screens/model.dart';
import 'package:flutter/material.dart';

class TaskCard extends StatefulWidget {
  final TaskModel task;
  final VoidCallback onDelete;

  const TaskCard({super.key, required this.task, required this.onDelete});

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard>
    with SingleTickerProviderStateMixin {
  bool isExpanded = false;
  bool isDeleting = false;

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    _fadeAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(_controller);
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.8).animate(_controller);

    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) {
        setState(() {
          isExpanded = true;
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> deleteTask() async {
    setState(() {
      isDeleting = true;
    });

    await _controller.forward();
    widget.onDelete();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: isDeleting ? _fadeAnimation : AlwaysStoppedAnimation(1),
      child: ScaleTransition(
        scale: isDeleting ? _scaleAnimation : AlwaysStoppedAnimation(1),
        child: AnimatedContainer(
          duration: Duration(milliseconds: 400),
          curve: Curves.easeInOut,
          margin: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          padding: EdgeInsets.all(16),
          height: isExpanded ? 95 : 70,
          decoration: BoxDecoration(
            color: isExpanded ? Colors.white : Colors.grey.shade200,
            borderRadius: BorderRadius.circular(isExpanded ? 20 : 12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.07),
                blurRadius: isExpanded ? 10 : 4,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                height: 45,
                width: 45,
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.task_alt, color: Colors.blue),
              ),
              SizedBox(width: 14),
              Expanded(
                child: Text(
                  widget.task.title,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
              IconButton(
                onPressed: deleteTask,
                icon: Icon(Icons.delete, color: Colors.red),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
