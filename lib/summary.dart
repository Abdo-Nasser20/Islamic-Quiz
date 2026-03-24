import 'package:flutter/material.dart';

class Summary extends StatelessWidget {
 const Summary(this.Summarydata, {super.key});
  final List<Map<String, Object>> Summarydata;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400,
      child: SingleChildScrollView(
        child: Column(
          children: Summarydata.map(
            (e) => Row(children: [
              const SizedBox(
                width: 10,
              ),
              CircleAvatar(
                radius: 17,
                backgroundColor: e['YourAnswer'] == e['CorrectAnswer']
                    ? Colors.green[400]
                    : Colors.red[300],
                child: Text(
                  ((e['Question_index'] as int) + 1).toString(),
                  style: const TextStyle(color: Colors.white, fontSize: 20),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(
                width: 30,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      e['The_Question'].toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.start,
                      overflow: TextOverflow.clip,
                    ),
                    Text(
                      e['YourAnswer'].toString(),
                      style: const TextStyle(color: Colors.white, fontSize: 20),
                      textAlign: TextAlign.start,
                    ),
                    Text(
                      e['CorrectAnswer'].toString(),
                      style: const TextStyle(
                          color: Color.fromARGB(255, 5, 199, 224), fontSize: 20),
                      textAlign: TextAlign.start,
                    ),
                    const SizedBox(
                      height: 15,
                    )
                  ],
                ),
              )
            ]),
          ).toList(),
        ),
      ),
    );
  }
}
