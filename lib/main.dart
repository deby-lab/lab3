import 'package:flutter/material.dart';

void main() {  
runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  

@override  Widget build(BuildContext context) {    

  return MaterialApp(      

   title: 'Profile Card',      

   home: ProfileCard(),    

  );  

}}

class ProfileCard extends StatefulWidget {
  const ProfileCard({super.key});
  

  // ignore: library_private_types_in_public_api
  @override  _ProfileCardState createState() => _ProfileCardState();

}

class _ProfileCardState extends State<ProfileCard> {  

  int likeCount = 0;    

  void incrementLikes() {    

   setState(() {      

    likeCount++;    

   });  

  }    

  Color getCardColor() {    

   if (likeCount >= 15) {
     return Colors.pink[100]!;
   } else if (likeCount >= 8){

    return Colors.purple[100]!;    
   }
   // ignore: curly_braces_in_flow_control_structures
   else return Colors.blue[50]!;  

  }    

String getMessage() {    

  if (likeCount >= 15) {
    return 'Superstar!';
  } else if (likeCount >= 8)

    // ignore: curly_braces_in_flow_control_structures
    return 'You are popular!';    

  else if (likeCount >= 3)

    // ignore: curly_braces_in_flow_control_structures
    return 'Getting noticed!';  

  // ignore: curly_braces_in_flow_control_structures
  else return 'Hello there!';  

 }  
void decrementLikes() {
  setState(() {
    if (likeCount > 0) {
      likeCount--; // Only decrement if above 0
    }
  });
}
void resetLikes() {
  setState(() {
    likeCount = 0; // Resets count
  });
}

@override  

Widget build(BuildContext context) {    

  return Scaffold(      

   appBar: AppBar(        

   title: Text('My Profile'),        

  backgroundColor: const Color.fromARGB(255, 66, 10, 62),      

),      

body: Container(        

  color: getCardColor(),        

  child: Center(          

  child: Column(            

  mainAxisAlignment: MainAxisAlignment.start,            

  children: [              
  CircleAvatar(
    radius: 60,
  backgroundColor: likeCount >= 10 ? const Color.fromARGB(255, 243, 246, 249) : Colors.blue, // Dynamic icon
  backgroundImage: AssetImage('image1.jpg'),
 // Dynamic color
  child: likeCount >= 10 ? Icon(Icons.star) : null,
  ),
  SizedBox(height: 50),
  Text('Deby'),
  SizedBox(height: 30),
  Text('Software Engineer'),
  SizedBox(height: 20),
  Text(getMessage()),
  SizedBox(height: 30),
  Row( 
    mainAxisAlignment: MainAxisAlignment.center, 
    children: [
      SizedBox(height: 20),            

   ElevatedButton.icon(icon: Icon(Icons.thumb_up), label: Text('$likeCount'), onPressed: incrementLikes,),  // Like button
    ElevatedButton.icon(
  icon: Icon(Icons.thumb_down),
  label: Text('Dislike'),
  onPressed: decrementLikes,
),  // Dislike button
TextButton(
  onPressed: resetLikes,
  child: Text('Reset Counter'),
)

    ],  
            
  ),        
  ],          

  ),        

  ),

),        

  );  
}  
}
