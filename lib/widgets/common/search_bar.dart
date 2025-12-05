import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:orderease/theme/app_theme.dart';

class SearchBar extends StatefulWidget {
  final Function(String) onSearch;
  final String placeholder;

  const SearchBar({
    super.key,
    required this.onSearch,
    this.placeholder = 'Search for items...',
  });

  @override
  State<SearchBar> createState() => _SearchBarState();
}

class _SearchBarState extends State<SearchBar> {
  final TextEditingController _controller = TextEditingController();
  bool _isFocused = false;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _handleClear() {
    _controller.clear();
    widget.onSearch('');
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: AppTheme.neumorphicInputDecoration(
        isFocused: _isFocused,
        borderRadius: 30,
      ),
      child: Row(
        children: [
          Icon(
            LucideIcons.search,
            color: AppTheme.primary.withValues(alpha: 0.6),
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              onChanged: (value) {
                widget.onSearch(value);
                setState(() {});
              },
              style: AppTheme.textStyle,
              decoration: InputDecoration(
                hintText: widget.placeholder,
                hintStyle: AppTheme.textStyle.copyWith(color: Colors.grey),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
          if (_controller.text.isNotEmpty)
            GestureDetector(
              onTap: _handleClear,
              child: Icon(
                LucideIcons.x,
                color: AppTheme.primary.withValues(alpha: 0.6),
                size: 20,
              ),
            ),
        ],
      ),
    );
  }
}
