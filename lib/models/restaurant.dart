import 'restaurant_type.dart';

class Comment {
  final String feedback;
  final double rate;
  
  Comment({
    required this.feedback, 
    required this.rate
    });
}

class Restaurant {
  final String name;
  final String address;
  final RestaurantType type;
  final List<Comment> comments;

  Restaurant({
    required this.name,
    required this.address,
    required this.type,
    List<Comment>? comments,
  }) : comments = comments ?? [];
}
