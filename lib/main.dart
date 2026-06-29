import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const EngineeringFlashcardApp());
}

final ValueNotifier<Color> appColor = ValueNotifier<Color>(Colors.indigoAccent);
final ValueNotifier<ThemeMode> appThemeMode = ValueNotifier<ThemeMode>(ThemeMode.light);

class Subject {
  final String title;
  final String subtitle;
  final List<Flashcard> cards;

  Subject(this.title, this.subtitle, this.cards);
}

class Flashcard {
  String question;
  String answer;

  Flashcard(this.question, this.answer);
}

class EngineeringFlashcardApp extends StatelessWidget {
  const EngineeringFlashcardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Color>(
      valueListenable: appColor,
      builder: (context, color, _) {
        return ValueListenableBuilder<ThemeMode>(
          valueListenable: appThemeMode,
          builder: (context, themeMode, _) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'Flash Study',
              theme: ThemeData(
                colorScheme: ColorScheme.fromSeed(
                  seedColor: color,
                  brightness: Brightness.light,
                ),
                useMaterial3: true,
                scaffoldBackgroundColor: Colors.grey.shade50,
              ),
              darkTheme: ThemeData(
                colorScheme: ColorScheme.fromSeed(
                  seedColor: color,
                  brightness: Brightness.dark,
                ),
                useMaterial3: true,
              ),
              themeMode: themeMode,
              home: const LoginScreen(),
            );
          },
        );
      },
    );
  }
}

