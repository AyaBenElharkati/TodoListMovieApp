import 'package:flutter/material.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final _formKey = GlobalKey<FormState>();

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  bool _isObscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login Page"),
        centerTitle: true,
        backgroundColor: Colors.brown,
      ),

      body: Center(
        child: Padding(
          padding: EdgeInsets.all(25.0),

          child: Form(
            key: _formKey,

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [

                Text(
                  "Welcome!",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 30),

                TextFormField(
                  controller: usernameController,
                  decoration: InputDecoration(
                    labelText: "Username",
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your username";
                    }
                    return null;
                  },
                ),

                SizedBox(height: 20),

                TextFormField(
                  controller: passwordController,
                  obscureText: _isObscure,

                  decoration: InputDecoration(
                    labelText: "Password",
                    prefixIcon: Icon(Icons.lock),
                    border: OutlineInputBorder(),

                    suffixIcon: IconButton(
                      icon: Icon(
                        _isObscure
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),

                      onPressed: () {
                        setState(() {
                          _isObscure = !_isObscure;
                        });
                      },
                    ),
                  ),

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your password";
                    }
                    return null;
                  },
                ),

                SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () {

                    if (_formKey.currentState!.validate()) {

                      if (usernameController.text == "admin" &&
                          passwordController.text == "1234") {


                     Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                           builder: (context) => MainNavigationPage(),
                        ),
                     );
                      } else {

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Incorrect username or password"),
                          ),
                        );

                      }
                    }
                  },

                  child: Text("LOGIN"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MainNavigationPage extends StatefulWidget {
  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {

  int _selectedIndex = 0;

  final List<Widget> _pages = [
    WelcomePage(),
    TodoListPage(),
    MoviesPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),

      bottomNavigationBar: BottomNavigationBar(

        currentIndex: _selectedIndex,

        onTap: _onItemTapped,

        selectedItemColor: Colors.brown,
        unselectedItemColor: Colors.grey,

        backgroundColor: Colors.white,

        type: BottomNavigationBarType.fixed,

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Accueil",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: "Todo list",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.movie),
            label: "Movie",
          ),

        ],
      ),
    );
  }
}

class WelcomePage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Welcome Page"),
        centerTitle: true,
        backgroundColor: Colors.brown,
      ),

      body: Center(
        child: Text(
          "Welcome!",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class TodoListPage extends StatefulWidget {
  @override
  State<TodoListPage> createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {

  final TextEditingController taskController =
  TextEditingController();

  List<String> tasks = [];

  void addTask() {
    if (taskController.text.isNotEmpty) {
      setState(() {
        tasks.add(taskController.text);
        taskController.clear();
      });
    }
  }

  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Tasks"),
        centerTitle: true,
        backgroundColor: Colors.brown,
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [

            Row(
              children: [

                Expanded(
                  child: TextField(
                    controller: taskController,
                    decoration: InputDecoration(
                      hintText: "New task",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),

                SizedBox(width: 10),

                ElevatedButton(
                  onPressed: addTask,
                  child: Text("Add"),
                ),

              ],
            ),

            SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,

                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(tasks[index]),

                    trailing: IconButton(
                      icon: Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),

                      onPressed: () {
                        deleteTask(index);
                      },
                    ),
                  );
                },
              ),
            ),

          ],
        ),
      ),
    );
  }
}
class MoviesPage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Movies"),
        centerTitle: true,
        backgroundColor: Colors.brown,
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [

            Text(
              "Choose a Category",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 25),

            ListTile(
              leading: Icon(Icons.local_fire_department),
              title: Text("Popular Movies"),
              trailing: Icon(Icons.arrow_forward_ios),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        RecommendationPage(category: "Popular Movies"),
                  ),
                );
              },
            ),

            Divider(),

            ListTile(
              leading: Icon(Icons.favorite),
              title: Text("Romance"),
              trailing: Icon(Icons.arrow_forward_ios),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        RecommendationPage(category: "Romance"),
                  ),
                );
              },
            ),

            Divider(),

            ListTile(
              leading: Icon(Icons.emoji_emotions),
              title: Text("Comedy"),
              trailing: Icon(Icons.arrow_forward_ios),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        RecommendationPage(category: "Comedy"),
                  ),
                );
              },
            ),

          ],
        ),
      ),
    );
  }
}


class RecommendationPage extends StatefulWidget {

  final String category;

