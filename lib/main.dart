import 'package:flutter/material.dart';
import 'package:project1/page2.dart';

void main() => runApp(MaterialApp(
  debugShowCheckedModeBanner: false,
  home: home(),
));

class home extends StatelessWidget {
  const home({ Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width, //lebar diatur sesuai lebar layar
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage("images/background.png"),
            fit: BoxFit.cover,
          )
        ),

            child: Stack(
              alignment: Alignment.center,
              children: <Widget>[
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.shortestSide,
                  padding: EdgeInsets.all(20.0),
                  alignment: Alignment.center,
                  child: Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0),),
                    color: Color.fromRGBO(252, 219, 138,1),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: <Widget>[
                          CircleAvatar(
                            radius: 100.0,
                            backgroundImage:
                            AssetImage("images/profil.jpg"),
                          ),
                          Text("Rafid Dwi Prakoso",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 18, color: Colors.black),
                          ),
                          Text("Student at SMK Wikrama Bogor",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16, color: Color(0xF9916B0D))
                          ),
                          
                          TextButton(onPressed: (){
                            Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => Page2()),
                            );
                          }, child: Text("See More"))
                        ],
                      ),
                    ),
                  ),
                )
              ],
            )
      ),
    );
  }
}