# Tutorials
Anyone is welcome to contribute new tutorials or add to existing ones!  Tutorials can be for how to use ROHD or accomplish interesting things using ROHD.

Please keep in mind the [Code of Conduct](https://github.com/intel/rohd/blob/main/CODE_OF_CONDUCT.md) when contributing.

## Adding a New Tutorial
Click "New Page" on the top right in the "Wiki" section to add a new page and put your tutorial in there.  As the number grows, we'll use a custom sidebar to organize and sort the tutorials.

## Planned Tutorials

Below is a list of planned tutorials to be developed that is a work in progress.


1. Introduction
  	- What is ROHD?
  	- Information about Dart
		- Object oriented programming
2. Setup
	- 2 options:
		- Use the GitHub workspace
		- Set up on your own system
	- Where the tutorials are located in ROHD repo
3. Basic logic: Generate a two-input AND gate
	- First gate (simple & inside a main function)
	- Non-synthesizable signal deposition (put)
	- Explaining Logic and LogicValue
	- Adding widths to Logics
	- More operations (math, shift, unary, etc.)
	- Constants
	- Ranges and swizzling
4. Unit testing: Full-Adder Tutorial with TDD
	- Simple unit test of existing logic
	- Link to test package from Dart
5. Basic generation: Put adder in a loop (N-Bits Adder)
	- Conditional generation and flow control
	- Using functions to construct hardware
	- Using classes to construct hardware
        - Make a function on one bit full-adder and make a for loop that loop through this adder to make N-bit full adder.
6. Basics of modules: Full Adder in Module
	- Explanation of purpose of modules (introduce formal hierarchy)
	- First module (one input, one output, simple logic)
	- Converting to SystemVerilog
	- Composing modules within other modules
        - Port
7. Combinational Logic: Simple Assignments, Full Adder but with Combinational Blocks, Add stuff together when something is equal
	- Explanation of Conditionals
	- Example of Combinational
	- Conditional assignments
	- If/Else, Case/CaseZ, etc.
8. Sequential Logic: lfsr circuit diagram, shift register
	- Example of Sequential
9. Simulator (Merged with tutorial 8)
	- Explanation of role of Simulator
	- Registering arbitrary events
	- Starting and running the simulator
	- Clock generator
	- Run a sequential logic module in the simulator
	- Non-synthesizable signal deposition (inject vs. put)
	- WaveDumper, and view waves
10. Interfaces (https://en.wikipedia.org/wiki/Serial_Peripheral_Interface)
11. Abstractions
	- Pipelines: Normally Delayed exists in between a big circuit, abstractions split the logic across multiple cycles and let us decide what logic do you want it to occur in each of the cycle. 

ReadyValidPipeline(RVPipeline): Try to createt the pipeline

	- Finite state machines
12. External SystemVerilog Modules
13. More functionality
	- Using and depending on other packages
	- Contributing to ROHD
	- Building your own package
14. ROHD-VF (https://colorlesscube.com/uvm-guide-for-beginners/chapter-1-the-dut/)
15. ROHD Cosim