  RecommendationPage({required this.category});

  @override
  State<RecommendationPage> createState() =>
      _RecommendationPageState();
}

class _RecommendationPageState extends State<RecommendationPage> {

  int currentPage = 0;

  final String baseUrl = "https://image.tmdb.org/t/p/w500";

  List<Map<String, String>> getMovies() {

    if (widget.category == "Popular Movies") {

      return [
        {
          "title": "Avatar",
          "year": "2009",
          "description": "A human explores the world of Pandora.",
          "image": "kyeqWdyUXW608qlYkRqosgbbJyK.jpg",
        },
        {
          "title": "Titanic",
          "year": "1997",
          "description": "A love story aboard the famous ship.",
          "image": "9xjZS2rlVxm8SFx8kPC3aIGCOYQ.jpg",
        },
        {
          "title": "Inception",
          "year": "2010",
          "description": "A thief enters people's dreams.",
          "image": "oYuLEt3zVCKq57qu2F8dT7NIa6f.jpg",
        },
        {
          "title": "Interstellar",
          "year": "2014",
          "description": "A journey through space to save humanity.",
          "image": "gEU2QniE6E77NI6lCU6MxlNBvIx.jpg",
        },
        {
          "title": "The Dark Knight",
          "year": "2008",
          "description": "Batman fights crime in Gotham City.",
          "image": "qJ2tW6WMUDux911r6m7haRef0WH.jpg",
        },
        {
          "title": "Joker",
          "year": "2019",
          "description": "The story of a man who becomes the Joker.",
          "image": "udDclJoHjfjb8Ekgsd4FDteOkCU.jpg",
        },
        {
          "title": "Avengers: Endgame",
          "year": "2019",
          "description": "Heroes unite to save the universe.",
          "image": "or06FN3Dka5tukK1e9sl16pB3iy.jpg",
        },
        {
          "title": "Dune",
          "year": "2021",
          "description": "A young man discovers his destiny on Arrakis.",
          "image": "d5NXSklXo0qyIYkgV94XAgMIckC.jpg",
        },
        {
          "title": "The Matrix",
          "year": "1999",
          "description": "A hacker discovers the truth about reality.",
          "image": "f89U3ADr1oiB1s9GkdPOEpXUk5H.jpg",
        },
        {
          "title": "Gladiator",
          "year": "2000",
          "description": "A Roman general seeks revenge.",
          "image": "ty8TGRuvJLPUmAR1H1nRIsgwvim.jpg",
        },
        {
          "title": "Spider-Man",
          "year": "2002",
          "description": "A young hero discovers his powers.",
          "image": "gh4cZbhZxyTbgxQPxD0dOudNPTn.jpg",
        },
        {
          "title": "Black Panther",
          "year": "2018",
          "description": "A king protects the kingdom of Wakanda.",
          "image": "uxzzxijgPIY7slzFvMotPv8wjKA.jpg",
        },
        {
          "title": "Oppenheimer",
          "year": "2023",
          "description": "The story of the scientist behind the atomic bomb.",
          "image": "ptpr0kGAckfQkJeJIt8st5dglvd.jpg",
        },
        {
          "title": "The Batman",
          "year": "2022",
          "description": "Batman investigates crimes in Gotham.",
          "image": "74xTEgt7R36Fpooo50r9T25onhq.jpg",
        },
        {
          "title": "Top Gun: Maverick",
          "year": "2022",
          "description": "A pilot returns for a dangerous mission.",
          "image": "62HCnUTziyWcpDaBO2i1DX17ljH.jpg",
        },
        {
          "title": "Jurassic World",
          "year": "2015",
          "description": "Dinosaurs return to a theme park.",
          "image": "rhr4y79GpxQF9IsfJItRXVaoGs4.jpg",
        },
      ];
    }

    else if (widget.category == "Romance") {

      return [
        {
          "title": "Culpa Mia",
          "year": "2023",
          "description": "A forbidden love between stepsiblings.",
          "image":"w46Vw536HwNnEzOa7J24YH9DPRS.jpg",
        },
        {
          "title": "Titanic",
          "year": "1997",
          "description": "Two people fall in love aboard a ship.",
          "image": "9xjZS2rlVxm8SFx8kPC3aIGCOYQ.jpg",
        },
        {
          "title": "Corpse Bride",
          "year": "2005",
          "description": "A shy groom accidentally marries a dead bride.",
          "image": "3RAoVTxUk1OzZClscAsynuu670p.jpg",
        },
        {
          "title": "The Love Hypothesis",
          "year": "2026",
          "description": "A fake-dating romance between a PhD student and a professor.",
          "image": "vfZxVHextAGC70zrNhS8lsROqP1.jpg",
        },
        {
          "title": "Anyone but You",
          "year": "2023",
          "description": "Fake dating at a destination wedding.",
          "image": "5qHoazZiaLe7oFBok7XlUhg96f2.jpg",
        },
        {
          "title": "Voicemails for Isabelle",
          "year": "2026",
          "description": "Accidental voicemails spark a long-distance romance.",
          "image": "2WU6Y6aonzD6uAaCmNnEFlesxxJ.jpg",
        },
        {
          "title": "The Fault in Our Stars",
          "year": "2014",
          "description": "Two teenagers find love and hope.",
          "image": "ep7dF4QR4Mm39LI958V0XbwE0hK.jpg",
        },
        {
          "title": "Five Feet Apart",
          "year": "2019",
          "description": "Two young people fall in love despite distance.",
          "image": "kreTuJBkUjVWePRfhHZuYfhNE1T.jpg",
        },
        {
          "title": "Purple Hearts",
          "year": "2022",
          "description": "A fake military marriage turns into real love.",
          "image": "4JyNWkryifWbWXJyxcWh3pVya6N.jpg",
        },
        {
          "title": "It Ends with Us",
          "year": "2024",
          "description": "Torn between a troubled romance and a first love.",
          "image": "AjV6jFJ2YFIluYo4GQf13AA1tqu.jpg",
        },
        {
          "title": "Clashing Through the Snow",
          "year": "2026",
          "description": "Rival coworkers fall in love on a chaotic Christmas road trip.",
          "image": "95K1Y96ELBDL3M8kyTVb5wocCtX.jpg",
        },
        {
          "title": "The Gorge",
          "year": "2025",
          "description": "Two snipers fall in love while guarding a monster-filled gorge.",
          "image": "7iMBZzVZtG0oBug4TfqDb9ZxAOa.jpg",
        },
        {
          "title": "Beauty and the Beast",
          "year": "2017",
          "description": "A cursed beast and his captive fall in love.",
          "image": "wZHsMbWIAcKZ3NBUGSqc1MCCja4.jpg",
        },
        {
          "title": "Our Fault",
          "year": "2025",
          "description": "Estranged stepsiblings reunite and confront their lingering love.",
          "image": "7QirCB1o80NEFpQGlQRZerZbQEp.jpg",
        },
        {
          "title": "Reminders of Him",
          "year": "2026",
          "description": "A mother seeks forgiveness and love after prison.",
          "image": "7L6rceYgzQ0NeHD7PRDNrRoQ291.jpg",
        },
        {
          "title": "People We Meet on Vacation",
          "year": "2026",
          "description": "Estranged best friends reconnect on one last summer trip.",
          "image": "peG6482ALJQ9Tbvv2P38BquVk0f.jpg",
        },
      ];
    }

    else {

      return [
        {
          "title": "Home Alone",
          "year": "1990",
          "description": "A boy protects his house from burglars.",
          "image": "9wSbe4CwObACCQvaUVhWQyLR5Vz.jpg",
        },
        {
          "title": "The Mask",
          "year": "1994",
          "description": "A magical mask changes a man's life.",
          "image": "jPC2eYub74zwf2tPGVtzSlBW6Oy.jpg",
        },
        {
          "title": "Home Alone 2: Lost in New York ",
          "year": "1992",
          "description": "A boy protects his house from burglars.",
          "image": "uuitWHpJwxD1wruFl2nZHIb4UGN.jpg",
        },
        {
          "title": "Mr. Bean's Holiday",
          "year": "2007",
          "description": "Mr. Bean has a funny holiday in France.",
          "image": "bSSx9Sq6irWwN9NTQmoT9KE8kXn.jpg",
        },
        {
          "title": "Grown Ups",
          "year": "2010",
          "description": "Old friends meet again for a vacation.",
          "image": "cQGM5k1NtU85n4TUlrOrwijSCcm.jpg",
        },
        {
          "title": "The Hangover",
          "year": "2009",
          "description": "Friends try to remember a crazy night.",
          "image": "uluhlXubGu1VxU63X9VHCLWDAYP.jpg",
        },
        {
          "title": "Yes Man",
          "year": "2008",
          "description": "A man decides to say yes to everything.",
          "image": "8Vk2nQF1kY34x53YnWd5zDaTht.jpg",
        },
        {
          "title": "The Intern",
          "year": "2015",
          "description": "A retired man starts a new job.",
          "image": "rdWkIocdGPEPn9no4wKwQ9LmlY.jpg",
        },
        {
          "title": "Johnny English",
          "year": "2003",
          "description": "A clumsy spy tries to save the country.",
          "image": "mmzW88tnkB2MnOV3Un2F9IUxSnZ.jpg",
        },
        {
          "title": "Free Guy",
          "year": "2021",
          "description": "A video game character discovers his world.",
          "image": "dxraF0qPr1OEgJk17ltQTO84kQF.jpg",
        },
        {
          "title": "Central Intelligence",
          "year": "2016",
          "description": "Two old classmates become secret agents.",
          "image": "hXQVMbRNpf7c93e8clMY4W5DRm6.jpg",
        },
        {
          "title": "Rush Hour",
          "year": "1998",
          "description": "Two detectives work together on a case.",
          "image": "we7wOLVFgxhzLzUt0qNe50xdIQZ.jpg",
        },
        {
          "title": "Ted",
          "year": "2012",
          "description": "A man's teddy bear comes to life.",
          "image": "1QVZXQQHCEIj8lyUhdBYd2qOYtq.jpg",
        },
        {
          "title": "Night at the Museum",
          "year": "2006",
          "description": "Museum exhibits come alive at night.",
          "image": "pDsAAYf6Zn0yiAGJ6lYGs6hoZ4E.jpg",
        },
        {
          "title": "21 Jump Street",
          "year": "2012",
          "description": "Two young officers go undercover at school.",
          "image": "8v3Sqv9UcIUC4ebmpKWROqPBINZ.jpg",
        },
        {
          "title": "Dumb and Dumber",
          "year": "1994",
          "description": "Two friends go on a crazy adventure.",
          "image": "g8a47U2bcx1sPjixci3ArASsu0e.jpg",
        },
      ];
    }
  }

