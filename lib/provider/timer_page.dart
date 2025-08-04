import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'timer_provider.dart';

class TimerPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final timer = Provider.of<TimerProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Timer')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('${timer.seconds} seconds', style: TextStyle(fontSize: 40)),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: timer.startTimer,
                  child: Text('Start'),
                ),
                SizedBox(width: 10),
                ElevatedButton(onPressed: timer.stopTimer, child: Text('Stop')),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: timer.resetTimer,
                  child: Text('Reset'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
