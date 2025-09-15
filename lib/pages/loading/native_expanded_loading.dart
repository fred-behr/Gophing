import 'package:flutter/material.dart';

import 'native_static_loading.dart';

class NativeExpandedLoading extends StatelessWidget {
  final double size;
  const NativeExpandedLoading({
    super.key,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height - (MediaQuery.of(context).padding.top + MediaQuery.of(context).padding.bottom),
      child: Center(child: NativeStaticLoading(size: size)),
    );
  }
}