  @override
  Widget build(BuildContext context) {

    List<Map<String, String>> movies = getMovies();

    List<Map<String, String>> pageMovies = movies
        .skip(currentPage * 8)
        .take(8)
        .toList();

    return Scaffold(

      appBar: AppBar(
        title: Text(widget.category),
        centerTitle: true,
        backgroundColor: Colors.brown,
      ),

      body: Column(
        children: [

          Expanded(
            child: GridView.builder(

              padding: EdgeInsets.all(12),

              gridDelegate:
              SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.62,
              ),

              itemCount: pageMovies.length,

              itemBuilder: (context, index) {

                return Card(
                  elevation: 4,
                  clipBehavior: Clip.antiAlias,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      Expanded(
                        flex: 6,

                        child: SizedBox(
                          width: double.infinity,

                          child: Image.network(
                            "$baseUrl/${pageMovies[index]["image"]}",

                            fit: BoxFit.cover,

                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: Colors.grey[300],

                                child: Center(
                                  child: Icon(
                                    Icons.movie,
                                    size: 50,
                                    color: Colors.grey,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),

                      Expanded(
                        flex: 4,

                        child: Padding(
                          padding: EdgeInsets.all(8),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [

                              Text(
                                pageMovies[index]["title"]!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,

                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),

                              SizedBox(height: 3),

                              Text(
                                pageMovies[index]["year"]!,
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),

                              SizedBox(height: 5),

                              Expanded(
                                child: Text(
                                  pageMovies[index]["description"]!,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontSize: 11),
                                ),
                              ),

                            ],
                          ),
                        ),
                      ),

                    ],
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: EdgeInsets.all(15),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,

              children: [

                ElevatedButton(
                  onPressed: currentPage == 0
                      ? null
                      : () {
                    setState(() {
                      currentPage = 0;
                    });
                  },

                  child: Text("Previous"),
                ),

                Text(
                  "Page ${currentPage + 1} / 2",

                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                ElevatedButton(
                  onPressed: currentPage == 1
                      ? null
                      : () {
                    setState(() {
                      currentPage = 1;
                    });
                  },

                  child: Text("Next"),
                ),

              ],
            ),
          ),

        ],
      ),
    );
  }
}






