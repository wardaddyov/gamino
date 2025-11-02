import 'package:flutter/material.dart';

class FadingExpandableTextContainer extends StatefulWidget {
  final String title;
  final String text;

  const FadingExpandableTextContainer({
    Key? key,
    required this.title,
    required this.text,
  }) : super(key: key);

  @override
  _FadingExpandableTextContainerState createState() =>
      _FadingExpandableTextContainerState();
}

class _FadingExpandableTextContainerState
    extends State<FadingExpandableTextContainer> {
  bool _isExpanded = false;
  bool _showFade = false;

  // Define the heights for collapsed and expanded states
  final double _collapsedHeight = 150.0;
  final double _expandedHeight = 205.0;

  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();

    // Add listener to monitor scroll position
    _scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    if (!_scrollController.hasClients) return;

    // Check if we've reached the bottom
    if (_scrollController.offset >=
            _scrollController.position.maxScrollExtent &&
        !_scrollController.position.outOfRange) {
      if (_showFade) {
        setState(() {
          _showFade = false;
        });
      }
    } else {
      if (!_showFade) {
        setState(() {
          _showFade = true;
        });
      }
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  // Function to check if text overflows in collapsed state
  bool _textOverflows(BuildContext context) {
    final TextPainter textPainter = TextPainter(
      text: TextSpan(
        text: widget.text,
        style: DefaultTextStyle.of(context)
            .style
            .copyWith(color: Colors.white, fontSize: 16.0),
      ),
      maxLines: 3,
      textDirection: TextDirection.rtl,
      ellipsis: '...',
    )..layout(
        maxWidth:
            MediaQuery.of(context).size.width - 32); // considering padding

    return textPainter.didExceedMaxLines;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Determine if content overflows in collapsed state
        bool hasOverflow = !_isExpanded && _textOverflows(context);

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300), // Smooth animation
          height: _isExpanded ? _expandedHeight : _collapsedHeight,
          padding: const EdgeInsets.fromLTRB(35.0, 0, 35, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // Align to top-right
            children: [
              // Title Text
              Text(
                widget.title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 8.0), // Spacing between title and content

              // Expanded area for the text
              Expanded(
                child: Stack(
                  children: [
                    // Conditionally render scrollable or limited text
                    _isExpanded
                        ? SingleChildScrollView(
                            controller: _scrollController,
                            child: Text(
                              widget.text,
                              style: const TextStyle(
                                  color: Color(0xff676767), fontSize: 16.0),
                              textAlign: TextAlign.justify,
                            ),
                          )
                        : Text(
                            widget.text,
                            style: const TextStyle(
                                color: Color(0xff676767), fontSize: 16.0),
                            maxLines: 3, // Limit number of lines
                            overflow: TextOverflow.fade, // Fade overflow
                            textAlign: TextAlign.justify,
                          ),

                    // Gradient fade effect
                    // Show fade only if:
                    // - In collapsed state and content overflows
                    // - In expanded state and _showFade is true
                    if ((!_isExpanded && hasOverflow) ||
                        (_isExpanded && _showFade))
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        height: 30, // Height of the fade effect
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xffE1E8EA),
                                Colors.white.withOpacity(0.0),
                              ],
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              // Underlined TextButton to toggle expansion
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      _isExpanded = !_isExpanded; // Toggle state
                      // Reset _showFade based on new state
                      _showFade = _isExpanded;
                    });

                    if (_isExpanded) {
                      // Delay to ensure the scroll view has built
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        if (_scrollController.hasClients) {
                          // Check if content is scrollable
                          if (_scrollController.position.maxScrollExtent > 0) {
                            setState(() {
                              _showFade = true;
                            });
                          } else {
                            setState(() {
                              _showFade = false;
                            });
                          }
                        }
                      });
                    } else {
                      // When collapsing, ensure fade is shown if there's overflow
                      setState(() {
                        _showFade = hasOverflow;
                      });
                    }
                  },
                  child: Text(
                    _isExpanded
                        ? 'کمتر'
                        : 'بیشتر+', // "Less" or "More" in Persian
                    style: const TextStyle(
                      color: Color(0xff0183FF), // Ensure button is visible
                      fontSize: 16.0,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
