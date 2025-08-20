import 'package:black_bird/Features/Seller%20Dashboard/View/Widget/Trendingitems.dart';
import 'package:black_bird/Features/Seller%20Dashboard/View/Widget/dashboardbutton.dart';
import 'package:black_bird/Features/Seller%20Dashboard/View/Widget/noofcolloctions.dart';
import 'package:black_bird/Features/Seller%20Dashboard/View/Widget/ourcollections_item.dart';
import 'package:black_bird/Features/Seller%20Dashboard/View/Widget/personaldata.dart';
import 'package:black_bird/Features/Seller%20Dashboard/ViewModel/Items_collactions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class SellerDashboard extends StatelessWidget {
  SellerDashboard({super.key});
  final item = Get.find<ItemsCollactions>();
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          "The Dashboard",
          style: TextStyle(
            fontFamily: 'Urbanist',
            fontSize: 23,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).primaryColor,
          ),
        ),
        actions: [
          ImageIcon(AssetImage("assets/icons/Notification.png")),
          SizedBox(width: 4),
          ImageIcon(AssetImage("assets/icons/Plus Key.png")),
          SizedBox(width: 4),
          ImageIcon(AssetImage("assets/icons/Menu.png")),
          SizedBox(width: 4),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.03),
              child: SizedBox(
                height: size.height * 0.22,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: size.height * 0.12,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: size.height * 0.1,
                            width: size.height * 0.1,
                            decoration: BoxDecoration(
                              image: DecorationImage(image: AssetImage("")),
                              borderRadius: BorderRadius.circular(100),
                              color: const Color.fromARGB(255, 1, 8, 3),
                            ),
                          ),
                          SizedBox(width: size.width * 0.05),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "The Stitching room",
                                style: TextStyle(
                                  fontFamily: 'Urbanist',
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                  color: Theme.of(
                                    context,
                                  ).dialogBackgroundColor,
                                ),
                              ),
                              SizedBox(height: size.width * 0.02),
                              Row(
                                children: [
                                  Noofcolloctions(
                                    num: 200,
                                    title: "total products",
                                  ),
                                  SizedBox(width: size.width * 0.06),
                                  Noofcolloctions(
                                    num: 200,
                                    title: "total orders",
                                  ),
                                  SizedBox(width: size.width * 0.06),
                                  Noofcolloctions(
                                    num: 200,
                                    title: "profile visitors",
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "Ramanadhapuram, Coimbatore - 638 112",
                      style: TextStyle(
                        fontFamily: 'Urbanist',
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).textTheme.bodyMedium?.color,
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Personaldata(name: '@ the_stitching_room'),
                        SizedBox(width: 10),
                        Personaldata(name: '33BW12XPU012AS'),
                        SizedBox(width: 10),
                        Personaldata(name: '+91 98765 43210'),
                      ],
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Fashion  |  Mens Wear  |  Hoodies  |  Baggiees ",
                      style: TextStyle(
                        fontFamily: 'Urbanist',
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).textTheme.bodyMedium?.color,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Dashboardbutton(name: 'Edit Profile'),
                Dashboardbutton(name: 'View Insight'),
                Dashboardbutton(name: 'Direct Messages'),
              ],
            ),
            SizedBox(height: 15),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.03),
              child: Text(
                "Trending Now",
                style: TextStyle(
                  fontFamily: 'Urbanist',
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).hoverColor,
                ),
              ),
            ),
            SizedBox(height: 15),
            Obx(
              () => SizedBox(
                height: size.height * 0.25,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    return Trendingitems(
                      amount: item.trendingitems[1]["amount"],
                      image: item.trendingitems[1]["image"],
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 15),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.03),
              child: Text(
                "Our Collections",
                style: TextStyle(
                  fontFamily: 'Urbanist',
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).hoverColor,
                ),
              ),
            ),
            SizedBox(height: 15),
            Obx(
              () => GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 4,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 25,
                  crossAxisSpacing: 2,
                  childAspectRatio: 0.92,
                ),
                itemBuilder: (context, index) {
                  return OurcollectionsItem(
                    amount: item.collections[1]["amount"],
                    image: item.collections[1]["image"],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
