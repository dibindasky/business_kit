import 'package:flutter/material.dart';

class OverflowMarqueeText extends StatefulWidget {
  final String text;
  final TextStyle? style;
  final double spaceSize;
  final int milliseconds;

  const OverflowMarqueeText({
    Key? key,
    required this.text,
    this.style,
    this.spaceSize = 50,
    this.milliseconds = 500,
  }) : super(key: key);

  @override
  State<OverflowMarqueeText> createState() => _OverflowMarqueeTextState();
}

class _OverflowMarqueeTextState extends State<OverflowMarqueeText>
    with SingleTickerProviderStateMixin {
  late ScrollController _scrollController;
  late AnimationController _animationController;
  bool _isOverflowing = false;
  final GlobalKey _textKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10), // Slower scrolling
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkForOverflow();
    });
  }

  void _checkForOverflow() {
    final RenderBox? renderBox =
        _textKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox != null) {
      final BoxConstraints constraints = renderBox.constraints;
      final textPainter = TextPainter(
        text: TextSpan(text: widget.text, style: widget.style),
        maxLines: 1,
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: double.infinity);

      setState(() {
        _isOverflowing = textPainter.width > constraints.maxWidth;
      });

      if (_isOverflowing) {
        Future.delayed(Duration(milliseconds: widget.milliseconds), () {
          if (mounted) _startAnimation();
        });
      }
    }
  }

  void _startAnimation() {
    if (!_scrollController.hasClients) return; // Prevent errors

    _animationController.repeat();
    _animationController.addListener(() {
      if (_scrollController.hasClients) {
        final maxScroll = _scrollController.position.maxScrollExtent;
        final currentScroll = _animationController.value * maxScroll;

        _scrollController.animateTo(
          currentScroll,
          duration: Duration(milliseconds: widget.milliseconds), // Smooth scrolling
          curve: Curves.linear,
        );
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      key: _textKey,
      child: _isOverflowing
          ? SingleChildScrollView(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              physics: const NeverScrollableScrollPhysics(),
              child: Row(
                children: [
                  Text(widget.text, style: widget.style),
                  SizedBox(width: widget.spaceSize),
                  Text(widget.text, style: widget.style),
                ],
              ),
            )
          : Text(
              widget.text,
              style: widget.style,
              overflow: TextOverflow.ellipsis,
            ),
    );
  }
}
