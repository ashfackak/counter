import 'package:flutter/widgets.dart';

class CounterProvider extends ChangeNotifier{
  int _count=0;
  bool _isyellow=true;
  int get count=>_count;
  bool get isyellow=>_isyellow;


  void increment(){
    _count++;
    _toggleColor();
    notifyListeners();

  }
  void decrement(){
    _count--;
    _toggleColor();
    notifyListeners();

  }
  void reset(){
    _count=0;
    _isyellow=true;
    notifyListeners();
  }
  void _toggleColor(){
    _isyellow= !_isyellow;
  }
}