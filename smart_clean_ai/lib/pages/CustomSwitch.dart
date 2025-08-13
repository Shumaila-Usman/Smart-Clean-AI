import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomSwitch extends StatefulWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const CustomSwitch({required this.value, required this.onChanged, super.key});

  @override
  _CustomSwitchState createState() => _CustomSwitchState();
}

class _CustomSwitchState extends State<CustomSwitch> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    // Base on 375px wide screen
    double trackWidth = screenWidth * (43.71 / 375); // ~43.71px
    double trackHeight = screenWidth * (21.86 / 375); // ~21.86px
    double thumbSize = screenWidth * (16.81 / 375);   // ~16.81px
    double thumbTop = screenWidth * (1.16 / 375);
    bool isSwitchOn = true; // Make sure this is in your State class
    double thumbLeft = widget.value
        ? screenWidth * (23.01 / 375)
        : screenWidth * (4.0 / 375); // adjust for OFF state

    return GestureDetector(
      onTap: () => widget.onChanged(!widget.value),
      child: Container(
        width: trackWidth,
        height: trackHeight,
        decoration: BoxDecoration(
          color: widget.value ? Color(0xFF4F83E9) : Color(0xFFF2F2F2),
          borderRadius: BorderRadius.circular(screenWidth * (683 / 375)),
        ),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: Duration(milliseconds: 200),
              top: thumbTop,
              left: thumbLeft,
              child: Container(
                width: thumbSize,
                height: thumbSize,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(thumbSize / 2),
                  border: Border.all(
                    color: Colors.black,
                    width: screenWidth * (0.34 / 375), // ~0.34px border
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
