import 'package:flutter/material.dart';

class screen extends StatelessWidget {
  const screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF181818),
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Color(0xFF168C4B),
        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(15)),
        title:Row(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage("assets/images/prof.jpeg") ,
              radius: 25,
            ),
            SizedBox(width: 13,) ,
            Text("jumna" ,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 22
            ) ,),
          ],
        ) ,

        actions: [
          Row(
            children: [
              Icon(
                Icons.call ,
              ) ,
              SizedBox(width: 20,),
              Icon(
                Icons.video_call,
              ),
              SizedBox(width:20 ,),
              Icon(
                Icons.menu,
              ),
            ],
          )
        ],

        leading: Icon(
          Icons.arrow_back ,
          color: Colors.white,
        ),
      ),

      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage("assets/images/background.png" , ) , fit: BoxFit.cover)
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  sender("Hello !"),
                  reciever("Hello !"),
                  sender("Hey! Have you ever thought about how random moments can sometimes turn into the best memories? It’s like the universe loves to surprise us when we least expect it!"),
                  messageAndPhoto("what a Great Content Tp learn Flutter",
                      "assets/images/route.png"),
                  reciever("what a Great Content Tp learn Flutter"),
                ],
              ),
            ),
            SizedBox(height: 20,),
            Container(
              margin: EdgeInsets.only(left: 10 , right: 10, bottom: 40),
              child: Row(
                spacing: 10,
                children: [
                  Expanded(
                    child: TextFormField(
                      decoration: InputDecoration(
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                          contentPadding: EdgeInsetsGeometry.all(15),
                          fillColor: Colors.black45,
                          filled: true,
                          prefixIcon: Icon(Icons.camera_alt_outlined ,
                            color: Colors.white,) ,
                           enabledBorder: OutlineInputBorder(borderSide:BorderSide(color: Colors.white ) ,borderRadius: BorderRadius.circular(40)),
                          hintText: "Type a Message ..."  ,
                          hintStyle: TextStyle(
                            color: Colors.white60,
                            fontSize: 16
                          ),
                          suffix: Icon(Icons.send_sharp,
                            color: Colors.white,)
                      ),
                      style: TextStyle(color: Colors.white ,
                      fontSize: 25),
                    ),
                  ),
                  CircleAvatar(
                    foregroundColor: Colors.white ,
                    backgroundColor: Color(0xFF168C4B),
                    child: Icon(Icons.mic),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
      );
  }
}

 Widget sender(String sms ){
  return Align(
    alignment: AlignmentGeometry.centerLeft,
    child: Container(
        constraints: BoxConstraints(
          maxWidth: 300,
        ),
        margin: EdgeInsetsGeometry.only(left:10 ,  top: 30),
        padding: EdgeInsetsGeometry.only(left: 15 , right: 15 , top: 10 , bottom: 20),
        decoration: BoxDecoration(
            color: Color(0xFF168C4B),
            borderRadius: BorderRadiusGeometry.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
                topRight: Radius.circular(20)
            )
        ),
        child: Text( sms ,style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight(500),
          fontSize: 16,
        ),)
    ),
  );
 }

 Widget reciever (String message){
   return Align(
     alignment: AlignmentGeometry.centerRight,
     child: Container(
         constraints: BoxConstraints(
           maxWidth: 280,
         ),
         margin: EdgeInsetsGeometry.only(right:10 ,  top: 20),
         padding: EdgeInsetsGeometry.all(30),
         decoration: BoxDecoration(
             color: Color(0xFF232D36),
             borderRadius: BorderRadiusGeometry.only(
                 bottomLeft: Radius.circular(20),
                 bottomRight: Radius.circular(20),
                 topRight: Radius.circular(20)
             )
         ),
         child: Text( message ,style: TextStyle(
           color: Colors.white,
           fontWeight: FontWeight(500),
           fontSize: 16,
         ),)
     ),
   );
 }

Widget messageAndPhoto(String sms , String imagePath ){
  return Align(
    alignment: AlignmentGeometry.centerLeft,
    child: Container(
        constraints: BoxConstraints(
          maxWidth: 300,
        ),
        margin: EdgeInsetsGeometry.only(left:10 ,  top: 20),
        padding: EdgeInsetsGeometry.all(30),
        decoration: BoxDecoration(
            color: Color(0xFF168C4B),
            borderRadius: BorderRadiusGeometry.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
                topRight: Radius.circular(20)
            )
        ),
        child: Column(
          spacing: 20,
          children: [
            Text( sms ,style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight(500),
              fontSize: 16,
            ),) ,
            Image.asset(imagePath , fit: BoxFit.cover,)
          ],
        )
    ),
  );
}