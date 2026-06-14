import 'package:flutter/material.dart';
import '../../data/models/plant_model.dart';
import 'package:green_dr/logic/services/wikipedia_service.dart';
import 'details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  // Service layer responsible for fetching data from Wikipedia API
  final WikipediaService _wikipediaService = WikipediaService();

  List<PlantModel> _foundPlants = [];   // Holds the list of search results (UI state)

  bool _isLoading = false;
  final TextEditingController _searchController = TextEditingController();

  /*
   * Asynchronous Business Logic Worker.
   * Dispatches keywords to remote external REST endpoints and forces
   * localized state tree updates via mutation barriers.
   */
  void _runWikipediaSearch(String enteredKeyword) async {
    if (enteredKeyword.trim().isEmpty) {
      setState(() {
        _foundPlants = [];
        _isLoading = false;
      });
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Fetch data from external API (Wikipedia)
    final results = await _wikipediaService.searchPlantsFromWikipedia(enteredKeyword.trim());

    setState(() {
      _foundPlants = results;
      _isLoading = false;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('', style: TextStyle(fontWeight: FontWeight.bold)),
        foregroundColor: const Color(0xFF2D6A4F),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            const SizedBox(height: 10),
            /*
             * Elevated Material Input Decorator.
             * Encapsulates physical input fields with specialized hardware submit listener bridges.
             */
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: TextField(
                controller: _searchController,
                onSubmitted: _runWikipediaSearch, // Trigger search on keyboard submit
                decoration: InputDecoration(
                  labelText: 'Search to find your plant...',
                  labelStyle: const TextStyle(color: Colors.grey),
                  floatingLabelStyle: const TextStyle(color: Color(0xFF2D6A4F)),
                  prefixIcon: const Icon(Icons.language, color: Color(0xFF2D6A4F)),
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_searchController.text.isNotEmpty)
                        IconButton(
                          icon: const Icon(Icons.clear, color: Colors.grey),
                          onPressed: () {
                            _searchController.clear();
                            _runWikipediaSearch('');
                          },
                        ),
                      IconButton(
                        icon: const Icon(Icons.search, color: Color(0xFF2D6A4F)),
                        onPressed: () => _runWikipediaSearch(_searchController.text),
                      ),
                    ],
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                ),
              ),
            ),
            const SizedBox(height: 25),

            /*
             * Main UI State Evaluation Router.
             * Evaluates multi-tiered conditions dynamically to balance Loading indicators,
             * Empty state fallbacks, or structural list collections.
             */
            Expanded(
              child: _isLoading
                  ? const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF2D6A4F)),
                ),
              )
                  : _searchController.text.isEmpty
                  ? _buildEmptyState("Type a plant name and press search to query Wikipedia...")
                  : _foundPlants.isEmpty
                  ? _buildEmptyState("No results found on Wikipedia. Try another keyword.")
                  : ListView.builder(
                itemCount: _foundPlants.length,
                physics: const BouncingScrollPhysics(),
                itemBuilder: (context, index) {
                  final plant = _foundPlants[index];
                  return _buildSearchCard(plant);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /*
   * Isolated Exception Presentation Component.
   * Prevents layout collapse across empty indexes by loading static context indicators.
   */
  Widget _buildEmptyState(String message) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.public, size: 70, color: const Color(0xFF2D6A4F).withValues(alpha: 0.2)),
        const SizedBox(height: 15),
        Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.grey, fontSize: 15, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  /*
   * Complex Relational Item Card Constructor.
   * Binds unstructured metadata structures parsed over network streams into fixed safe layouts.
   */
  Widget _buildSearchCard(PlantModel plant) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: 60,
            height: 60,
            color: Colors.green[50],
            child: Image.network(
              plant.imagePath,
              fit: BoxFit.cover,
              errorBuilder: (c, e, s) => const Icon(Icons.eco, color: Color(0xFF2D6A4F)),
            ),
          ),
        ),
        /// Plant title (single line overflow-safe)
        title: Text(
          plant.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1B4332)),
        ),
        /// Short description preview (max 2 lines)
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Text(
            plant.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Color(0xFF2D6A4F)),
        /*
         * Linear Segue Route Injection.
         * Appends explicit navigation transactions onto the operational global stack memory array.
         */
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailsScreen(plant: plant),
            ),
          );
        },
      ),
    );
  }
}