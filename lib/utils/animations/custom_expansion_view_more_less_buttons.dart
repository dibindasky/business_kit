import 'package:flutter/material.dart';

class ExpandableViewMoreViewLessContainer extends StatefulWidget {
  final Widget child;
  final double collapsedHeight;
  final String viewMoreText;
  final String viewLessText;
  final TextStyle? buttonTextStyle;
  final Color? buttonColor;

  const ExpandableViewMoreViewLessContainer({
    Key? key,
    required this.child,
    this.collapsedHeight = 200, // Default collapsed height
    this.viewMoreText = 'View More',
    this.viewLessText = 'View Less',
    this.buttonTextStyle,
    this.buttonColor,
  }) : super(key: key);

  @override
  State<ExpandableViewMoreViewLessContainer> createState() =>
      _ExpandableViewMoreViewLessContainerState();
}

class _ExpandableViewMoreViewLessContainerState
    extends State<ExpandableViewMoreViewLessContainer> {
  bool isExpanded = false;
  final GlobalKey _contentKey = GlobalKey();
  double? contentHeight;
  bool get shouldShowButton => contentHeight != null && contentHeight! > widget.collapsedHeight;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _measureContentHeight();
    });
  }

  @override
  void didUpdateWidget(ExpandableViewMoreViewLessContainer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.child != widget.child) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _measureContentHeight();
      });
    }
  }

  void _measureContentHeight() {
    final RenderBox? contentBox =
        _contentKey.currentContext?.findRenderObject() as RenderBox?;
    if (contentBox != null) {
      setState(() {
        contentHeight = contentBox.size.height;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Use actual content height or the collapsed height whichever is smaller when not expanded
        final double displayHeight = contentHeight == null 
            ? constraints.maxHeight
            : !shouldShowButton 
                ? contentHeight! // If content is short, use its actual height
                : isExpanded 
                    ? contentHeight! // When expanded, use full content height
                    : widget.collapsedHeight; // When collapsed, use collapsed height

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Hidden widget for measurement
            Offstage(
              offstage: contentHeight != null,
              child: Container(
                key: _contentKey,
                child: widget.child,
              ),
            ),
            
            // The actual visible content
            if (contentHeight != null)
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                height: displayHeight,
                clipBehavior: Clip.antiAlias,
                decoration: const BoxDecoration(),
                child: SingleChildScrollView(
                  physics: const NeverScrollableScrollPhysics(),
                  child: widget.child,
                ),
              ),
            
            // Show button only if needed
            if (shouldShowButton) ...[
              const SizedBox(height: 8),
              _buildExpandButton(context),
            ],
          ],
        );
      },
    );
  }

  Widget _buildExpandButton(BuildContext context) {
    final defaultStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: widget.buttonColor ?? Theme.of(context).primaryColor,
          fontWeight: FontWeight.w500,
        );

    return InkWell(
      onTap: () {
        setState(() {
          isExpanded = !isExpanded;
        });
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            isExpanded ? widget.viewLessText : widget.viewMoreText,
            style: widget.buttonTextStyle ?? defaultStyle,
          ),
          const SizedBox(width: 4),
          Icon(
            isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
            size: 18,
            color: widget.buttonColor ?? Theme.of(context).primaryColor,
          ),
        ],
      ),
    );
  }
}