// --- Screen 1: Fake Login Screen ---
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/logo.png',
                height: 140,
              ),
              const SizedBox(height: 20),
              const Text(
                "<FLASH STUDY>",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2.0,
                ),
              ),
              const SizedBox(height: 40),
              TextField(
                decoration: InputDecoration(
                  labelText: "User ID",
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.person),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.lock),
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Theme.of(context).colorScheme.onPrimary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const SubjectGridScreen()),
                    );
                  },
                  child: const Text("LOGIN", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- Screen 2: Subject Grid Screen ---
class SubjectGridScreen extends StatefulWidget {
  const SubjectGridScreen({super.key});

  @override
  State<SubjectGridScreen> createState() => _SubjectGridScreenState();
}

class _SubjectGridScreenState extends State<SubjectGridScreen> {
  final List<Subject> subjects = [
    Subject("C Programming", "The Mother of Code", [
      Flashcard("What is a pointer?", "A variable that stores the memory address of another variable."),
      Flashcard("What does malloc() do?", "Allocates memory dynamically."),
      Flashcard("What is a segmentation fault?", "An error caused by accessing restricted memory."),
      Flashcard("What does the sizeof operator return?", "The size, in bytes, of a variable or data type."),
      Flashcard("Difference between #define and const?", "#define is a preprocessor directive, while const is a keyword handled by the compiler."),
      Flashcard("What is the difference between break and continue?", "break exits a loop entirely; continue skips the current iteration and moves to the next."),
    ]),
    Subject("C++", "Object-Oriented Power", [
      Flashcard("What is polymorphism?", "The ability of different objects to respond to the same function call in their own way."),
      Flashcard("Pointer vs Reference?", "Pointers can be reassigned and be null; references cannot."),
      Flashcard("What is a virtual function?", "A member function in a base class that is redefined in a derived class to achieve dynamic polymorphism."),
      Flashcard("What is a destructor?", "A special member function called automatically when an object goes out of scope or is deleted."),
      Flashcard("What is the purpose of namespace?", "To prevent name conflicts in large projects by grouping identifiers."),
      Flashcard("What are templates?", "A feature that allows functions and classes to operate with generic types."),
    ]),
    Subject("Java", "Enterprise King", [
      Flashcard("What is the JVM?", "Java Virtual Machine - executes Java bytecode."),
      Flashcard("What is Inheritance?", "When one class acquires the properties of another."),
      Flashcard("String vs StringBuilder?", "String is immutable (cannot be changed), while StringBuilder is mutable."),
      Flashcard("Interface vs. Abstract Class?", "Interfaces only have abstract methods (historically) and support multiple inheritance; abstract classes can have standard methods."),
      Flashcard("What is Garbage Collection?", "The automatic process of freeing memory by deleting unused objects."),
      Flashcard("What does the static keyword mean?", "It means the member belongs to the class itself, not to any specific instance of the class."),
    ]),
    Subject("Python", "Data & AI", [
      Flashcard("List vs Tuple?", "Lists are mutable, Tuples are immutable."),
      Flashcard("What is a dictionary?", "An unordered collection of data in key:value pairs."),
      Flashcard("What is a decorator?", "A function that takes another function and extends its behavior without explicitly modifying it."),
      Flashcard("What is a lambda function?", "A small, anonymous function defined with the lambda keyword."),
      Flashcard("What is PEP 8?", "The official style guide for Python code."),
      Flashcard("What is the __init__ method?", "The constructor method in Python, automatically called when an object is created."),
    ]),
    Subject("DSA", "The Google Interview Test", [
      Flashcard("Time complexity of Binary Search?", "O(log n)"),
      Flashcard("What is a Stack?", "A LIFO (Last In, First Out) data structure."),
      Flashcard("What is a Hash Table?", "A data structure that maps keys to values for highly efficient lookups."),
      Flashcard("QuickSort vs. MergeSort?", "Both are O(n log n), but QuickSort sorts in-place while MergeSort requires extra memory."),
      Flashcard("Array vs. Linked List?", "Arrays have contiguous memory and fast lookups; Linked Lists have scattered memory but fast insertions/deletions."),
    ]),
    Subject("Web Dev", "HTML/CSS/JS", [
      Flashcard("What does the 'C' in CSS stand for?", "Cascading"),
      Flashcard("Difference between var, let, and const?", "var is function-scoped; let and const are block-scoped."),
      Flashcard("What is the DOM?", "Document Object Model - a programming interface for HTML and XML documents."),
      Flashcard("What is CORS?", "Cross-Origin Resource Sharing - a security feature restricting how resources are requested from another domain."),
      Flashcard("What is Semantic HTML?", "Using HTML tags that clearly describe their meaning (e.g., <article>, <footer>)."),
      Flashcard("What are arrow functions?", "A compact alternative to traditional function expressions in JavaScript (=>)."),
    ]),
    Subject("Operating Systems", "Linux, Memory, & Threads", [
      Flashcard("What is virtual memory?", "A memory management technique that creates an illusion of a very large main memory."),
      Flashcard("What is a deadlock?", "A situation where a set of processes are blocked because each process is holding a resource and waiting for another."),
      Flashcard("Mutex vs. Semaphore?", "A mutex provides mutual exclusion (locking) for one thread; a semaphore is a signaling mechanism handling multiple threads."),
      Flashcard("What is paging??", "A memory management scheme that eliminates the need for contiguous allocation of physical memory."),
      Flashcard("What is the Kernel?", "The core component of an OS that manages system resources and hardware communication."),
      Flashcard("What is a context switch?", "The process of storing the state of a process/thread so that it can be resumed later."),
    ]),
    Subject("Computer Networks", "IP, Wi-Fi, & Packets", [
      Flashcard("TCP vs UDP?", "TCP is reliable and connection-oriented. UDP is fast and connectionless."),
      Flashcard("How many layers in the OSI model?", "Seven (Physical, Data Link, Network, Transport, Session, Presentation, Application)."),
      Flashcard("What is DNS?", "Domain Name System - it translates human-readable domain names into IP addresses."),
      Flashcard("What is a MAC address?", "A unique physical identifier assigned to a network interface controller (NIC)."),
      Flashcard("HTTP vs. HTTPS?", "HTTPS is HTTP with encryption (TLS/SSL) for secure communication."),
      Flashcard("What is sub netting?", "The practice of dividing a larger network into smaller, more efficient logical networks."),
    ]),
    Subject("Artificial Intelligence", "ML & Neural Nets", [
      Flashcard("What is overfitting?", "When a model learns the training data too well and fails on unseen data."),
      Flashcard("What is the Turing Test?", "A test of a machine's ability to exhibit intelligent behavior equivalent to a human."),
      Flashcard("Supervised vs. Unsupervised Learning?", "Supervised uses labeled data; unsupervised looks for patterns in unlabeled data."),
      Flashcard("What is a Neural Network?", "A computing system inspired by the biological neural networks of animal brains."),
      Flashcard("What is the Bias-Variance Tradeoff?", "The balance between a model being too simple (high bias) vs. too complex (high variance)."),
      Flashcard("What is Gradient Descent?", "An optimization algorithm used to minimize the loss function by updating network weights."),
    ]),
    Subject("Cloud Computing", "AWS, Azure, & Servers", [
      Flashcard("IaaS vs PaaS?", "IaaS provides infrastructure (servers). PaaS provides a platform for development."),
      Flashcard("What is Docker?", "A platform designed to help developers build, share, and run containerized applications."),
      Flashcard("What is AWS S3?", "Amazon Simple Storage Service - a scalable object storage service."),
      Flashcard("What is Serverless computing?", "A model where the cloud provider automatically provisions and manages the infrastructure (e.g., AWS Lambda)."),
      Flashcard("What is Load Balancing?", "Distributing incoming network traffic across multiple servers to ensure no single server is overwhelmed."),
      Flashcard("Horizontal vs. Vertical Scaling?", "Horizontal adds more machines (scaling out); Vertical adds more power to an existing machine (scaling up)."),
    ]),
    Subject("Software Eng", "Agile, Scrum, & Testing", [
      Flashcard("What is Agile?", "An iterative approach to project management and software development."),
      Flashcard("What does SDLC stand for?", "Software Development Life Cycle."),
      Flashcard("Unit Testing vs. Integration Testing?", "Unit tests check individual components; Integration tests check how those components work together."),
      Flashcard("What are Microservices?", "An architectural style structuring an application as a collection of small, independent services."),
      Flashcard("Git vs. GitHub?", "Git is the version control software; GitHub is a cloud hosting service for Git repositories."),
      Flashcard("What is Technical Debt?", "The implied cost of future rework caused by choosing an easy, messy solution now instead of a better approach."),
    ]),
    Subject("Discrete Math", "The Math Behind Binary", [
      Flashcard("What is a Truth Table?", "A mathematical table used to determine if a compound statement is true or false."),
      Flashcard("What is Graph Theory?", "The study of graphs, which are mathematical structures used to model pairwise relations between objects."),
      Flashcard("Set vs. Multiset?", "A set contains unique elements; a multiset allows duplicate elements."),
      Flashcard("Permutations vs. Combinations?", "Permutations care about order; Combinations do not care about order."),
      Flashcard("What is the Pigeonhole Principle?", "If n items are put into m containers, with n > m, at least one container must contain more than one item."),
      Flashcard("What is a Prime Number?", "A natural number greater than 1 that cannot be formed by multiplying two smaller natural numbers."),
    ]),
    Subject("Databases", "SQL & NoSQL", [
      Flashcard("What is a Primary Key?", "A specific choice of a minimal set of attributes that uniquely specify a tuple in a relation."),
      Flashcard("SQL vs NoSQL?", "SQL databases are relational and table-based; NoSQL databases are non-relational and document-based."),
      Flashcard("What is Normalization?", "The process of organizing data in a database to reduce redundancy and improve data integrity."),
      Flashcard("What are the ACID properties?", "Atomicity, Consistency, Isolation, Durability — principles ensuring reliable database transactions."),
      Flashcard("What is a Foreign Key?", "A column used to link two tables together, referencing the primary key of another table."),
      Flashcard("What is a database Index?", "A data structure that improves the speed of data retrieval operations on a table."),
    ]),
    Subject("Cybersecurity", "Ethical Hacking", [
      Flashcard("What is Phishing?", "A cybercrime where targets are contacted by email/text by someone posing as a legitimate institution."),
      Flashcard("Encryption vs Hashing?", "Encryption is reversible with a key; hashing is a one-way mathematical function."),
      Flashcard("What is SQL Injection?", "A vulnerability where an attacker manipulates a database query via input fields."),
      Flashcard("What is a Zero-Day vulnerability?", "A software flaw unknown to the vendor, meaning zero days have passed to patch it."),
      Flashcard("What is a DDoS attack?", "Distributed Denial of Service - overwhelming a system with a flood of internet traffic."),
      Flashcard("What is a Firewall?", "A network security system that monitors and controls incoming and outgoing traffic based on security rules."),
    ]),
    Subject("Mobile App Dev", "Flutter & React Native", [
      Flashcard("What is a Widget in Flutter?", "Everything is a widget! They are the basic building blocks of the UI."),
      Flashcard("What is Hot Reload?", "A feature that allows you to instantly see the result of your code changes without restarting the app."),
      Flashcard("Stateful vs. Stateless Widget?", "Stateless widgets never change; Stateful widgets can update dynamically based on user interaction or data."),
      Flashcard("What is BuildContext?", "A locator that tells a widget where it sits within the overall widget tree."),
      Flashcard("What is pubspec.yaml?", "The file used to define dependencies, assets, and project metadata in a Dart/Flutter app."),
      Flashcard("What is Cross-Platform development?", "Writing one single codebase that runs natively on both iOS and Android."),
    ]),
  ];

  void _toggleTheme() {
    if (appThemeMode.value == ThemeMode.light) {
      appThemeMode.value = ThemeMode.dark;
    } else {
      appThemeMode.value = ThemeMode.light;
    }
  }

  void _showColorPicker() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          height: 200,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Choose App Theme", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _colorOption(Colors.indigoAccent, "Neon Indigo"),
                  _colorOption(Colors.lightBlueAccent, "Bright Blue"),
                  _colorOption(Colors.tealAccent, "Vibrant Teal"),
                  _colorOption(Colors.purpleAccent, "Bright Purple"),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _colorOption(Colors.yellowAccent, "Bright Yellow"),
                  _colorOption(Colors.redAccent, "Cherry Red"),
                  _colorOption(Colors.orangeAccent, "Orange"),
                  _colorOption(Colors.pinkAccent, "Pink"),
                ],
              )
            ],
          ),
        );
      },
    );
  }

  Widget _colorOption(Color color, String name) {
    return GestureDetector(
      onTap: () {
        appColor.value = color;
        Navigator.pop(context);
      },
      child: Column(
        children: [
          CircleAvatar(backgroundColor: color, radius: 25),
          const SizedBox(height: 8),
          Text(name, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  void _showAddSubjectDialog() {
    TextEditingController titleController = TextEditingController();
    TextEditingController subtitleController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Create New Subject"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: "Subject Name (e.g., Physics)"),
              ),
              TextField(
                controller: subtitleController,
                decoration: const InputDecoration(labelText: "Subtitle (e.g., Kinematics)"),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.isNotEmpty) {
                  setState(() {
                    subjects.add(Subject(titleController.text, subtitleController.text, []));
                  });
                  Navigator.pop(context);
                }
              },
              child: const Text("Create"),
            ),
          ],
        );
      },
    );
  }

  // --- BRAND NEW: Delete Subject Function ---
  void _deleteSubject(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Delete Subject?"),
          content: Text("Are you sure you want to delete '${subjects[index].title}'?"),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  subjects.removeAt(index);
                });
                Navigator.pop(context);
              },
              child: const Text("Delete"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = appThemeMode.value == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Decks"),
        actions: [
          IconButton(
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: _toggleTheme,
            tooltip: "Toggle Light/Dark Mode",
          ),
          IconButton(
            icon: const Icon(Icons.color_lens),
            onPressed: _showColorPicker,
            tooltip: "Change App Color",
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: subjects.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.2,
          ),
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FlashcardScreen(subject: subjects[index]),
                  ),
                );
              },
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                // --- We updated this to a Stack so we can add the delete icon! ---
                child: Stack(
                  children: [
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              subjects[index].title,
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              subjects[index].subtitle,
                              style: const TextStyle(fontSize: 12, color: Colors.grey),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: IconButton(
                        icon: const Icon(Icons.close, size: 18, color: Colors.grey),
                        onPressed: () => _deleteSubject(index),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddSubjectDialog,
        tooltip: "Add New Subject",
        child: const Icon(Icons.library_add),
      ),
    );
  }
}

