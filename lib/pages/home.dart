import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
//consumer
// class Home extends StatelessWidget {
//   const Home({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (context) => Model(),
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text(
//             "Consumer",
//             style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
//           ),
//           backgroundColor: Colors.blue,
//           foregroundColor: Colors.white,
//           centerTitle: true,
//           elevation: 0.0,
//         ),
//         body: Consumer<Model>(
//           builder: (context, model, child) {
//            return Column(
//               children: [
//                 Text(model.data, style: TextStyle(fontSize: 40)),
//                 MaterialButton(
//                   color: Colors.red,
//                   textColor: Colors.white,
//                   child: Text("press me", style: TextStyle(fontSize: 40)),
//                   onPressed: () {
//                     model.changeData();
//                   },
//                 ),
//               ],
//             );
//           },
//         ),
//       ),
//     );
//   }
//}
// class Model extends ChangeNotifier {
//   String data = "Welcom";
//
//   changeData() {
//     data = "Gehad";
//     notifyListeners();
//   }
// }
//-----------------------------------------------------------------------------------------

//selector
// class Home extends StatelessWidget {
//   const Home({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(create: (context)=> Model(),
//       child:Scaffold(
//       appBar: AppBar(title: Text("Selector",style: TextStyle(fontSize: 40,fontWeight: FontWeight.bold),),),
//       body: Center(child: Column(
//         children: [
//           Selector<Model,int>(builder: (context,model,child){
//             return Text("count = ${model}",style: TextStyle(fontSize: 40),);
//
//
//           }, selector: (context,modelNum)=>modelNum.counter),
//
// Consumer<Model>(builder: (context,model,child){
//   return  MaterialButton(color: Colors.red,
//       textColor: Colors.white,
//       child: Text("to increase",style: TextStyle(fontSize: 40)),
//       onPressed: (){
//               model.increase();
//       });
// }),
// Selector<Model,String>(builder: (context,model,child){
//   return Text(model,style: TextStyle(fontSize: 40));
// }, selector: (context,modelStr)=>modelStr.text1)
//           ,
//           Consumer<Model>(builder: (context,model,child){
//             return  MaterialButton(color: Colors.red,
//                 textColor: Colors.white,
//                 child: Text("press me",style: TextStyle(fontSize: 40),),
//                 onPressed: (){
// model.changeText();
//                 });
//           })
//
//         ],
//       ),),
//     ) ,)
//       ;
//   }
// }
// class Model extends ChangeNotifier{
//   int count=0;
//   String text1="Wow!,That's amazing";
//
//   get  counter => count;
//   get txt=>text1;
//
//   increase(){
//     count++;
//     notifyListeners();
//   }
// changeText(){
//     text1="liked this";
//     notifyListeners();
// }
// }
//-----------------------------------------------------------------------------------------

//provider. of(context)
// class Home extends StatelessWidget {
//   const Home({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(create: (context)=>Model(),
//       child:
//       Scaffold(
//       appBar: AppBar(
//         title: Text("Provider.of",style: TextStyle(fontSize: 30),),
//         centerTitle: true,
//         backgroundColor: Colors.blue
//         ,),
//       body:
//       Center(child: customer()) ,
//     ) ,)
//       ;
//   }
// }
// class Model extends ChangeNotifier{
//   String data="hello world";
//   changeData(){
//     data="Flutter App";
//     notifyListeners();
//   }
// }
// class customer extends StatelessWidget {
//   const customer({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var model=Provider.of<Model>(context);
//     return Column(children: [
//       Text(model.data,style: TextStyle(fontSize: 40),),
//       MaterialButton(color: Colors.red,
//           textColor: Colors.white,
//           child: Text("press me",style: TextStyle(fontSize: 30),),
//           onPressed: (){
//         model.changeData();
//           })
//     ],);
//   }
// }
//-----------------------------------------------------------------------------------------
//context.watch(), context.read()
class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(create: (context)=>Model(),
      child:
      Scaffold(
        appBar: AppBar(
          title: Text("context.watch(),read()",style: TextStyle(fontSize: 30),),
          centerTitle: true,
          backgroundColor: Colors.blue
          ,),
        body:
        Center(child: customer()) ,
      ) ,)
    ;
  }
}
class Model extends ChangeNotifier{
  String data="hello world";
  changeData(){
    data="Flutter App";
    notifyListeners();
  }
}
class customer extends StatelessWidget {
  const customer({super.key});

  @override
  Widget build(BuildContext context) {
    // var model=Provider.of<Model>(context,listen: false);
    //read= listen:false
    //watch=listen:true
    return Column(children: [
      Text("${context.watch<Model>().data}",style: TextStyle(fontSize: 40),),
      MaterialButton(color: Colors.red,
          textColor: Colors.white,
          child: Text("press me",style: TextStyle(fontSize: 30),),
          onPressed: (){
            context.read<Model>().changeData();
          })
    ],);
  }
}