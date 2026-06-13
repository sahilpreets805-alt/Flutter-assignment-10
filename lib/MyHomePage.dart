import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  MyHomePage({super.key});

  final List<String> items = [
    "Apple",
    "Banana",
    "Mango",
    "Orange",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.pinkAccent[100],
        title: const Text("Basic Flutter UI",style: TextStyle(color: Colors.white,),),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () { ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Button Clicked"),
                    ),
                  );
                },
                child: const Text("Click Me"),
              ),

              const SizedBox(height: 20),
              const Text("ListView", style: TextStyle(fontSize: 18),
              ),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: items.length,
                itemBuilder: (context, index)
                {
                  return Card(
                    child: ListTile(
                      title: Text(items[index]),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("${items[index]} Selected"),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),
              const Text("GridView", style: TextStyle(fontSize: 18),),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                childAspectRatio: 2,
                children: [
                  Card( child: InkWell(
                      onTap: () { ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Item 1 Tapped"),
                          ),
                        );
                      },
                      child: const Center( child: Text("Item 1"),
                      ),
                    ),
                  ),
                  Card(
                    child: InkWell(
                      onTap: () { ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Item 2 Tapped"),
                          ),
                        );
                      },
                      child: const Center( child: Text("Item 2"),
                      ),
                    ),
                  ),
                  Card(
                    child: InkWell(
                      onTap: () { ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar( content: Text("Item 3 Tapped"),
                          ),
                        );
                      },
                      child: const Center( child: Text("Item 3"),
                      ),
                    ),
                  ),
                  Card(
                    child: InkWell(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Item 4 Tapped"),
                          ),
                        );
                      },
                      child: const Center( child: Text("Item 4"),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}