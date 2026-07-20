
class CalculatorEngine {
  double? total; 
  String? pendingOperator; // the operator waiting to be applied

  void clear() {
    total = null;
    pendingOperator = null;
  }
  String? applyPendingOperation(double nextNumber) {
    if (total == null) {
      total = nextNumber;
      return null; // no error
    }

    switch (pendingOperator) {
      case '+':
        total = total! + nextNumber;
        break;
      case '-':
        total = total! - nextNumber;
        break;
      case '*':
        total = total! * nextNumber;
        break;
      case '/':
        if (nextNumber == 0) {
          return 'Cannot divide by zero'; // same guard as your console code
        }
        total = total! / nextNumber;
        break;
      default:
        
        total = nextNumber;
    }
    return null; // success, no error
  }


  double? previewResult(double nextNumber) {
    if (total == null) return nextNumber;

    switch (pendingOperator) {
      case '+':
        return total! + nextNumber;
      case '-':
        return total! - nextNumber;
      case '*':
        return total! * nextNumber;
      case '/':
        if (nextNumber == 0) return null; // can't preview divide-by-zero
        return total! / nextNumber;
      default:
        return nextNumber;
    }
  }

  String formatResult(double value) {
    
    bool isWhole = (value == value.roundToDouble());

    String numberStr;

    if (isWhole) {
   
      numberStr = value.toStringAsFixed(0);
    } else {

      numberStr = value.toStringAsFixed(4);

   
      while (numberStr.endsWith('0')) {
        numberStr = numberStr.substring(0, numberStr.length - 1);
      }

      
      if (numberStr.endsWith('.')) {
        numberStr = numberStr.substring(0, numberStr.length - 1);
      }
    }

    return _addThousandsSeparator(numberStr);
  }

  String _addThousandsSeparator(String numberStr) {

    bool isNegative = false;
    if (numberStr.startsWith('-')) {
      isNegative = true;
      numberStr = numberStr.substring(1); 
    }

    String intPart;
    String decimalPart;

    if (numberStr.contains('.')) {
      List<String> parts = numberStr.split('.');
      intPart = parts[0];
      decimalPart = '.' + parts[1];
    } else {
      intPart = numberStr;
      decimalPart = '';
    }


    String result = '';
    int digitsSoFar = 0;

    for (int i = intPart.length - 1; i >= 0; i--) {
      result = intPart[i] + result; 
      digitsSoFar = digitsSoFar + 1;

  
      if (digitsSoFar % 3 == 0 && i != 0) {
        result = ',' + result;
      }
    }

    if (isNegative) {
      result = '-' + result;
    }

    return result + decimalPart;
  }
}