import 'package:flutter/material.dart';
import 'page2.dart';
void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: SafeArea(
        child: Builder(
            builder: (context) {
              return Scaffold(

                body: Container(
                  alignment: Alignment.center,

                  color: Colors.blue,

                  width: double.infinity,
                  height: double.infinity,
                  child: Container(

                    //color: Colors.white,
                    height: 650,
                    width: 350,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: Colors.white
                    ),


                    child: Container(
                      padding: EdgeInsets.all(20),
                      child: SingleChildScrollView(
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            //crossAxisAlignment: CrossAxisAlignment.center,

                            children: [
                              Align(
                                alignment: Alignment.center,

                                child: Container(
                                  height: 150,
                                  width: 150,
                                  child: Image.asset(
                                      'assets/images/logo2.png'),
                                ),
                              ),
                              Text(
                                'Sign Up to get Started',
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Colors.grey,


                                ),
                              ),
                              Divider(
                                color: Colors.grey,
                                thickness: 1,
                                indent: 50,
                                endIndent: 50,
                              ),
                              const SizedBox(height: 24),

                              // Center(
                              //   child: StatefulBuilder(
                              //     builder: (context, setState) {
                              //       // Define selectedRole outside the builder function
                              //       // OR better, define it once outside of Column (see below)
                              //       String? selectedRole; // start as null or "User"
                              //
                              //       return Row(
                              //         children: [
                              //           Radio<String>(
                              //             value: "User",
                              //             groupValue: selectedRole,
                              //             onChanged: (value) {
                              //               setState(() {
                              //                 selectedRole = value;
                              //               });
                              //             },
                              //           ),
                              //           Text("User"),
                              //           Radio<String>(
                              //             value: "Admin",
                              //             groupValue: selectedRole,
                              //             onChanged: (value) {
                              //               setState(() {
                              //                 selectedRole = value;
                              //               });
                              //             },
                              //           ),
                              //           Text("Admin"),
                              //         ],
                              //       );
                              //     },
                              //   ),
                              // ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8),
                                child: TextField(
                                  onChanged: (value) {
                                    print(value);
                                  },
                                  decoration: InputDecoration(
                                      hintText: 'Enter your name:',
                                      hintStyle: TextStyle(
                                        color: Colors.grey,
                                      ),
                                      prefixIcon: Icon(
                                        Icons.person,
                                        color: Colors.grey,
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(30),
                                        borderSide: BorderSide(
                                            color: Colors.black
                                        ),
                                      )

                                  ),

                                ),
                              ),
                              const SizedBox(height: 24),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8),
                                child: TextField(
                                  onChanged: (value) {
                                    print(value);
                                  },
                                  decoration: InputDecoration(
                                    hintText: 'Email',
                                    hintStyle: TextStyle(
                                      color: Colors.grey,
                                    ),
                                    prefixIcon: Icon(
                                      Icons.email,
                                      color: Colors.grey,

                                    ),

                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(30),
                                      borderSide: BorderSide(
                                          color: Colors.black
                                      ),
                                    ),


                                  ),
                                ),
                              ),
                              const SizedBox(height: 24),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8),
                                child: TextField(
                                  onChanged: (value) {
                                    print(value);
                                  },
                                  decoration: InputDecoration(
                                      hintText: 'Password',
                                      hintStyle: TextStyle(
                                        color: Colors.grey,
                                      ),
                                      prefixIcon: Icon(
                                        Icons.lock,
                                        color: Colors.grey,

                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(30),
                                        borderSide: BorderSide(
                                            color: Colors.black
                                        ),
                                      )

                                  ),
                                ),
                              ),
                              // Row(
                              //   children: [
                              //     StatefulBuilder(
                              //       builder: (context, setState) {
                              //         bool rememberMe = false;
                              //         return Row(
                              //           children: [
                              //             Checkbox(
                              //               value: rememberMe,
                              //               onChanged: (value) {
                              //                 setState(() {
                              //                   rememberMe = value!;
                              //                 });
                              //               },
                              //             ),
                              //             Text("Remember Me")
                              //           ],
                              //         );
                              //       },
                              //     ),
                              //   ],
                              // ),
                              const SizedBox(height: 30),
                              Row(

                                mainAxisAlignment: MainAxisAlignment
                                    .spaceEvenly,

                                children: [

                                  Expanded(
                                    child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.blue,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius
                                                  .circular(30),
                                              side: BorderSide(
                                                color: Colors.white,
                                              ),
                                            )
                                        ),

                                        onPressed: () {
                                          showDialog(
                                            context: context,
                                            builder: (context) =>
                                            const PostItemDialog(type: 'Lost'),
                                          );
                                        },
                                        child: Text(
                                          'Login',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),

                                        )
                                    ),
                                  ),

                                  const SizedBox(width: 40),

                                  Expanded(
                                    child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.blue,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius
                                                  .circular(30),
                                              side: BorderSide(
                                                color: Colors.white,
                                              ),
                                            )
                                        ),

                                        onPressed: () {
                                          showDialog(
                                            context: context,
                                            builder: (context) =>
                                            const PostItemDialog(type: 'Found'),
                                          );
                                        },
                                        child: Text(
                                          'Sign In',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),

                                        )
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              Center(
                                child: TextButton(
                                  onPressed: () {
                                    print('Forgot Password');
                                  },
                                  child: Text(
                                      'Forgot Password'
                                  ),

                                ),
                              )
                            ]
                        ),
                      ),
                    ),
                  ),

                ),
              );
            },
              )
    ),
      );
  }
}