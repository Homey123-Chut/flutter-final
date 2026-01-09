
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';

class RestaurantsView extends StatefulWidget {

  final List<Restaurant> restaurants;
 
  const RestaurantsView({super.key, required this.restaurants});


  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {

   bool click = false;
  
  void goToNext(Restaurant restaurant) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RestaurantsView(
          restaurants: [restaurant],
        ),
      ),
    );
    setState(() {
      click = !click;
    });
  }

  bool isChecked = false;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),

            // YOUR CODE
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            Checkbox
            (value: isChecked, 
            onChanged: (bool? newValue) {
              setState(() {
                isChecked = newValue!;
              });
            },
            ),
            Text('Show only Khmer restaurants'),
            Column(
              children: [
                Container(
                  color: const Color.fromARGB(255, 216, 212, 212),
                  child: ListView.builder(
                    padding: EdgeInsets.all(50),
                    itemCount: widget.restaurants.length,
                    itemBuilder: (context, index) {
                      final res = widget.restaurants[index];
                      return Card(
                        elevation: 20,
                        margin: EdgeInsets.all(10),
                        child: Container(
                          padding: EdgeInsets.all(20),
                          color: Colors.white,
                          child: ListTile(
                            contentPadding: EdgeInsets.all(15),
                            onTap: () => goToNext(res),
                            title: Text(
                            res.name,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                            
                          ),
                          subtitle: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                               Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                    child: ListTile(
                                      iconColor: Colors.blue,
                                      title: Icon(Icons.star),
                                      
                                    ),
                                    
                                  ),
                                  Container(
                                    
                                    child: ListTile(
                                      title: Text(
                                      res.type.toString(),
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.blue,

                                      )
                                    ),
                                  )
                                  ),
                                ],
                               )
                                                        
                              
                            ],
                          ),
                          
                          ),
                        ),
                      );
                    }
                    
                  ),
                )
              ],
            )
           
          ],
        ),
      
      ),
      
    );
  }
}
 