import 'package:flutter/material.dart';

class PostItemDialog extends StatefulWidget{
  final String type;
  const PostItemDialog({super.key,required this.type});

  @override
  State<PostItemDialog> createState() => _PostItemDialogState();
}

class _PostItemDialogState extends State<PostItemDialog> {

  final List<Map<String, TextEditingController>> questions = [
    {'q': TextEditingController(), 'a': TextEditingController()}
  ];

  final TextEditingController submittedLocation = TextEditingController();

  @override
  void dispose() {
    for (var q in questions) {
      q['q']!.dispose();
      q['a']!.dispose();
    }
    submittedLocation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Container(
          width: 500,
          color: Colors.white,
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [

                            Text(
                              'Post ${widget.type} Item',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold

                              ),
                              textAlign: TextAlign.center,
                            ),

                            const SizedBox(height: 4),

                            Text(
                              'Add details about the item you ${widget.type
                                  .toLowerCase()}',
                              style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12
                              ),
                            )
                          ],
                        ),
                      ),

                      IconButton(
                          icon: Icon(Icons.close),
                          onPressed: () => Navigator.pop(context)
                      )


                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  label('Category *'),
                  DropdownButtonFormField(
                      decoration: InputDecoration(hintText: 'Select a category'),
                      items: ['Electronics', 'Books', 'Wallets', 'Keys'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                      onChanged: (_){}
                  ),

                  const SizedBox(height: 16),

                  label('Description *'),
                  const TextField(
                    maxLines: 2,
                    decoration: InputDecoration(
                      hintText: 'Basic details (e.g. Blue iPhone, Black Wallet)'
                    ),
                  ),

                  const SizedBox(height: 16),
                  
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            label(widget.type=='Lost'
                                ? 'Last Seen *'
                                : 'Found Location *'),
                            const TextField(
                              decoration: InputDecoration(hintText: 'e.g. Library'),
                            )
                          ],
                        ),

                  ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            label('${widget.type} Date *'),
                            const TextField(
                              decoration: InputDecoration(
                                hintText: 'DD-MM-YYYY',
                                  suffixIcon: Icon(Icons.calendar_today,size: 16)
                              ),
                            )

                          ],
                        ),
                      )
                ],

                
              ),
                  const SizedBox(height: 24),
                  const Divider(),

                  if(widget.type=='Found')...[
                    const SizedBox(height: 16),
                    label('Submitted Location *'),
                    const TextField(
                      decoration: InputDecoration(
                        hintText: 'Enter specific submission point...',
                        prefixIcon: Icon(Icons.meeting_room_outlined, size: 20),
                      )
                    )
                  ]
            ]

          ),

        )
        )
    );
  }
}
Widget label(String text){
  return Padding(
    padding: const EdgeInsets.only(bottom: 8.0),
    child: Text(
      text,
      style: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 12,
      ),
    ),
  );
}
