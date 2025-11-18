import 'package:flutter/material.dart';

import '../utility/extensions.dart';

class Loading extends StatelessWidget {
  const Loading({super.key, this.useScaffold = false});

  final bool useScaffold;

  @override
  Widget build(BuildContext context) {
    return useScaffold
        ? Scaffold(
            body: Center(
              child: CircularProgressIndicator.adaptive(
                valueColor: AlwaysStoppedAnimation(context.cs.primary),
                strokeWidth: 5,
              ),
            ),
          )
        : Center(
            child: CircularProgressIndicator.adaptive(
              valueColor: AlwaysStoppedAnimation(context.cs.primary),
              strokeWidth: 5,
            ),
          );
  }
}
