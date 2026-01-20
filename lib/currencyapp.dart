import 'package:flutter/material.dart';

void main(){
  runApp(CurencyConverterApp());
}
class CurencyConverterApp extends StatefulWidget{
  const CurencyConverterApp({super.key});

  @override
  State<CurencyConverterApp>createState()=>CurencyConverterappState();

}
class CurencyConverterappState extends State<CurencyConverterApp>{
  TextEditingController textt=TextEditingController();
  final border=OutlineInputBorder(
    borderSide: BorderSide(color:Colors.black,width: 2));
  double result=0;
  @override
  Widget build(BuildContext context){
    return
    Scaffold(
      appBar:AppBar(
        backgroundColor: Colors.grey,
        title:Text('Currency converter')
      ),
      backgroundColor: Colors.grey,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('INR ${result!=0?result.toStringAsFixed(2):'0'}',style:TextStyle(fontSize: 40,color:Colors.white),),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(

              controller: textt,
                decoration: InputDecoration(
                  filled:true,
                  hintText: 'Enter amount in USD',
                  hintStyle: TextStyle(color: Colors.black),
                  prefixIcon: Icon(Icons.monetization_on,color: Colors.black,),
                  focusedBorder: border,
                  enabledBorder:border

                ),
              ),
            ),
            ElevatedButton(onPressed: (){
              setState(() {
                if(textt.text.isEmpty) {
                  result = 0;
                }
                else {
                  result = double.parse(textt.text)*81;
                }
              });
            },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                shape:RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.horizontal()),
                minimumSize: Size(375, 50)
              ),
                child: Text('Convert',style: TextStyle(color:Colors.white),),
            )
          ],
        )
      ),
    );
  }
}