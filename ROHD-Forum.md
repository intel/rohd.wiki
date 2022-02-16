The ROHD Forum is a public periodic meeting for users and developers to discuss topics related to ROHD.  The meeting is open to anyone to join!

This wiki page will include meeting minutes and agendas.

## Joining the Meeting
The meeting is hosted on a Microsoft Teams meeting.  You can join via Microsoft Teams or on the phone using the below instructions:

- [Click here to join the meeting](https://teams.microsoft.com/l/meetup-join/19%3ameeting_ZDViNDk1ZWMtY2YxZC00NjQ3LWI0MDEtMzYzMzJjZjdkZjhk%40thread.v2/0?context=%7b%22Tid%22%3a%2246c98d88-e344-4ed4-8496-4ed7712e255d%22%2c%22Oid%22%3a%2220454e4f-f1f0-4332-8e97-4e634e047cd1%22%7d) on your computer or mobile app

- Or call in (audio only)  
+1 916-245-6934,,617784485#   United States, Sacramento  
Phone Conference ID: 617 784 485#  
[Find a local number](https://dialin.teams.microsoft.com/d195d438-2daa-420e-b9ea-da26f9d1d6d5?id=617784485)  

## Meeting Agendas & Minutes

### Future agenda topics
- Update on FSM abstraction
- Examples and tutorials
	- What types of examples and tutorials would be most valuable for those getting started with ROHD?
	- Review examples from other options like Chisel and cocotb.

### February 16, 2022 @ 8AM Pacific Time
- Updates, Opens, and Questions
- Containers with ROHD
- Cosimulation update
- Examples and tutorials
	- What types of examples and tutorials would be most valuable for those getting started with ROHD?
	- Review examples from other options like Chisel and cocotb.

### January 26, 2022 @ 8AM Pacific Time
- Updates, Opens, and Questions
- Random Constraint Solver: discussion and demo
	- Dart package that wraps Microsoft's Z3 SAT solving libraries
	- Useful for ROHD and ROHD-VF, but can be used without them
	- Uses the QuickSampler algorithm to randomize, minimizing number of calls to Z3
	- Supports signed and unsigned numbers
	- Future idea: solve by decomposition, splitting apart sets of variables that are unrelated
	- Could create a dart CLI to give easy access to quicksampler to other applications outside of Dart
	- Investigate direct access between Dart and C++ layer rather than through subprocess calls
	- Plan to open source soon, once testing and documentation are ready


### January 5, 2022 @ 8AM Pacific Time
- Updates, Opens, and Questions
- FSM Abstraction
	- Review ways that FSMs are implemented in other libraries (e.g. https://github.com/StoneCypher/jssm) and discuss what a good hardware FSM abstraction would look like.
	- Possible features to include in an FSM for ROHD
		- Automatic diagram generation
			- PlantUML is a good potential option
		- Define paths through a state machine in a single line where the total FSM is the union of all paths, rather than specifying each individual transition and state
	- Sparsity of state machine impacts whether a table or line-by-line approach is better
		- Maybe multiple interfaces for the same backend is the right solution
	- Initially, focus on synchronous state machines, with clock provided to the FSM
	- Definition of states and actions
		- Parameterize so that enums can be used to declare states up front
	- Experimented with what a ROHD API could look like [here](2022_01_05/fsm_experiments.dart)
- Examples and tutorials (did not have time to discuss)
	- What types of examples and tutorials would be most valuable for those getting started with ROHD?
	- Review examples from other options like Chisel and cocotb.

### December 8, 2021 @ 8AM Pacific Time
- Kickoff meeting!
	- Introductions
- Growing the community
	- Twitter handle
		- Nikhil can help acquire this
- Discuss timeslot and frequency
	- Weekly or every 2 weeks, skipping some in the holidays
	- No complaints about 8AM Wednesdays Pacific Time
- ROHD Repository Tour
	- License
	- Contributing guidelines
	- Open Issues
		- Interesting issues
		- Good first issues
	- Pull requests
	- Discussions
	- Actions
	- Wiki
- ROHD-VF
- Current Development
	- Randomized constraint solver
	- Trackers
	- Cosim
	- Power-aware Simulation & UPF generation
- Future Development
	- CIRCT integration
	- Registers & RAL
	- Coverage
	- HLS Integration (High Level Synthesis)
		- HLS tools could be responsible to build something for ROHD to use
		- ROHD could be part of the workflow, composition and configuration, parameterization, of something other than Verilog
		- Input ROHD language is expressive enough for SV, not clear if it is enough for HLS
			- Easy enough for simple operations (e.g. math operations), but is it reasonable for more complex things?
		- Some examples of tools:
			- https://github.com/google/xls
			- https://github.com/cucapra/calyx
			- https://github.com/cucapra/dahlia
	- New Abstractions
		- FSMs
			- An example of FSM abstraction in JavaScript: https://github.com/StoneCypher/jssm
	- Benchmarking
	- Assertions
	- Docker containers
	- Clocking
	- Analog & MSV
	- Integration with backend flows
	- Asynchronous designs
- Future agenda topics
	- Work related to ROHD from guest speakers
	- Discussion on what other people are doing in the industry
	- Comparisons of languages and approaches, intersection of usability and functionality, trade-offs in that space
	- Q&A
	- Usage of ROHD, how to design things with ROHD, walk through an existing design
		- Counter is simple, tree is complicated
	- How to make ROHD a pleasure to design with
		- Chisel comes with many examples, but the language doesn't feel nice
	- Tutorials
		- Not just walk through in meeting, but something generated which could be used outside of the meeting
	
