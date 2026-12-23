import 'package:flutter/material.dart';
void main()=>runApp(const InventoryApp());
class Product{
  Product(this.name,this.sku,this.stock,this.min);
  String name,sku;
  int stock,min;
}
class InventoryApp extends StatelessWidget{
  const InventoryApp({super.key});
  @override Widget build(BuildContext context)=>MaterialApp(debugShowCheckedModeBanner:false,title:'Smart Inventory',theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:const Color(0xff3157d5)),useMaterial3:true),home:const InventoryHome());
}
class InventoryHome extends StatefulWidget{
  const InventoryHome({super.key});
  @override State<InventoryHome> createState()=>_InventoryHomeState();
}
class _InventoryHomeState extends State<InventoryHome>{
  final List<Product> products=[Product('Wireless Mouse','IT-001',24,5),Product('USB-C Hub','IT-002',4,6),Product('Laptop Stand','IT-003',12,3)];
  final name=TextEditingController(),sku=TextEditingController(),qty=TextEditingController(text:'1');int get total=>products.fold(0,(a,b)=>a+b.stock);
  void add(){
    if(name.text.trim().isEmpty||sku.text.trim().isEmpty)return;setState(()=>products.add(Product(name.text.trim(),sku.text.trim(),int.tryParse(qty.text)??0,3)));name.clear();
    sku.clear();
    qty.text='1';
    Navigator.pop(context);
    }
    void form(){
      showModalBottomSheet(context:context,isScrollControlled:true,builder:(c)=>Padding(padding:EdgeInsets.fromLTRB(20,20,20,MediaQuery.of(c).viewInsets.bottom+20),child:Column(mainAxisSize:MainAxisSize.min,children:[
        const Text('Add product',style:TextStyle(fontSize:20,fontWeight:FontWeight.bold)),
          TextField(controller:name,decoration:const InputDecoration(labelText:'Product name')),
          TextField(controller:sku,decoration:const InputDecoration(labelText:'SKU')),
          TextField(controller:qty,keyboardType:TextInputType.number,decoration:const InputDecoration(labelText:'Initial stock')),
          const SizedBox(height:15),
          FilledButton(onPressed:add,child:const Text('Save product'))
      ]
      )));
    }
    void adjust(Product p,int delta){setState(()=>p.stock=(p.stock+delta).clamp(0,999999));
  }
@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Smart Inventory'),actions:[IconButton(onPressed:form,icon:const Icon(Icons.add))]),floatingActionButton:FloatingActionButton.extended(onPressed:form,icon:const Icon(Icons.add),label:const Text('Add item')),body:ListView(padding:const EdgeInsets.all(16),children:[Container(padding:const EdgeInsets.all(20),decoration:BoxDecoration(color:Theme.of(context).colorScheme.primaryContainer,borderRadius:BorderRadius.circular(18)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('TOTAL UNITS'),Text('$total',style:const TextStyle(fontSize:34,fontWeight:FontWeight.bold)),Text('${products.length} products · ${products.where((p)=>p.stock<=p.min).length} low-stock alerts')]),),const SizedBox(height:20),const Text('Product inventory',style:TextStyle(fontSize:20,fontWeight:FontWeight.bold)),...products.map((p)=>Card(child:ListTile(leading:CircleAvatar(child:Text(p.name.substring(0,1).toUpperCase())),title:Text(p.name),subtitle:Text('${p.sku} · ${p.stock<=p.min?'Low stock':'Stock healthy'}',style:TextStyle(color:p.stock<=p.min?Colors.red:Colors.green)),trailing:Row(mainAxisSize:MainAxisSize.min,children:[IconButton(onPressed:()=>adjust(p,-1),icon:const Icon(Icons.remove_circle_outline)),Text('${p.stock}',style:const TextStyle(fontWeight:FontWeight.bold)),IconButton(onPressed:()=>adjust(p,1),icon:const Icon(Icons.add_circle_outline))]))))]));}
