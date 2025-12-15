import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/subject_weight_provider.dart';
import '../../../data/models/subject_weight_model.dart';
import '../../../core/app_theme.dart';

class GradeWeightsScreen extends ConsumerWidget {
  const GradeWeightsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weightsAsync = ref.watch(subjectWeightsControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Grade Weight Configuration'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1976D2), Color(0xFF2196F3)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: weightsAsync.when(
        data: (weights) => weights.isEmpty
            ? _buildEmptyState(context)
            : RefreshIndicator(
                onRefresh: () async {
                  ref.invalidate(subjectWeightsControllerProvider);
                },
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: weights.length,
                  itemBuilder: (context, index) {
                    final weight = weights[index];
                    return _WeightCard(weight: weight);
                  },
                ),
              ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 60, color: Colors.red.shade300),
              const SizedBox(height: 16),
              Text(
                'Error: $err',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.calculate_outlined,
            size: 100,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 16),
          Text(
            'No Subjects Found',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Please add subjects first in Master Data',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _WeightCard extends ConsumerWidget {
  final SubjectWeight weight;

  const _WeightCard({required this.weight});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasCustomWeights = weight.id != null;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryBlue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.book,
                    color: AppTheme.primaryBlue,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        weight.subjectName ?? 'Unknown Subject',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            hasCustomWeights ? Icons.check_circle : Icons.info_outline,
                            size: 14,
                            color: hasCustomWeights ? Colors.green : Colors.orange,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            hasCustomWeights ? 'Custom Weights' : 'Default Weights',
                            style: TextStyle(
                              fontSize: 12,
                              color: hasCustomWeights ? Colors.green : Colors.orange,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.edit_outlined),
                  color: AppTheme.primaryBlue,
                  onPressed: () {
                    _showEditDialog(context, ref, weight);
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 12),
            
            // Weight Distribution
            _buildWeightRow('Assignment', weight.assignmentWeight, Colors.blue),
            const SizedBox(height: 8),
            _buildWeightRow('Mid Term', weight.midtermWeight, Colors.green),
            const SizedBox(height: 8),
            _buildWeightRow('Final Exam', weight.finalWeight, Colors.orange),
          ],
        ),
      ),
    );
  }

  Widget _buildWeightRow(String label, double percentage, Color color) {
    return Row(
      children: [
        SizedBox(
          width: 100,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          child: Stack(
            children: [
              Container(
                height: 20,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              FractionallySizedBox(
                widthFactor: percentage / 100,
                child: Container(
                  height: 20,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        SizedBox(
          width: 50,
          child: Text(
            '${percentage.toStringAsFixed(0)}%',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: color,
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  void _showEditDialog(BuildContext context, WidgetRef ref, SubjectWeight weight) {
    final assignmentController = TextEditingController(
      text: weight.assignmentWeight.toStringAsFixed(0),
    );
    final midtermController = TextEditingController(
      text: weight.midtermWeight.toStringAsFixed(0),
    );
    final finalController = TextEditingController(
      text: weight.finalWeight.toStringAsFixed(0),
    );

    showDialog(
      context: context,
      builder: (context) => _EditWeightDialog(
        weight: weight,
        assignmentController: assignmentController,
        midtermController: midtermController,
        finalController: finalController,
      ),
    );
  }
}

class _EditWeightDialog extends ConsumerStatefulWidget {
  final SubjectWeight weight;
  final TextEditingController assignmentController;
  final TextEditingController midtermController;
  final TextEditingController finalController;

  const _EditWeightDialog({
    required this.weight,
    required this.assignmentController,
    required this.midtermController,
    required this.finalController,
  });

  @override
  ConsumerState<_EditWeightDialog> createState() => _EditWeightDialogState();
}

class _EditWeightDialogState extends ConsumerState<_EditWeightDialog> {
  double _currentSum = 100.0;

  @override
  void initState() {
    super.initState();
    _updateSum();
    
    widget.assignmentController.addListener(_updateSum);
    widget.midtermController.addListener(_updateSum);
    widget.finalController.addListener(_updateSum);
  }

  void _updateSum() {
    setState(() {
      final assignment = double.tryParse(widget.assignmentController.text) ?? 0;
      final midterm = double.tryParse(widget.midtermController.text) ?? 0;
      final finalWeight = double.tryParse(widget.finalController.text) ?? 0;
      _currentSum = assignment + midterm + finalWeight;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isValid = _currentSum == 100.0;

    return AlertDialog(
      title: Row(
        children: [
          Icon(Icons.calculate, color: AppTheme.primaryBlue),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Edit Weight: ${widget.weight.subjectName}',
              style: const TextStyle(fontSize: 18),
            ),
          ),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Configure grade calculation weights (must sum to 100%)',
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 20),
            
            // Assignment Weight
            _buildWeightInput(
              label: 'Assignment Weight',
              controller: widget.assignmentController,
              icon: Icons.assignment,
              color: Colors.blue,
            ),
            const SizedBox(height: 16),
            
            // Mid Term Weight
            _buildWeightInput(
              label: 'Mid Term Weight',
              controller: widget.midtermController,
              icon: Icons.quiz,
              color: Colors.green,
            ),
            const SizedBox(height: 16),
            
            // Final Exam Weight
            _buildWeightInput(
              label: 'Final Exam Weight',
              controller: widget.finalController,
              icon: Icons.school,
              color: Colors.orange,
            ),
            const SizedBox(height: 20),
            
            // Sum Indicator
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isValid ? Colors.green.shade50 : Colors.red.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isValid ? Colors.green : Colors.red,
                  width: 2,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        isValid ? Icons.check_circle : Icons.error,
                        color: isValid ? Colors.green : Colors.red,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Total:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Text(
                    '${_currentSum.toStringAsFixed(0)}%',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: isValid ? Colors.green : Colors.red,
                    ),
                  ),
                ],
              ),
            ),
            if (!isValid) ...[
              const SizedBox(height: 8),
              Text(
                'Error: Total must equal 100%',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.red.shade700,
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        if (widget.weight.id != null)
          TextButton(
            onPressed: () {
              ref.read(subjectWeightsControllerProvider.notifier)
                 .resetToDefaults(widget.weight.subjectId);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Reset to default weights (30/30/40)'),
                  backgroundColor: Colors.orange,
                ),
              );
            },
            child: const Text('Reset to Default'),
          ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: isValid
              ? () async {
                  final updatedWeight = widget.weight.copyWith(
                    assignmentWeight: double.parse(widget.assignmentController.text),
                    midtermWeight: double.parse(widget.midtermController.text),
                    finalWeight: double.parse(widget.finalController.text),
                  );

                  try {
                    await ref
                        .read(subjectWeightsControllerProvider.notifier)
                        .updateWeight(updatedWeight);
                    
                    if (context.mounted) {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Weight updated successfully!'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    }
                  } catch (e) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Error: $e'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  }
                }
              : null,
          child: const Text('Save'),
        ),
      ],
    );
  }

  Widget _buildWeightInput({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    required Color color,
  }) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(3),
      ],
      decoration: InputDecoration(
        labelText: label,
        suffixText: '%',
        prefixIcon: Icon(icon, color: color),
        border: const OutlineInputBorder(),
        filled: true,
        fillColor: color.withOpacity(0.05),
      ),
    );
  }

  @override
  void dispose() {
    widget.assignmentController.removeListener(_updateSum);
    widget.midtermController.removeListener(_updateSum);
    widget.finalController.removeListener(_updateSum);
    super.dispose();
  }
}
