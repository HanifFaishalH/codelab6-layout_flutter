import 'dart:io';
import 'package:flutter/material.dart';
import 'package:nama_proyek/widgets/filter_selector.dart';

@immutable
class PhotoFilterCarousel extends StatefulWidget {
  final File imageFile;

  const PhotoFilterCarousel({super.key, required this.imageFile});

  @override
  State<PhotoFilterCarousel> createState() => _PhotoFilterCarouselState();
}

class _PhotoFilterCarouselState extends State<PhotoFilterCarousel> {
  final _filters = [
    Colors.transparent,
    Colors.brown,
    Colors.grey,
    Colors.orangeAccent,
    Colors.pinkAccent,
    Colors.blueAccent,
  ];

  final _filterColor = ValueNotifier<Color>(Colors.transparent);

  void _onFilterChanged(Color value) {
    _filterColor.value = value;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text('Pilih Filter')),
      body: Stack(
        children: [
          Positioned.fill(child: _buildPhotoWithFilter()),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _buildFilterSelector(),
          ),
        ],
      ),
    );
  }

  Widget _buildPhotoWithFilter() {
    return ValueListenableBuilder(
      valueListenable: _filterColor,
      builder: (context, color, child) {
        return ColorFiltered(
          colorFilter:
          ColorFilter.mode(color.withOpacity(0.5), BlendMode.color),
          child: Image.file(
            widget.imageFile,
            fit: BoxFit.cover,
          ),
        );
      },
    );
  }

  Widget _buildFilterSelector() {
    return FilterSelector(
      filters: _filters,
      onFilterChanged: _onFilterChanged,
    );
  }
}
