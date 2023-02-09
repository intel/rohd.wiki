# Rapid Open Hardware Development (ROHD)

The Rapid Open Hardware Development Framework (ROHD) is a generator framework for describing and verifying hardware using the Dart programming language. It allows for the construction and traversal of a connectivity graph between module objects using unrestricted software.

ROHD is a bold project with the goal of becoming the industry-standard choice for front-end hardware development, replacing System Verilog. It aims to address hardware problems in a similar way to Chisel, using Dart as its programming language of choice instead of Scala for several reasons.

1. Dart's popularity as a front-end framework, demonstrated by the success of Flutter, a framework for building IOS and Android apps, presents an opportunity for ROHD to leverage its success in the front-end generator RTL framework.

2. Dart offers asynchronous capabilities without the need for multithreading, making it easy to model and interact with hardware.

3. Dart was designed for front-end frameworks and has the capability to convert to JavaScript, making it fast and efficient. It features both a just-in-time compiler in a virtual machine and an ahead-of-time compiler that can convert to native binaries on various platforms, providing multi-platform support.

4. Dart is a type-safe language that comes with type inference, linting, and other helpful plugins for IDEs such as Visual Studio Code to aid in the development process.

5. Dart is easy to learn, especially for those with experience in languages such as Java, C#, or JavaScript. 

## Challenges in Hardware Industry

A lot of people is curious on why its necessary to overhaul so much legacy which has been proof effective for so long. 

Below, we will details and list the reason of why ROHD is so powerful as we view it as a standard.

- **SystemVerilog is not good enough**
When we talk about front-end hardware design or development, SystemVerilog(SV) is like first come into your mind. But, the things about SV is it is too limited for hardware description. Many people use tools for hardware generation and connectivity due to SystemVerilog's limitation.

- **SystemVerilog is a poort language for testbenches**
Some would disagrre, but we believe that testbenches are software. Nobody writes any software in SystemVerilog unless there are a verification engineer, because it's not a great option for software development. We use SV testbench because its convenient to interact with hardware and related tooling in the same language and toolstack.

- **Integration and reuse of code are too difficult**
Integration and reuse of code are way too difficult to the extend that project requires weeks to months to integrate the same IP.

- **Slow Development Iteration Time**
Hardware development also suffers from very slow iteration time. By iteration, this mean when code changed to finding out if the changed worked, which usually involves a build and simulation. Smaller IPs might need to wait only tens of minutes or hours per iteration, but large SoCs can take days to iterate.

- **Existing altenatives are insufficient**
Well, you might think why not chisel or cocotb? Its already been there right? We created ROHD because none of the existing altenatives really address the entire set of problems. Some treat verification as second class, which is strange since we spend twice as much effort on verification as design. Some solutions are academic in nature, but not ready in production. Theres born ROHD as an execution ready solution.

- **Open-Source hardware community is lacking**
The open-source hardware community is nearly non-existent.  You may find some open-source generators or cores, but they have varying quality. It’s tough to find many open-source verification components, and there aren’t even any open-source or free tool stacks that can run UVM testbenches. This means hardware engineers are often unfamiliar with open-source development. 

The software industry figured out a long time ago that collaborating on open-source projects, even with competitors, is a worthwhile investment. Hardware engineers spend too much time on the wrong work: struggling with bad tools and infrastructure. Teams should be focusing on their competitive advantages instead of bad tools.


## Feature of ROHD

1. Scalability: The Dart programming language provides better scalability compared to system Verilog. It makes it easier to maintain and scale hardware designs as they become larger and more complex.

2. Improved Productivity: The Dart language is easier to use, learn and has better readability compared to system Verilog. This makes hardware development faster, easier and more efficient.

3. Enhanced Verification: The use of Dart as a programming language for hardware design allows for better and more efficient verification of hardware designs. This helps to reduce design and verification time and improve the overall quality of the hardware.

4. Multi-platform Support: Dart was designed from the ground up to be multi-platform, meaning it can be used to develop hardware for a variety of platforms, including both software and hardware (Chipyard, Firesim, Rocketchip, and NVDLA).

5. Better Debugging: Dart has better debugging tools compared to system Verilog, making it easier to identify and fix issues in hardware designs.

6. Increased Reusability: Dart allows for the creation of reusable and modular hardware designs, making it easier to reuse components across multiple projects and speeding up the development process.

7. Open-source Community: The Dart language has a strong open-source community, providing a wealth of resources and support to hardware developers. This helps to drive innovation and development in the field.
