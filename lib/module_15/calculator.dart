import 'package:flutter/material.dart';
import 'package:location/module_15/widget/BuildButton.dart';

class CalculatorAap extends StatefulWidget {
  const CalculatorAap({super.key});

  @override
  State<CalculatorAap> createState() => _CalculatorAapState();
}

class _CalculatorAapState extends State<CalculatorAap> {
  String _output = '0';
  String _input = '';
  String _ope = '';
  String _expression = '';

  double num1 = 0;
  double num2 = 0;

  String formatResult(double value) {
    return value % 1 == 0
        ? value.toInt().toString()
        : value.toString();
  }


  void buttonPress(String value) {
    setState(() {

      if (value == 'C') {
        _output = '0';
        _input = '';
        _ope = '';
        _expression = '';
        num1 = 0;
        num2 = 0;
        return;
      }
      if (value == '⌫') {
        if (_input.isNotEmpty) {
          _input = _input.substring(0, _input.length - 1);


          _output = _input.isEmpty ? '0' : _input;


          if (_ope.isEmpty) {
            _expression = _input;
          } else {
            _expression = '$num1 $_ope $_input';
          }
        }
        return;
      }



      if (['+', '-', '×', '÷'].contains(value)) {
        if (_input.isEmpty) return;
        if (_ope.isNotEmpty ){
          num2 = double.tryParse(_input) ?? 0;
          switch (_ope){
            case '+':
            num1 = num1 + num2;
            break;

            case '-':
            num1 = num1 - num2;
            break;

            case '×':
              num1 = num1 * num2;
            break;

            case '÷':
            if(num2 == 0 ){
              _output = 'cannot divide by zero ';
              return;
            }
            num1 = num1 / num2;
            break;
          }
          _output = num1.toString();
        }else{
          num1 = double.tryParse(_input) ?? 0;

        }
        _ope = value;
        _expression = '$num1 $_ope';
        _input = '';
        return;


      }


      if (value == '=') {
        if (_input.isEmpty || _ope.isEmpty) return;

        num2 = double.tryParse(_input) ?? 0;

        switch (_ope) {
          case '+':
            num1 = num1 + num2;
            _output = formatResult(num1);
            break;

          case '-':
            num1 = num1 - num2;
            _output = formatResult(num1);
            break;

          case '×':
            num1 = num1 * num2;
            _output = formatResult(num1);
            break;

          case '÷':
            if(num2 == 0){
              _output = "Cannot divide by zero";
              return;
            }
            num1 = num1 / num2;
            break;
        }

        _input = _output;
        _expression = '';
        _ope = '';
        return;
      }


      _input += value;

      if (_ope.isNotEmpty) {
        _expression = '$num1 $_ope $_input';
      }

      _output = _input;



    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
       
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [

                  Text(
                    _expression,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 26,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    _output,

                    style: const TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Row(
            children: [
              BuildButton(onClick: ()=> buttonPress('7'), text:'7', ),
              BuildButton(onClick: ()=> buttonPress('8'), text:'8', ),
              BuildButton(onClick: ()=> buttonPress('9'), text:'9', ),
              BuildButton(onClick: ()=> buttonPress('÷'), text:'÷', color: Colors.orange,),



            ],
          ),
          Row(
            children: [
              BuildButton(onClick: ()=> buttonPress('4'), text:'4', ),
              BuildButton(onClick: ()=> buttonPress('5'), text:'5', ),
              BuildButton(onClick: ()=> buttonPress('6'), text:'6', ),
              BuildButton(onClick: ()=> buttonPress('*'), text:'×', color: Colors.orange,),



            ],
          ),
          Row(
            children: [
              BuildButton(onClick: ()=> buttonPress('1'), text:'1', ),
              BuildButton(onClick: ()=> buttonPress('2'), text:'2', ),
              BuildButton(onClick: ()=> buttonPress('3'), text:'3', ),
              BuildButton(onClick: ()=> buttonPress('-'), text:'-', color: Colors.orange,),



            ],
          ),
          Row(
            children: [
              BuildButton(onClick: ()=> buttonPress('C'), text:'C', ),
              BuildButton(onClick: ()=> buttonPress('0'), text:'0', ),
              BuildButton(onClick: ()=> buttonPress('='), text:'=', ),
              BuildButton(onClick: ()=> buttonPress('+'), text:'+', color: Colors.orange,),



            ],
          ),
          Row(
            children: [
              BuildButton(onClick: ()=> buttonPress('⌫'), text: '⌫',color: Colors.orange,)
            ],
          )

        ],
      ),
    );
  }
}



