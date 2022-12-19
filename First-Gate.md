```
import 'package:rohd/rohd.dart';

void main() {
  // Create input and output signals
  final a = Logic();
  final b = Logic();
  final c = Logic();

  // Create a logic gate
  // This assign c to the result of a AND b
  c <= a & b;

  // Set signals to gate
  a.put(0);
  b.put(1);

  // print output results
  print(c.value.toInt());
}
```