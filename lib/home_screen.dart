
import 'package:coffee_app_ui/product_details_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  int _selectedNavIndex = 0;

  final List<String> _categories = [
    'All',
    'Americano',
    'Espresso',
    'Latte',
    'Cappuccino',
    'Cold Brew',
  ];

  final List<Map<String, dynamic>> coffeeItems = [
    {
      "name": "Iced Americano",
      "image": "assets/images/americano.jpeg",
      "price": 3.50,
      "rating": 4.5,
      "category": "Americano",
      "description": "A classic Americano coffee with a rich flavor.",
    },
    {
      "name": "Espresso shot",
      "image": "assets/images/espresso.jpeg",
      "price": 2.50,
      "rating": 4.8,
      "category": "Espresso",
      "description": "A strong and bold espresso shot.",
    },
    {
      "name": "Iced Vanilla Latte",
      "image": "assets/images/latte.jpeg",
      "price": 4.00,
      "rating": 4.2,
      "category": "Latte",
      "description": "A creamy latte with steamed milk.",
    },
    {
      "name": "Cappuccino Classic",
      "image": "assets/images/cappuccino.jpeg",
      "price": 4.50,
      "rating": 4.6,
      "category": "Cappuccino",
      "description": "A frothy cappuccino with a perfect balance.",
    },
    {
      "name": "Cold Brew Tonic",
      "image": "assets/images/cold_brew.jpeg",
      "price": 3.00,
      "rating": 4.3,
      "category": "Cold Brew",
      "description": "A refreshing cold brew coffee.",
    },
    {
      "name": " Caramel Macchiato",
      "image": "assets/images/latte.jpeh",
      "price": 4.20,
      "rating": 4.7,
      "category": "Latte",
      "description": "A sweet caramel macchiato with a rich flavor.",
    }
  ];
  @override
   Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(padding: EdgeInsets.only(top:20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Good Morning",
                    style: Theme.of(context).textTheme.bodyMedium),
                    
                    SizedBox(height: 4),
                    Text("Dear Alex",
                    style: Theme.of(context).textTheme.titleLarge),
                  ],
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.all(10),
                  child: Icon(Icons.notifications, 
                    color: Color(0xFFBB8760),
                    size: 28,
                  ),
                )
              ],
            ),
            ),

            Container(
              margin: EdgeInsets.symmetric(vertical: 24),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
              ),
                child: Row(
                  children: [
                    Icon(Icons.search, color: Color(0xFF9E9E9E),size: 24,),
                    SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Search for coffee",
                          hintStyle: Theme.of(context).textTheme.bodyMedium,
                          contentPadding: EdgeInsets.symmetric(vertical: 16),
                        ),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Color(0xFFBB8760),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.tune, color:Colors.white, size: 20,),
                    )
                  ],
                
              ),
            ),

            Container(
              height: 140,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors:[Color(0xFFBB8760), Color(0xFF7D5A44)],

                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children:[
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical:6,
                          horizontal: 12,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "PROMO",
                          style: TextStyle(
                            color:Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12, 
                          ),
                        ),
                      ),
                      SizedBox(height: 12,),
                      Text(
                        "Get 20% off on your first order",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    ],
                  )
                ),
                Image.asset("assets/images/coffee_cup.jpeg", 
                  height: 100,
                  width: 100,
                  fit:BoxFit.contain,
                )
              ],),
            ),
            Padding(padding: EdgeInsets.only(top:24, bottom: 16),
            child: SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                itemBuilder: (context, index){
                  return GestureDetector(
                    onTap: (){
                      setState(() {
                        _selectedIndex = index;
                      });
                    },
                    child: Container(
                      margin: EdgeInsets.only(right:12),
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        color:
                        _selectedIndex == index ? Theme.of(context).colorScheme.primary
                         : Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(12),
                      ),  
                      child: Center(
                        child: Text(
                          _categories[index],
                          style: TextStyle(
                            color:
                            _selectedIndex ==index ? Colors.white : Color(0xFFBB8760),
                            fontWeight: _selectedIndex == index ? FontWeight.bold : FontWeight.normal,
                          )
                        ),
                      )
                    ),
                  );
                }
              )
            )
            
            ),
            Expanded(
              child: ListView.builder(
                physics: BouncingScrollPhysics(),
                itemCount: coffeeItems.length,
                itemBuilder: (context, index) {
                  final coffee = coffeeItems[index];
                  if (_selectedIndex != 0 && coffee['category'] != _categories[_selectedIndex]) {
                    return SizedBox.shrink(); // Skip items that don't match the selected category
                  }
                  return GestureDetector(
                    onTap: () {
                       Navigator.push(context, 
                         MaterialPageRoute(
                           builder: (context)=> 
                           ProductDetailsScreen(coffee: coffee)));
                    },
                    child: Container(
                      margin: EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Container(
                            height: 100,
                            width: 100,
                            padding: EdgeInsets.all(8),
                            child: Image.asset(
                              coffee['image'],
                              fit: BoxFit.contain,
                            )
                          ),
                          Expanded(child: Padding(padding: EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  coffee['name'],
                                  style: Theme.of(context,
                                  ).textTheme.titleLarge
                                ),
                                SizedBox(height: 4),
                                Text(coffee['description'],
                                style: Theme.of(context).textTheme.bodyMedium,
                                maxLines: 2, 
                                overflow:TextOverflow.ellipsis,
                                ),
                                SizedBox(height: 8),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "\$${coffee['price'].toStringAsFixed(2)}",
                                      style: Theme.of(context).textTheme.headlineLarge,
                                    ),
                                    Row(
                                      children: [
                                        Icon(Icons.star, color: Color(0xFFBB8760), size: 16),
                                        SizedBox(width: 4),
                                        Text(
                                          coffee['rating'].toString(),
                                          style: Theme.of(context).textTheme.bodyMedium,
                                        ),
                                      ],
                                    ),
                                  ],
                                )
                              ],
                            )
                            )),

                          
                        ],
                      ),
                    ),
                    
                  );
                },
              ),
            ),
          ],
        ),
      ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          boxShadow:[ BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: Offset(0, -10),
          ),
          ],
        ),
        child: Padding(padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavigationItem(
              Icons.home,
              'home',
              0,
            ),
            _buildNavigationItem(
              Icons.favorite,
              'wishlist',
              1,
            ),
            _buildNavigationItem(
              Icons.shopping_cart,
              'cart',
              2,
            ),
            _buildNavigationItem(
              Icons.person,
              'profile',
              3,
            ),
          ],
        ),
        ),
      ),
    );
  }

  Widget _buildNavigationItem(IconData icon, String label, int index){
    final isSelected = _selectedNavIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedNavIndex = index;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon,
            color: isSelected ?  Color(0xFFBB8760) : Color(0xFF9E9E9E),
            size: isSelected ? 28: 24,
          ),
          SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? Color(0xFFBB8760) : Color(0xFF9E9E9E),
              fontSize: isSelected ? 14: 12,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
