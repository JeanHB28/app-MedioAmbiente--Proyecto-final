import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/api_provider.dart';
import '../models/video_model.dart';
import '../widgets/custom_elevated_button.dart';
import '../widgets/youtube_video_player.dart';
import '../widgets/app_drawer.dart';
import '../config/app_config.dart';
import 'video_detail_screen.dart';

class VideosScreen extends StatefulWidget {
  const VideosScreen({super.key});

  @override
  State<VideosScreen> createState() => _VideosScreenState();
}

class _VideosScreenState extends State<VideosScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _searchQuery = '';

  final List<Map<String, dynamic>> _categories = [
    {
      'name': 'Reciclaje',
      'icon': Icons.recycling,
      'color': Colors.green,
      'description': 'Aprende técnicas de reciclaje y reutilización',
    },
    {
      'name': 'Conservación',
      'icon': Icons.nature,
      'color': Colors.blue,
      'description': 'Protección de ecosistemas y biodiversidad',
    },
    {
      'name': 'Cambio Climático',
      'icon': Icons.thermostat,
      'color': Colors.orange,
      'description': 'Entendiendo el cambio climático global',
    },
    {
      'name': 'Biodiversidad',
      'icon': Icons.pets,
      'color': Colors.purple,
      'description': 'La riqueza de especies en nuestro planeta',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _categories.length, vsync: this);

    // Load videos for all categories after build is complete
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final apiProvider = Provider.of<ApiProvider>(context, listen: false);
      apiProvider.loadVideosReciclaje();
      apiProvider.loadVideosConservacion();
      apiProvider.loadVideosCambioClimatico();
      apiProvider.loadVideosBiodiversidad();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Videos Educativos'),
        backgroundColor: Color(AppConfig.appColors['primary']!),
        foregroundColor: Colors.white,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight + 60),
          child: Column(
            children: [
              // Search bar
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Buscar videos...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value.toLowerCase();
                    });
                  },
                ),
              ),
              // Tab bar
              TabBar(
                controller: _tabController,
                isScrollable: true,
                tabs: _categories.map((category) {
                  return Tab(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(category['icon'], color: category['color']),
                        const SizedBox(width: 8),
                        Text(category['name']),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
      drawer: const AppDrawer(),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildVideoCategory('Reciclaje'),
          _buildVideoCategory('Conservación'),
          _buildVideoCategory('Cambio Climático'),
          _buildVideoCategory('Biodiversidad'),
        ],
      ),
    );
  }

  Widget _buildVideoCategory(String category) {
    return Consumer<ApiProvider>(
      builder: (context, apiProvider, child) {
        List<VideoModel> videos = [];
        
        switch (category) {
          case 'Reciclaje':
            videos = apiProvider.videosReciclaje;
            break;
          case 'Conservación':
            videos = apiProvider.videosConservacion;
            break;
          case 'Cambio Climático':
            videos = apiProvider.videosCambioClimatico;
            break;
          case 'Biodiversidad':
            videos = apiProvider.videosBiodiversidad;
            break;
        }

        // Filter videos based on search query
        if (_searchQuery.isNotEmpty) {
          videos = videos.where((video) {
            return video.titulo.toLowerCase().contains(_searchQuery) ||
                   video.descripcion.toLowerCase().contains(_searchQuery);
          }).toList();
        }

        if (apiProvider.isLoading && videos.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text('Cargando videos...'),
              ],
            ),
          );
        }

        if (videos.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.video_library_outlined,
                  size: 80,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 16),
                Text(
                  _searchQuery.isNotEmpty 
                      ? 'No se encontraron videos para "$_searchQuery"'
                      : 'No hay videos disponibles para $category',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () => _refreshCategory(category),
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: videos.length,
            itemBuilder: (context, index) {
              final video = videos[index];
              return _buildVideoCard(video);
            },
          ),
        );
      },
    );
  }

  Widget _buildVideoCard(VideoModel video) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // YouTube Video Player integrado
          YouTubeVideoPlayer(
            video: video,
            showFullControls: false,
          ),
          
          // Información del video
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Video title
                Text(
                  video.titulo,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                
                // Video description
                Text(
                  video.descripcion,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[700],
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),
                
                // Video metadata
                Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 16,
                      color: Colors.grey[600],
                    ),
                    const SizedBox(width: 4),
                    Text(
                      video.duracionFormateada,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _getCategoryColor(video.categoria).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _getCategoryColor(video.categoria),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        video.categoria.toUpperCase(),
                        style: TextStyle(
                          fontSize: 12,
                          color: _getCategoryColor(video.categoria),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                
                // Action button
                SizedBox(
                  width: double.infinity,
                  child: CustomElevatedButton(
                    onPressed: () => _openVideoDetail(video),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.fullscreen),
                        SizedBox(width: 8),
                        Text('Ver en Pantalla Completa'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }





  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'reciclaje':
        return Colors.green;
      case 'conservacion':
        return Colors.blue;
      case 'cambio_climatico':
        return Colors.orange;
      case 'biodiversidad':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  void _openVideoDetail(VideoModel video) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => VideoDetailScreen(video: video),
      ),
    );
  }

  Future<void> _refreshCategory(String category) async {
    final apiProvider = Provider.of<ApiProvider>(context, listen: false);
    
    switch (category) {
      case 'Reciclaje':
        await apiProvider.loadVideosReciclaje();
        break;
      case 'Conservación':
        await apiProvider.loadVideosConservacion();
        break;
      case 'Cambio Climático':
        await apiProvider.loadVideosCambioClimatico();
        break;
      case 'Biodiversidad':
        await apiProvider.loadVideosBiodiversidad();
        break;
    }
  }


}