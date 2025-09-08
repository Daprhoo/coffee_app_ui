import 'package:flutter/material.dart';

class ProductDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> coffee;

  const ProductDetailsScreen({super.key, required this.coffee});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Column(children: [
        Expanded(child: CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: Theme.of(context).colorScheme.surface,
              expandedHeight: 300,
              pinned: true,
              leading: GestureDetector(
                onTap: (){
                  Navigator.pop(context);
                },
                child: Container(
                  margin: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.onSurface,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
                ),
              ),
              actions: [
              Container(
                margin: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.onSurface,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.favorite_border, color: Colors.white,
                ),
              ),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      coffee['image'],
                      fit: BoxFit.cover,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.7),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    )
                  ],
                ),
            ),
            ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child:  Text(
                          coffee['name'],
                          style: Theme.of(context).textTheme.headlineLarge,
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal: 12,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surface,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.star,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            SizedBox(width: 5,),
                            Text(
                              coffee['rating'].toString(),
                              style: Theme.of(context).textTheme.bodyLarge,
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 8,),
                  Text(
                    coffee['category'],
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold,
                      ),
                  ),
                  SizedBox(height: 16,),
                  Text(
                    'Description',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  SizedBox(height: 8,),
                  Text(
                    '${coffee['description']}. Our ${coffee["name"]} is blend of the finest beans, roasted to perfection to bring out the the rich flavors.'
                  ),
                  SizedBox(height: 24,),
                  Text("Size",
                  style: Theme.of(context).textTheme.titleLarge,
                  ),
                  SizedBox(height: 12,),
                  Row(
                    children: [
                      _buildSizeOption(context,'S', true),
                      _buildSizeOption(context,'M', false),
                      _buildSizeOption(context,'L', false),
                    ],
                  ),
                  SizedBox(height: 24,),
                  Text("Customization",
                  style: Theme.of(context).textTheme.titleLarge,
                  ),
                  SizedBox(height: 12,),
                  _buildCustomizationOption(context, 'Extra Shot', '\$1.00', true),
                  SizedBox(height: 12,),
                  _buildCustomizationOption(context, 'Soy Milk', '\$0.50', false),
                  SizedBox(height: 12,),
                  _buildCustomizationOption(context, 'Vanilla Syrup', '\$0.75', false),
                  SizedBox(height: 24,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Text("Total Price",
                  style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text(
                    '\$${coffee['price']}',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                        ],
                      ),
                      SizedBox(width: 50,),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: (){},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Theme.of(context).colorScheme.primary,
                            padding:EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                          'Add to Cart',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        ),
                        
                        ),
                    ],
                  )
                ],
              ),
              

            ),
          ),
          ],
        
        ))
      ]),
    );
  }
  Widget _buildSizeOption(BuildContext context, String size, bool isSelected){
    return Container(
      margin: EdgeInsets.only(right: 12),
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        color: isSelected
        ? Theme.of(context).colorScheme.primary
        : Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(12),
      border: isSelected
          ? null
          :Border.all(
            color: Colors.grey.withOpacity(0.3),
            width: 1,
          ),
      ),
      child: Center(
        child: Text(
          size,
          style: TextStyle(
            color: isSelected 
              ? Colors.white
              : Theme.of(context).colorScheme.onSurface,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
  Widget _buildCustomizationOption(BuildContext context, String name, String price, bool isSelected){
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 12,
        horizontal: 16,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: isSelected
            ?Border.all(
              color: Theme.of(context).colorScheme.primary,
              width: 1,
            )
            :null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name, style: Theme.of(context).textTheme.bodyLarge,),
          Row(
            children: [
              Text(price,
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
              ),
              SizedBox(width: 8,),
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected
                      ? Theme.of(context).colorScheme.primary
                      : Colors.transparent,
                  border: isSelected
                      ? null
                      : Border.all(
                        color: Colors.grey,
                        width: 1,
                      ),
                ),
                child: isSelected
                    ? Icon(Icons.check, color: Colors.white, size: 16,)
                    : null,
              ),
            ],
          )
        ],
      ),
    );

  }
}