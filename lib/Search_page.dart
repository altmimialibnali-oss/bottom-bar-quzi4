import 'package:flutter/material.dart';

class Searchpage extends StatelessWidget {
  const Searchpage({super.key});
  final List<Modle>list_name=const[
    Modle(name: 'marwan',job: 'web dev'),
    Modle(name: 'ahmed',job: 'front dev'),
    Modle(name: 'sltan',job: 'full stack dev'),
    Modle(name: 'hadi',job: 'web dev'),
    Modle(name: 'mohmed',job: 'Ai dev'),
    Modle(name: 'salem',job: 'flutter div'),
    Modle(name: 'adel',job: 'web dev'),
    Modle(name: 'adnan',job: 'flutter div'),
  ];
  @override
  Widget build(BuildContext context) {
    return  Center(
      child: Expanded(
          child: ListView.builder(
              itemCount: list_name.length,
              itemBuilder: (context,num){
                return ListTile(
                  title: Text(list_name[num].name, style: TextStyle(fontSize: 22),),
                  leading: Icon(Icons.person,color: Colors.black,size: 33,),
                  subtitle: Text(list_name[num].job,style: TextStyle(fontSize: 17),),);
              }
              )
      )
    );
  }
}

class Modle{
   final String name ;
   final String job;
  const Modle({required this.name,required this.job});
}
