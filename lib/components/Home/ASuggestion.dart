import 'package:a_shop/viewmodels/home.dart';
import 'package:flutter/material.dart';

class Asuggestion extends StatefulWidget {
  final SpecialRecommendResult specialRecommendResult;
  const Asuggestion({super.key, required this.specialRecommendResult});

  @override
  State<Asuggestion> createState() => _AsuggestionState();
}

class _AsuggestionState extends State<Asuggestion> {
  List<GoodsItem> _getDisplayItems(){
    if(widget.specialRecommendResult.subTypes.isEmpty) return [];
    return widget.specialRecommendResult.subTypes.first.goodsItems!.items
    .take(3).toList();
  }
  Widget  _buildHeader(){
    return Row(
      children: [
        Text("特惠推荐",
        style: TextStyle(color: Color.fromARGB(255, 86, 24, 20),
        fontSize: 18,
        fontWeight: FontWeight.w700)),
        SizedBox(width: 10,),
        Text("精选省攻略",style: TextStyle(color: Color.fromARGB(255, 124, 63, 58),
        fontSize: 12,))
      ],
    );
  }
  Widget _buildLeft(){
    return Container(
      width: 85,
      height: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
       image: DecorationImage(image: AssetImage("lib/assets/home_cmd_inner.png"),
       fit: BoxFit.cover)
      ),
    );
  }
  List<Widget> _getChildrenList(){
    List<GoodsItem> list = _getDisplayItems();
    return List.generate(list.length, (int index){
      return Expanded(
        child:Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(8),
            child: Image.network(list[index].picture,
            
            height: 100,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Image.asset("lib/assets/home_cmd_inner.png",
              width: 100,
              height: 100,
              fit: BoxFit.cover
              );

            },),
          ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Color.fromARGB(255, 240, 96, 12)
            ),
            child: Text("￥${list[index].price}",style: TextStyle(
            color: Colors.white,fontSize: 11
          ),maxLines: 1,),)
          
        ],
      ))
      ;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(image: AssetImage("lib/assets/home_cmd_sm.png"),
        fit: BoxFit.cover)
      ),
      alignment: Alignment.center,
      child: Column(
        children: [
           _buildHeader(),
           SizedBox(height: 10),
           Row(
            children: [
              _buildLeft(),
              SizedBox(width: 10,),
              Expanded(child: Row(
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: _getChildrenList()
              ))
            

            ],
           )

        ],
      )
    ));
  }
}