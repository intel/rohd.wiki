Define your Logic Gate.

```
import 'package:rohd/rohd.dart';

abstract class Gate<T> {
  final in0 = Logic(name: 'a');
  final in1 = Logic(name: 'b');

  T execute();
}

class And extends Gate {
  final int val0;
  final int val1;

  And(this.val0, this.val1);

  @override
  And2Gate execute() {
    final andOut = And2Gate(super.in0, super.in1);

    // Send a simple signals
    in0.put(val0);
    in1.put(val1);

    return andOut;
  }

  get outLogic => execute().out;

  get outVal => execute().out.value;
}

class Or extends Gate {
  final int val0;
  final int val1;

  Or(this.val0, this.val1);

  @override
  Or2Gate execute() {
    final andOut = Or2Gate(super.in0, super.in1);

    // Send a simple signals
    in0.put(val0);
    in1.put(val1);

    return andOut;
  }

  get outLogic => execute().out;

  get outVal => execute().out.value;
}

class Not extends Gate {
  final int val0;

  Not(this.val0);

  @override
  NotGate execute() {
    final notOut = NotGate(super.in0);

    // Send a simple signals
    in0.put(val0);

    return notOut;
  }

  get outLogic => execute().out;

  get outVal => execute().out.value;
}

class Nand extends Gate {
  final int val0;
  final int val1;

  Nand(this.val0, this.val1);

  @override
  NotGate execute() {
    final andOut = And(val0, val1);

    // Use the gate provided in ROHD
    final notOut = NotGate(andOut.outLogic);

    // Send a simple signals
    in0.put(val0);
    in1.put(val1);

    return notOut;
  }

  get outLogic => execute().out;

  get outVal => execute().out.value;
}

class Xor extends Gate {
  final int val0;
  final int val1;

  Xor(this.val0, this.val1);

  @override
  Xor2Gate execute() {
    // Use the gate provided in ROHD
    final xorOut = Xor2Gate(super.in0, super.in1);

    // Send a simple signals
    in0.put(val0);
    in1.put(val1);

    return xorOut;
  }

  get outLogic => execute().out;

  get outVal => execute().out.value;
}

class Nor extends Gate {
  final int val0;
  final int val1;

  Nor(this.val0, this.val1);

  @override
  NotGate execute() {
    // Use the gate provided in ROHD
    final norOut = NotGate(Or(val0, val1).outLogic);

    // Send a simple signals
    in0.put(val0);
    in1.put(val1);

    return norOut;
  }

  get outLogic => execute().out;

  get outVal => execute().out. Value;
}
```

Your main file to check for your logic gate.

```
void main(List<String> arguments) async {
  // AND Gate
  final outAnd = And(1, 1);
  print('AND: ${outAnd.outVal.toInt()}');

  // Or Gate
  final outOr = And(1, 0);
  print('Or: ${outOr.outVal.toInt()}');

  // NOT Gate
  final outNot = Not(1);
  print('NOT: ${outNot.outVal.toInt()}');

  // NAND Gate
  final outNand = Nand(1, 0);
  print('NAND: ${outNand.outVal.toInt()}');

  // XOR Gate
  final outXor = Xor(1, 1);
  print('XOR: ${outXor.outVal.toInt()}');

  // NOR Gate
  final outNor = Nor(0, 0);
  print('NOR: ${outNor.outVal.toInt()}');
}
```