// --- Screen 3: The Flashcards ---
class FlashcardScreen extends StatefulWidget {
  final Subject subject;
  const FlashcardScreen({super.key, required this.subject});

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> with SingleTickerProviderStateMixin {
  int currentIndex = 0;
  bool isFront = true;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _flipCard() {
    if (widget.subject.cards.isEmpty) return;
    if (isFront) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
    setState(() => isFront = !isFront);
  }

  void _nextCard() {
    if (widget.subject.cards.isEmpty) return;
    setState(() {
      currentIndex = (currentIndex + 1) % widget.subject.cards.length;
      if (!isFront) {
        isFront = true;
        _controller.reverse();
      }
    });
  }

  void _shuffleDeck() {
    setState(() {
      widget.subject.cards.shuffle();
      currentIndex = 0;
      if (!isFront) {
        isFront = true;
        _controller.reverse();
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Deck Shuffled!"), duration: Duration(seconds: 1)));
  }

  void _deleteCard() {
    if (widget.subject.cards.isEmpty) return;
    setState(() {
      widget.subject.cards.removeAt(currentIndex);
      if (currentIndex >= widget.subject.cards.length && widget.subject.cards.isNotEmpty) {
        currentIndex = widget.subject.cards.length - 1;
      }
      isFront = true;
      _controller.reverse();
    });
  }

  void _showCardDialog({Flashcard? cardToEdit}) {
    TextEditingController qCtrl = TextEditingController(text: cardToEdit?.question ?? "");
    TextEditingController aCtrl = TextEditingController(text: cardToEdit?.answer ?? "");

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(cardToEdit == null ? "Add Flashcard" : "Edit Flashcard"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: qCtrl, decoration: const InputDecoration(labelText: "Question")),
              TextField(controller: aCtrl, decoration: const InputDecoration(labelText: "Answer")),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (cardToEdit == null) {
                    widget.subject.cards.add(Flashcard(qCtrl.text, aCtrl.text));
                    currentIndex = widget.subject.cards.length - 1;
                  } else {
                    cardToEdit.question = qCtrl.text;
                    cardToEdit.answer = aCtrl.text;
                  }
                  isFront = true;
                  _controller.reverse();
                });
                Navigator.pop(context);
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isEmpty = widget.subject.cards.isEmpty;
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.subject.title),
        actions: [
          IconButton(icon: const Icon(Icons.shuffle), onPressed: _shuffleDeck, tooltip: "Shuffle Deck"),
        ],
      ),
      body: Center(
        child: isEmpty
            ? const Text("No cards left! Add some below.")
            : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: _flipCard,
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  double angle = _controller.value * pi;
                  bool isShowingBack = angle > pi / 2;

                  Color frontColor = isDark ? Colors.grey.shade900 : Colors.white;
                  Color frontTextColor = isDark ? Colors.white : Colors.black87;
                  Color backColor = Theme.of(context).colorScheme.primary;
                  Color backTextColor = Theme.of(context).colorScheme.onPrimary;

                  return Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.rotationY(angle),
                    child: isShowingBack
                        ? Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.rotationY(pi),
                      child: _buildCardSide(widget.subject.cards[currentIndex].answer, backColor, backTextColor),
                    )
                        : _buildCardSide(widget.subject.cards[currentIndex].question, frontColor, frontTextColor),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),

            ElevatedButton.icon(
              onPressed: _nextCard,
              icon: const Icon(Icons.arrow_forward),
              label: const Text("Next Card"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
            ),

            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(icon: const Icon(Icons.edit, color: Colors.grey), onPressed: () => _showCardDialog(cardToEdit: widget.subject.cards[currentIndex])),
                const SizedBox(width: 20),
                IconButton(icon: const Icon(Icons.delete, color: Colors.redAccent), onPressed: _deleteCard),
              ],
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCardDialog(),
        tooltip: "Add Flashcard",
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildCardSide(String text, Color bgColor, Color textColor) {
    return Container(
      width: 320,
      height: 400,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 5))],
      ),
      alignment: Alignment.center,
      padding: const EdgeInsets.all(24),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500, color: textColor),
      ),
    );
  }
}