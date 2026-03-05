import 'package:flutter/material.dart';

class PostItemDialog extends StatefulWidget {
  final String type; // 'Lost' or 'Found'
  const PostItemDialog({Key? key, required this.type}) : super(key: key);

  @override
  State<PostItemDialog> createState() => _PostItemDialogState();
}

class _PostItemDialogState extends State<PostItemDialog> {
  final List<Map<String, TextEditingController>> _proofQuestions = [
    {'q': TextEditingController(), 'a': TextEditingController()}
  ];

  final TextEditingController _submittedLocationController = TextEditingController();

  @override
  void dispose() {
    for (var pair in _proofQuestions) {
      pair['q']!.dispose();
      pair['a']!.dispose();
    }
    _submittedLocationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        width: 500, // Adjusted for side-by-side question layout
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // --- Header ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 24),
                  Expanded(
                    child: Column(
                      children: [
                        Text('Post ${widget.type} Item',
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                            textAlign: TextAlign.center),
                        const SizedBox(height: 4),
                        Text('Add details about the item you ${widget.type.toLowerCase()}.',
                            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                            textAlign: TextAlign.center),
                      ],
                    ),
                  ),
                  IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
                ],
              ),
              const SizedBox(height: 24),

              // --- Basic Details ---
              _buildLabel('Category *'),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(hintText: 'Select a category'),
                items: ['Electronics', 'Books', 'Wallets', 'Keys']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                onChanged: (val) {},
              ),
              const SizedBox(height: 16),

              _buildLabel('Description *'),
              TextFormField(
                maxLines: 2,
                decoration: const InputDecoration(hintText: 'Basic details (e.g. Blue iPhone, Black Wallet)'),
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel(widget.type == 'Lost' ? 'Last Seen *' : 'Found Location *'),
                        TextFormField(decoration: const InputDecoration(hintText: 'e.g. Library')),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel('${widget.type} Date *'),
                        TextFormField(decoration: const InputDecoration(
                            hintText: 'DD-MM-YYYY',
                            suffixIcon: Icon(Icons.calendar_today, size: 16))),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 16),

              // --- Proof-Based Verification Section ---
              _buildLabel('Verification Questions (Proof-Based)'),
              const Text(
                'Create questions that ONLY the real owner can answer correctly.',
                style: TextStyle(fontSize: 11, color: Colors.grey, fontStyle: FontStyle.italic),
              ),
              const SizedBox(height: 12),

              ..._proofQuestions.asMap().entries.map((entry) {
                int idx = entry.key;
                var controllers = entry.value;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: TextFormField(
                          controller: controllers['q'],
                          decoration: InputDecoration(
                              hintText: 'Question ${idx + 1}',
                              hintStyle: const TextStyle(fontSize: 12)),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        flex: 1,
                        child: TextFormField(
                          controller: controllers['a'],
                          decoration: const InputDecoration(
                              hintText: 'Answer',
                              hintStyle: TextStyle(fontSize: 12)),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),

              TextButton.icon(
                onPressed: () => setState(() => _proofQuestions.add({
                  'q': TextEditingController(),
                  'a': TextEditingController()
                })),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Add Another Question', style: TextStyle(fontSize: 13)),
              ),

              // --- Submitted Location (Found Items Only) ---
              if (widget.type == 'Found') ...[
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 16),
                _buildLabel('Submitted Location *'),
                const Text(
                  'Where did you submit this item? (e.g., Block A Security Desk)',
                  style: TextStyle(fontSize: 11, color: Colors.grey),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _submittedLocationController,
                  decoration: const InputDecoration(
                    hintText: 'Enter specific submission point...',
                    prefixIcon: Icon(Icons.meeting_room_outlined, size: 20),
                  ),
                ),
              ],

              const SizedBox(height: 32),

              // --- Action Buttons ---
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                      child: const Text('Cancel', style: TextStyle(color: Colors.black87)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        // Logic: Collect all data for the backend
                        print("Storage Point: ${_submittedLocationController.text}");
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0F172A),
                          padding: const EdgeInsets.symmetric(vertical: 16)),
                      child: const Text('Post Item', style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
    );
  }
}