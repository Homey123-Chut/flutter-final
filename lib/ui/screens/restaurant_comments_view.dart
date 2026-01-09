import 'package:flutter/material.dart';
import '../../models/restaurant.dart';
import './restaurant_comments_form.dart';

  class RestaurantCommentsView extends StatefulWidget {
    final Restaurant restaurant;
    final String comment;
    

    const RestaurantCommentsView({
      super.key,
      required this.restaurant,
      required this.comment,
     
    });

    @override
    State<RestaurantCommentsView> createState() => _RestaurantCommentsViewState();
  }

  class _RestaurantCommentsViewState extends State<RestaurantCommentsView> {

     bool click = false;

      void onAdd() {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CommentForm(
              restaurant: widget.restaurant,
            ),
          ),
        );
        setState(() {
      click = !click;
    });
      }

    void onPop() {
      Navigator.pop(context);
    }

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: Text(widget.restaurant.name),
          backgroundColor: Colors.blue,
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: onPop,
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: onAdd,
            ),
          ],
        ),
        body: ListView.builder(
          padding: EdgeInsets.all(20),
          itemBuilder: (context, index) {
            return Padding(
              padding:  EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.restaurant.name,
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    widget.restaurant.address,
                    
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      );
    }
  }