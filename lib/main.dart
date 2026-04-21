import 'package:flutter/material.dart';

void main() {
  runApp(const CalcApp());
}

class CalcApp extends StatefulWidget {
  const CalcApp({super.key});

  @override
  State<CalcApp> createState() => CalcAppState();
}

class CalcAppState extends State<CalcApp>{

    TextEditingController num1=TextEditingController(); //for the input data
    TextEditingController num2=TextEditingController();

    Color theme1= Color.fromARGB(255, 214, 212, 212); // for color theme button
    Color theme2=Color.fromARGB(255, 0, 38, 75);
    

    double res=0; // mathematical result
 @override
  Widget build(BuildContext context) {  
    return MaterialApp(

      home:Scaffold(
          backgroundColor:  theme1,

         appBar:AppBar(
          backgroundColor:theme2,

          title:
            Text("Calculatrice",
              style:TextStyle(
                color:theme1
              )
            ),
            centerTitle: true,
         ),

          body:Column(
          children: [
             Container(
               height:150,
               child:
              Row(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [

                 Container(
                width: 100,
                height: 40,
                margin:EdgeInsets.all(14),

                child: TextField(

                  controller: num1,
                  keyboardType: TextInputType.number,
                  style:  TextStyle(
                    color: theme2,
                     fontSize: 14),
                  decoration: InputDecoration(
                    labelText: "1st Number",
                    labelStyle:  TextStyle(
                      color: theme2,
                     fontSize: 11,
                    fontWeight:FontWeight.bold),
                   
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8), 
                    ),
                    
                  ),
                ),
              ),

                Container(
                width: 100,
                height: 40,

                child: TextField(
                  controller: num2,
                  keyboardType: TextInputType.number,
                  style:  TextStyle(color:theme2, fontSize: 14),

                  decoration: InputDecoration(
                    labelText: "2nd Number",
                    labelStyle:  TextStyle(color:theme2, fontSize: 11,fontWeight: FontWeight.bold),
                    
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    
                  ),
                ),
                 ),
               ],
               ),
               
               
            ),
            Center(
                child:Container(
                  height:40,
                  width:150,
                 decoration: 
                 BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border:Border.all(color:theme2,width:0.7)
                 ),

                  child:Center(
                  child:Text(
                    "$res",
                    style: TextStyle(color:theme2,fontSize: 16,)
                  )
                  )
                )
               ),
            
              SizedBox(height:40),  //to create space between them
             
                Container(
                    padding:EdgeInsets.only(
                      left:36,
                      top:20
                    ),
                    
                    height:120,
                    decoration: BoxDecoration(
                        color: theme2,
                        borderRadius: BorderRadius.circular(30),
                          
                        
                    ),
                    child:Column(

                    children:[
                      Row(
                      
                      children:[
                        
                      ElevatedButton(
                        
                        style:
                        ElevatedButton.styleFrom(
                          backgroundColor: theme2,
                            side: BorderSide(
                              color: theme1,
                             ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                        ),

                        onPressed:(){
                          setState((){
                           double n1=double.parse(num1.text); //parsing the string
                           double n2=double.parse(num2.text);
                           res=n1+n2;
                          }
                         );
                        },

                      //   child:Icon(Icons.add,
                      //  color:theme1
                      //    )
                      child:Text("+",
                        style: TextStyle(color:theme1,
                         fontSize: 16,
                         )

                        )
                        ),
                        SizedBox(width:20),

                       ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme2,
                            side: BorderSide(
                              color: theme1 
                             ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                        ),

                        onPressed:(){
                          setState((){
                           double n1=double.parse(num1.text);
                           double n2=double.parse(num2.text);
                           res=n1-n2;
                          }
                         );
                        },

                        child:Text("-",
                        style: TextStyle(color:theme1,
                         fontSize: 16,
                         )

                        )
                        
                        ),
                        SizedBox(width:20),
                        ElevatedButton(
                        
                        style:
                        ElevatedButton.styleFrom(
                          backgroundColor: theme2,
                            side: BorderSide(
                              color: theme1
                              
                             ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                        ),

                        onPressed:(){
                          setState((){
                           double n1=double.parse(num1.text);
                           double n2=double.parse(num2.text);
                           res=n1*n2;
                          }
                         );
                        },

                        child:Text("X",
                        style: TextStyle(color:theme1,
                         fontSize: 16,
                         )

                        )
                        
                        ),
                      ]
                      ),
                      SizedBox(height:10),
                      Row(
                        children:[
                        ElevatedButton(
                        
                        style:
                        ElevatedButton.styleFrom(
                          backgroundColor: theme2,
                            side: BorderSide(
                              color: theme1
                              
                             ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                        ),
                      
                        onPressed:(){
                          setState((){
                            
                           double n1=double.parse(num1.text);
                           double n2=double.parse(num2.text); 
                            res=n1/n2;
                          }
                         );
                        },

                        child:Text("/",
                        style: TextStyle(color:theme1,
                         fontSize: 16,
                         )

                        )
                        
                        ),
                        SizedBox(width:20),
                        ElevatedButton(
                        
                        style:
                        ElevatedButton.styleFrom(
                          backgroundColor: theme2,
                            side: BorderSide(
                              color: theme1
                              
                             ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                        ),

                        onPressed:(){
                          setState((){
                           double n1=double.parse(num1.text);
                           double n2=double.parse(num2.text);
                           res=n1%n2;
                          }
                         );
                        },

                        child:Text("%",
                        style: TextStyle(color:theme1,
                         fontSize: 16,
                         )

                        )
                        
                        ),
                        SizedBox(width:20),
                        ElevatedButton(
                        
                        style:
                        ElevatedButton.styleFrom(
                          backgroundColor: theme2,
                            side: BorderSide(
                              color: theme1
                              
                             ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                        ),

                        onPressed:(){
                          setState((){
                           if(theme1==Color.fromARGB(255, 214, 212, 212)){
                            theme1=Color.fromARGB(255, 0, 38, 75);
                            theme2=Color.fromARGB(255, 214, 212, 212);
                           }
                          else{
                            theme1=Color.fromARGB(255, 214, 212, 212);
                            theme2=Color.fromARGB(255, 0, 38, 75);
                            }
                          }
                         );
                        },

                        child:Icon(Icons.wb_sunny,
                       color:theme1
                         )
                        )   
                    ]
                    )
                    ]
                    )
                      
                    )    
          ],)

      )
    );
  }
}