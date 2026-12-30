 Future<int> chargerTotal() async {
    print('B');
    await Future.delayed(Duration(seconds: 2));
      print('C');
      return 800;
}
void main() async{
    print('A');
    final t = await chargerTotal();
    print('Total : ${t}');
    print('D');
}
