import 'package:flutter/material.dart';

class Layout extends StatelessWidget {
  const Layout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,

      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Container(
          height: 500,width: 500,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: CircleAvatar(
                  backgroundImage: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcShB3buhGIaJ_Sok3TEZRwxaS8fzIp-K0n-XA&s'),
                  radius: 100,
                ),
              ),
              SizedBox(height: 10),
              Text('Alex Kumar',style: TextStyle(fontSize: 40)),
              SizedBox(height: 5),
              Text('Flutter Developer Intern',style: TextStyle(fontSize: 20,color: Colors.grey)),
              SizedBox(height: 60),

              Padding(
                padding: const EdgeInsets.only(left: 80),
                child: Row(
                  children: [
                    Container(
                      height: 40,width: 100,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                          borderRadius: BorderRadius.circular(5)
                      ),
                      child: Center(child: Text('Follow',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),),
                    ),
                    SizedBox(width: 10),
                    Container(
                      height: 40,width: 100,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(5)
                      ),
                      child: Center(child: Text('Message',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.grey),)),
                    )
                  ],
                ),
              ),
              SizedBox(width: 20),

            ],
          ),
        ),
      ),



    );
  }
}
