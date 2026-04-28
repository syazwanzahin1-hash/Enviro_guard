import 'package:flutter/material.dart';

class IntegrityPage extends StatefulWidget {
  IntegrityPage({super.key});

  @override
  State<IntegrityPage> createState() => _IntegrityPageState();
}

class _IntegrityPageState extends State<IntegrityPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Academic Integrity', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.teal,
        ),
        body: Center(
            child: SingleChildScrollView(
                child: Column(
                    children: [
                      SizedBox(height: 20),

                      Text(
                        'ACADEMIC INTEGRITY COMPLIANCE',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal
                        ),
                      ),

                      SizedBox(height: 20),

                      Container(
                          color: Colors.teal[50],
                          width: 350,
                          child: Padding(
                            padding: EdgeInsets.all(12.0),
                            child: Text(
                              '1. This assessment should be the sole effort of the student submitting the work.\n\n'
                                  '2. Wholesale copying the code of an entire project or any major feature from ANY resource is NOT ALLOWED at all.\n\n'
                                  '3. Any sharing of ideas or code will be considered a violation of academic integrity and will result in zero (0) mark for the assessment.\n\n'
                                  '4. Proper citation of reference(s), borrowed intellectual property and plagiarism declaration should be made in a special allocated mobile app page called "Academic Integrity".\n\n'
                                  '5. Students shall avoid from practicing any copyright infringement at all cost.',
                              textAlign: TextAlign.start,
                            ),
                          )
                      ),

                      SizedBox(height: 40),

                      Text(
                        'SUBMISSION GUIDE',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal
                        ),
                      ),

                      SizedBox(height: 20),

                      Container(
                          color: Colors.teal[50],
                          width: 350,
                          child: Padding(
                            padding: EdgeInsets.all(12.0),
                            child: Text(
                              '1. Please save your mobile app project folder in a new empty folder, then rename the folder as "Project_YourCompleteName" (i.e: Project_NurAkmal).\n\n'
                                  '2. Submit the following through a form provided by your instructor:\n'
                                  '- Mobile app project folder in GitHub repository URL link\n'
                                  '- YouTube URL link of mobile app comprehensive demonstration video\n'
                                  '- Deployed web app URL link (if applicable)\n'
                                  '- Mobile app .apk file (if applicable)\n'
                                  '- Hardware .ino programming file (if applicable)',
                              textAlign: TextAlign.start,
                            ),
                          )
                      ),

                      SizedBox(height: 40),
                    ]
                )
            )
        )
    );
  }
}