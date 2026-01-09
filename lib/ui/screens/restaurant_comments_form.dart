// YOUR CODE

import 'package:flutter/material.dart';
import '../../models/restaurant.dart';



class CommentForm extends StatefulWidget {
  final Restaurant restaurant;
  

  const CommentForm({
    super.key,
    required this.restaurant,
   
  });

  @override
  State<CommentForm> createState() => _CommentFormState();
}

class _CommentFormState extends State<CommentForm> {

  void onPop(){
    Navigator.pop(context);
  }

    String? _commentError;
  

  final _commentController = TextEditingController();
  final _rateController = TextEditingController();




  

  @override
  void dispose() {
    _commentController.dispose();
    _rateController.dispose();
   
    super.dispose();
  }
  


  void _validateInputs() {
    setState(() {
      _commentError = null;

  
     
    });
    final name = _commentController.text;
    if (name.isEmpty || name.length > 50) {
      setState(() {
        _commentError = 'Enter your feedback';
      });
      return;
    }
    widget.restaurant.comments.add(Comment(
      feedback: _commentController.text,
      rate: double.tryParse(_rateController.text) ?? 0,
    ));
    Navigator.pop(context);
  }

  


  void _submitForm() {
    _validateInputs();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('How was your dinner?'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Name',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            TextField(
              controller: _rateController,
              decoration: InputDecoration(
                hintText: '0',
                hintStyle: TextStyle(color: Colors.grey[400]),
                border: const UnderlineInputBorder(),
               
              
              ),
              maxLength: 3,
              
             
            ),
            const SizedBox(height: 24),
           
            TextField(
              controller: _commentController,
              decoration: InputDecoration(
                hintStyle: TextStyle(color: Colors.grey[400]),
                hintText: 'Any feedback',
                border: const UnderlineInputBorder(),
                errorText: _commentError,
                 counterText: '${_commentController.text.length}/50',
              ),
              
              onChanged: (value) {
                setState(() {
                  _commentError = null;
                });
              },
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[300],
                  foregroundColor: Colors.deepPurple[200],
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Comment',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}