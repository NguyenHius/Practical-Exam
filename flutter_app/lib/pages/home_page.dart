import 'package:flutter/material.dart';

import '../models/place.dart';
import '../services/place_api.dart';
import '../widgets/place_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PlaceApi _placeApi = PlaceApi();
  final TextEditingController _searchController = TextEditingController();

  List<Place> _places = [];
  final Set<int> _favouriteIds = {};
  bool _isLoading = true;
  String? _errorMessage;
  String _selectedCategory = 'All';
  int _selectedNavigationIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadPlaces();
  }

  @override
  void dispose() {
    _placeApi.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadPlaces() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final places = await _placeApi.getAllPlace();
      if (!mounted) return;
      setState(() {
        _places = places;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _errorMessage = error.toString();
        _isLoading = false;
      });
    }
  }

  List<Place> get _visiblePlaces {
    final query = _searchController.text.trim().toLowerCase();
    return _places.where((place) {
      final matchesSearch = query.isEmpty ||
          place.name.toLowerCase().contains(query) ||
          place.country.toLowerCase().contains(query);
      return matchesSearch;
    }).toList();
  }

  void _toggleFavourite(int placeId) {
    setState(() {
      if (!_favouriteIds.add(placeId)) {
        _favouriteIds.remove(placeId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: RefreshIndicator(
                onRefresh: _loadPlaces,
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(child: _buildHeader()),
                    SliverToBoxAdapter(child: _buildSearchField()),
                    SliverToBoxAdapter(child: _buildCategories()),
                    SliverToBoxAdapter(child: _buildPopularHeading()),
                    _buildDestinationContent(),
                    const SliverToBoxAdapter(child: SizedBox(height: 20)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(22, 25, 22, 58),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF8060E5), Color(0xFF6849CC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Hi Guy!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 13),
          Text(
            'Where are you going next?',
            style: TextStyle(color: Colors.white70, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return Transform.translate(
      offset: const Offset(0, -25),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Material(
          elevation: 3,
          shadowColor: Colors.black12,
          borderRadius: BorderRadius.circular(13),
          child: TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Search your destination',
              hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
              prefixIcon: const Icon(Icons.search, size: 20),
              suffixIcon: _searchController.text.isEmpty
                  ? null
                  : IconButton(
                      onPressed: () {
                        _searchController.clear();
                        setState(() {});
                      },
                      icon: const Icon(Icons.close, size: 18),
                    ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 13),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(13),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategories() {
    const categories = [
      ('Hotels', Icons.hotel, Color(0xFFFFE7DC), Color(0xFFE99A70)),
      ('Flights', Icons.flight, Color(0xFFFFE2E7), Color(0xFFE78BA0)),
      ('All', Icons.explore, Color(0xFFDDF5F1), Color(0xFF66B9AA)),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Row(
        children: categories.map((category) {
          final isSelected = _selectedCategory == category.$1;
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => setState(() => _selectedCategory = category.$1),
                child: Container(
                  height: 75,
                  decoration: BoxDecoration(
                    color: category.$3,
                    borderRadius: BorderRadius.circular(12),
                    border: isSelected
                        ? Border.all(color: const Color(0xFF7656D8), width: 1.5)
                        : null,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(category.$2, color: category.$4, size: 23),
                      const SizedBox(height: 5),
                      Text(
                        category.$1,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPopularHeading() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Popular Destinations',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Text(
            'See all',
            style: TextStyle(
              color: Color(0xFF7656D8),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDestinationContent() {
    if (_isLoading) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (_errorMessage != null) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.cloud_off, size: 42, color: Colors.grey),
                const SizedBox(height: 10),
                const Text(
                  'Could not load destinations',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Text(
                  _errorMessage!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _loadPlaces,
                  child: const Text('Try again'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final places = _visiblePlaces;
    if (places.isEmpty) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(child: Text('No destinations found.')),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final place = places[index];
            return PlaceCard(
              place: place,
              isFavourite: _favouriteIds.contains(place.id),
              onFavouritePressed: () => _toggleFavourite(place.id),
            );
          },
          childCount: places.length,
        ),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.91,
        ),
      ),
    );
  }

  Widget _buildBottomNavigation() {
    const items = [
      (Icons.home_rounded, 'HOME'),
      (Icons.search_rounded, 'SEARCH'),
      (Icons.bookmark_border_rounded, 'SAVED'),
      (Icons.person_outline_rounded, 'PROFILE'),
    ];

    return BottomNavigationBar(
      currentIndex: _selectedNavigationIndex,
      onTap: (index) => setState(() => _selectedNavigationIndex = index),
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: const Color(0xFF7656D8),
      unselectedItemColor: const Color(0xFFB9B5C5),
      selectedFontSize: 10,
      unselectedFontSize: 10,
      items: items
          .map(
            (item) => BottomNavigationBarItem(
              icon: Icon(item.$1),
              label: item.$2,
            ),
          )
          .toList(),
    );
  }
}
