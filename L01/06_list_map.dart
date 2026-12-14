void main(){
  final itmes =[
    {'name' : 'mouse' , 'price' : 590},
    {'name' : 'keyboard', 'price' : 2490},
    {'name' : 'monitor', 'price' : 6900},
    ];

    print(itmes[1]['name']);

    final names = itmes
    .where((item) => (item['price'] as int) >= 1000)
    .map((item) => item['name'])
    .toList();
    print(names);
  }