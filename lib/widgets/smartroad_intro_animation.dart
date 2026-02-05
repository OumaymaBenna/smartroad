import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:video_player/video_player.dart';
import '../pages/login_screen.dart';

/// Widget d'animation d'introduction SmartRoad
/// Présente le problème des routes dégradées en Tunisie et la solution basée sur IA
/// Durée totale: 10-15 secondes

// ============================================
// PALETTE DE COULEURS SMARTROAD
// ============================================
class SmartRoadColors {
  // Couleurs principales
  static const Color blueDark = Color(0xFF0A2540); // Confiance & Technologie
  static const Color blueLight = Color(0xFF1E88E5); // Données & IA
  
  // Couleurs de statut (routes & alertes)
  static const Color greenSafe = Color(0xFF2ECC71); // Route sûre
  static const Color orangeRisk = Color(0xFFF39C12); // Route à risque
  static const Color yellowBright = Color(0xFFFFD700); // Jaune clair et brillant
  static const Color redDanger = Color(0xFFE74C3C); // Route dangereuse / alerte
  
  // Couleurs neutres (UI)
  static const Color white = Color(0xFFFFFFFF);
  static const Color grayLight = Color(0xFFF4F6F8); // Fonds
  static const Color grayDark = Color(0xFF2C2C2C); // Texte
  
  // Dark Mode (pour fonds sombres)
  static const Color darkBg = Color(0xFF0F172A); // Fond principal
  static const Color darkCard = Color(0xFF1E293B); // Cartes / panels
}
class SmartRoadIntroAnimation extends StatefulWidget {
  final bool lowPerformanceMode;
  
  const SmartRoadIntroAnimation({
    super.key,
    this.lowPerformanceMode = true, // Par défaut activé pour éviter les problèmes
  });

  @override
  State<SmartRoadIntroAnimation> createState() =>
      _SmartRoadIntroAnimationState();
}

class _SmartRoadIntroAnimationState extends State<SmartRoadIntroAnimation>
    with TickerProviderStateMixin {
  // Contrôleur principal pour la séquence complète
  late AnimationController _mainController;
  
  // Contrôleurs pour chaque scène
  late AnimationController _scene1Controller;
  late AnimationController _scene2Controller;
  late AnimationController _scene3Controller;
  late AnimationController _scene4Controller;
  late AnimationController _scene5Controller;
  late AnimationController _scene6Controller;
  late AnimationController _scene7Controller;
  late AnimationController _scene8Controller;

  // Contrôleur vidéo pour l'intro (affichée avant les scénarios)
  VideoPlayerController? _introVideoController;
  Future<void>? _introVideoInitialization;
  bool _showVideo = true; // Afficher la vidéo en premier
  bool _videoCompleted = false;

  int _currentScene = 0;

  @override
  void initState() {
    super.initState();
    
    // Contrôleur principal (15 secondes)
    _mainController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 15000),
    );

    // Scène 1: Problème (6s - ralenti)
    _scene1Controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 6000),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _scene1Controller.stop();
        }
      });

    // Scène 2: Limites actuelles (5s - ralenti)
    _scene2Controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 5000),
    );

    // Scène 3: Apparition SmartRoad (5s - ralenti)
    _scene3Controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 5000),
    );

    // Scène 4: Intelligence système (6s - ralenti)
    _scene4Controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 6000),
    );

    // Scène 5: Cas réel Jendouba (5s - ralenti)
    _scene5Controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 5000),
    );

    // Scène 6: Acteurs (6s - ralenti)
    _scene6Controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 6000),
    );

    // Scène 7: Résultat (5s - ralenti)
    _scene7Controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 5000),
    );

    // Scène 8: Description de l'app et transition finale (15s - ralentie)
    _scene8Controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 15000),
    );

    // Initialisation de la vidéo d'introduction (affichée avant les scénarios)
    try {
      _introVideoController = VideoPlayerController.asset('android/intro.mp4')
        ..setLooping(true) // Activer la boucle infinie
        ..setVolume(0);

      _introVideoInitialization = _introVideoController!.initialize().then((_) {
        if (!mounted) return;
        setState(() {});
        
        // Activer la boucle infinie pour répéter la vidéo indéfiniment
        _introVideoController!.setLooping(true);
        
        // Jouer la vidéo (elle se répétera automatiquement à l'infini)
        _introVideoController!.play();
      }).catchError((error) {
        // En cas d'erreur, passer directement aux scénarios
        print('Erreur lors du chargement de la vidéo: $error');
        if (mounted) {
          setState(() {
            _showVideo = false;
            _videoCompleted = true;
          });
          _scene1Controller.forward();
        }
      });
    } catch (e) {
      // Si l'initialisation échoue, passer directement aux scénarios
      print('Erreur lors de l\'initialisation de la vidéo: $e');
      _showVideo = false;
      _videoCompleted = true;
    }
  }

  void _goToNextScene() {
    if (_currentScene < 7) {
      setState(() {
        _currentScene++;
      });
      _playCurrentScene();
    }
  }

  void _goToPreviousScene() {
    if (_currentScene > 0) {
      setState(() {
        _currentScene--;
      });
      _playCurrentScene();
    }
  }

  void _playCurrentScene() {
    // Réinitialiser et jouer l'animation de la scène actuelle
    switch (_currentScene) {
      case 0:
        _scene1Controller.reset();
        _scene1Controller.forward();
        break;
      case 1:
        _scene2Controller.reset();
        _scene2Controller.forward();
        break;
      case 2:
        _scene3Controller.reset();
        _scene3Controller.forward();
        break;
      case 3:
        _scene4Controller.reset();
        _scene4Controller.forward();
        break;
      case 4:
        _scene5Controller.reset();
        _scene5Controller.forward();
        break;
      case 5:
        _scene6Controller.reset();
        _scene6Controller.forward();
        break;
      case 6:
        _scene7Controller.reset();
        _scene7Controller.forward();
        break;
      case 7:
        _scene8Controller.reset();
        _scene8Controller.forward();
        break;
    }
  }

  void _onVideoCompleted() {
    // Cette fonction n'est plus utilisée car la vidéo se répète à l'infini
    // Elle est gardée pour compatibilité mais ne sera jamais appelée automatiquement
  }

  void _skipVideo() {
    // Arrêter la vidéo et passer aux scénarios
    if (_introVideoController != null && _introVideoController!.value.isInitialized) {
      _introVideoController!.pause();
      _introVideoController!.dispose();
      _introVideoController = null;
    }
    
    // Passer aux scénarios
    if (mounted) {
      setState(() {
        _showVideo = false;
        _videoCompleted = true;
      });
      // Démarrer la première scène
      _scene1Controller.forward();
    }
  }

  void _skipToLogin() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const LoginScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  void dispose() {
    _mainController.dispose();
    _scene1Controller.dispose();
    _scene2Controller.dispose();
    _scene3Controller.dispose();
    _scene4Controller.dispose();
    _scene5Controller.dispose();
    _scene6Controller.dispose();
    _scene7Controller.dispose();
    _scene8Controller.dispose();

    _introVideoController?.dispose();
    super.dispose();
  }

  Widget _buildNavigationButtons() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: SmartRoadColors.blueDark,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isSmallScreen = constraints.maxWidth < 360;
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Bouton Précédent
                  if (_currentScene > 0)
                    Flexible(
                      flex: 2,
                      child: ElevatedButton.icon(
                        onPressed: _goToPreviousScene,
                        icon: Icon(
                          FontAwesomeIcons.arrowLeft,
                          size: isSmallScreen ? 14 : 16,
                        ),
                        label: Text(
                          'Précédent',
                          style: TextStyle(
                            fontSize: isSmallScreen ? 12 : 14,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: SmartRoadColors.darkCard,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                            horizontal: isSmallScreen ? 12 : 16,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                      ),
                    )
                  else
                    Flexible(
                      flex: 2,
                      child: SizedBox.shrink(),
                    ),
                  
                  SizedBox(width: isSmallScreen ? 4 : 8),
                  
                  // Indicateur de progression
                  Flexible(
                    flex: 1,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: isSmallScreen ? 8 : 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: SmartRoadColors.darkCard.withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${_currentScene + 1} / 8',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: isSmallScreen ? 11 : 13,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  
                  SizedBox(width: isSmallScreen ? 4 : 8),
                  
                  // Bouton Suivant
                  if (_currentScene < 7)
                    Flexible(
                      flex: 2,
                      child: ElevatedButton.icon(
                        onPressed: _goToNextScene,
                        icon: Icon(
                          FontAwesomeIcons.arrowRight,
                          size: isSmallScreen ? 14 : 16,
                        ),
                        label: Text(
                          'Suivant',
                          style: TextStyle(
                            fontSize: isSmallScreen ? 12 : 14,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: SmartRoadColors.blueLight,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                            horizontal: isSmallScreen ? 12 : 16,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                      ),
                    )
                  else
                    Flexible(
                      flex: 2,
                      child: SizedBox.shrink(),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Fond noir pour laisser voir la vidéo
      body: Stack(
        children: [
          // Afficher soit la vidéo, soit les scénarios
          if (_showVideo)
            _buildVideoScreen()
          else
            // Contenu de la scène actuelle
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              child: _buildCurrentScene(),
            ),
          
          // Boutons de navigation (seulement si pas en mode vidéo)
          if (!_showVideo) _buildNavigationButtons(),
          
          // Bouton Skip (en haut à droite) - Supprimé pendant la vidéo
          if (!_showVideo && _currentScene < 7)
            Positioned(
              top: 50,
              right: 20,
              child: TextButton(
                onPressed: _skipToLogin,
                child: Text(
                  'Passer',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.7),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // Widget pour afficher la vidéo en plein écran
  Widget _buildVideoScreen() {
    return FutureBuilder<void>(
      future: _introVideoInitialization,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done ||
            _introVideoController == null ||
            !_introVideoController!.value.isInitialized) {
          // Afficher un loader pendant le chargement
          return Container(
            color: SmartRoadColors.blueDark,
            child: const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ),
          );
        }

        return GestureDetector(
          onTap: _skipVideo, // Permettre de cliquer sur la vidéo pour passer
          child: SizedBox.expand(
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Vidéo en plein écran (remplit tout l'interface y compris en bas)
                RepaintBoundary(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                    child: SizedBox(
                      width: _introVideoController!.value.size.width,
                      height: _introVideoController!.value.size.height,
                      child: VideoPlayer(_introVideoController!),
                    ),
                  ),
                ),
                
                // Overlay avec le design SmartRoad - Optimisé
                RepaintBoundary(
                  child: _buildVideoOverlay(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Widget pour l'overlay de la vidéo avec le design SmartRoad - Vidéo visible partout
  Widget _buildVideoOverlay() {
    return Container(
      // Pas de gradient, complètement transparent pour voir la vidéo partout
      color: Colors.transparent,
      child: Stack(
        children: [
          // Réseau lumineux en arrière-plan (seulement si pas en mode performance)
          if (!widget.lowPerformanceMode)
            RepaintBoundary(
              child: CustomPaint(
                painter: VideoNetworkPainter(),
                size: Size.infinite,
              ),
            ),
          
          // Contenu principal - Tous les éléments bien visibles
          // Utiliser SafeArea seulement pour le contenu, pas pour cacher la vidéo
          SafeArea(
            minimum: EdgeInsets.zero, // Pas de marge minimale
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(flex: 2),
                
                // Titre SmartRoad avec halo sur le "o"
                _buildSmartRoadTitle(),
                
                const SizedBox(height: 20),
                
                // Sous-titre avec meilleure visibilité
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Prevenir les risques avant d\'arriver',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.8,
                      shadows: [
                        Shadow(
                          color: Colors.black.withValues(alpha: 0.8),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                
                const Spacer(flex: 3),
                
                // Bouton de navigation circulaire
                _buildNavigationButton(),
                
                const SizedBox(height: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Titre Trig-Esalama avec effet de halo sur le "E" - Corrigé pour éviter le débordement
  Widget _buildSmartRoadTitle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Ajuster la taille de la police selon la largeur disponible
          final maxWidth = constraints.maxWidth;
          final fontSize = maxWidth > 400 ? 48.0 : (maxWidth > 350 ? 42.0 : 36.0);
          final letterSpacing = maxWidth > 400 ? 2.0 : 1.5;
          
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  'Trig-',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: fontSize,
                    fontWeight: FontWeight.bold,
                    letterSpacing: letterSpacing,
                    shadows: [
                      Shadow(
                        color: Colors.black.withValues(alpha: 0.8),
                        blurRadius: 12,
                        offset: const Offset(0, 3),
                      ),
                      Shadow(
                        color: Colors.black.withValues(alpha: 0.6),
                        blurRadius: 20,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),
                  overflow: TextOverflow.visible,
                ),
              ),
              // Lettre "E" avec halo lumineux - Plus visible
              Stack(
                alignment: Alignment.center,
                children: [
                  // Halo lumineux externe
                  Container(
                    width: fontSize * 1.15,
                    height: fontSize * 1.15,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: SmartRoadColors.yellowBright.withValues(alpha: 0.9),
                          blurRadius: 25,
                          spreadRadius: 8,
                        ),
                        BoxShadow(
                          color: SmartRoadColors.orangeRisk.withValues(alpha: 0.7),
                          blurRadius: 35,
                          spreadRadius: 15,
                        ),
                      ],
                    ),
                  ),
                  // Halo lumineux interne
                  Container(
                    width: fontSize * 0.96,
                    height: fontSize * 0.96,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: SmartRoadColors.yellowBright.withValues(alpha: 0.6),
                          blurRadius: 15,
                          spreadRadius: 3,
                        ),
                      ],
                    ),
                  ),
                  // Lettre "E"
                  Text(
                    'E',
                    style: TextStyle(
                      color: SmartRoadColors.yellowBright,
                      fontSize: fontSize,
                      fontWeight: FontWeight.bold,
                      letterSpacing: letterSpacing,
                      shadows: [
                        Shadow(
                          color: SmartRoadColors.orangeRisk.withValues(alpha: 0.9),
                          blurRadius: 20,
                          offset: const Offset(0, 0),
                        ),
                        Shadow(
                          color: Colors.black.withValues(alpha: 0.5),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Flexible(
                child: Text(
                  'salama',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: fontSize,
                    fontWeight: FontWeight.bold,
                    letterSpacing: letterSpacing,
                    shadows: [
                      Shadow(
                        color: Colors.black.withValues(alpha: 0.8),
                        blurRadius: 12,
                        offset: const Offset(0, 3),
                      ),
                      Shadow(
                        color: Colors.black.withValues(alpha: 0.6),
                        blurRadius: 20,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),
                  overflow: TextOverflow.visible,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // Bouton de navigation circulaire - Amélioré pour meilleure visibilité
  Widget _buildNavigationButton() {
    return GestureDetector(
      onTap: _skipVideo,
      child: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.5),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
            BoxShadow(
              color: Colors.white.withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: const Icon(
          Icons.arrow_forward,
          color: Colors.black87,
          size: 32,
        ),
      ),
    );
  }

  Widget _buildCurrentScene() {
    switch (_currentScene) {
      case 0:
        return _buildScene1();
      case 1:
        return _buildScene2();
      case 2:
        return _buildScene3();
      case 3:
        return _buildScene4();
      case 4:
        return _buildScene5();
      case 5:
        return _buildScene6();
      case 6:
        return _buildScene7();
      case 7:
        return _buildScene8();
      default:
        return _buildScene1();
    }
  }

  // ============================================
  // SCÈNE 1: PROBLÈME - Routes dégradées (AMÉLIORÉE)
  // ============================================
  Widget _buildScene1() {
    return AnimatedBuilder(
      animation: _scene1Controller,
      builder: (context, child) {
        final progress = _scene1Controller.value;
        
        // Phases d'animation
        final mapAppearProgress = (progress / 0.3).clamp(0.0, 1.0); // 0-30%
        final roadsAppearProgress = ((progress - 0.2) / 0.3).clamp(0.0, 1.0); // 20-50%
        final degradationProgress = ((progress - 0.4) / 0.4).clamp(0.0, 1.0); // 40-80%
        final alertsProgress = ((progress - 0.6) / 0.2).clamp(0.0, 1.0); // 60-80%
        final textProgress = ((progress - 0.7) / 0.3).clamp(0.0, 1.0); // 70-100%
        
        return Container(
          key: const ValueKey('scene1'),
          child: Stack(
            children: [
              // Fond carte satellite avec effet de zoom progressif
              Transform.scale(
                scale: 0.95 + (0.05 * mapAppearProgress),
                child: Opacity(
                  opacity: mapAppearProgress,
                  child: _buildTunisiaMapBackground(),
                ),
              ),
              
              // Routes en gris qui apparaissent progressivement
              if (roadsAppearProgress > 0)
                RepaintBoundary(
                  child: Opacity(
                    opacity: roadsAppearProgress,
                    child: CustomPaint(
                      painter: RoadPainter(
                        progress: roadsAppearProgress,
                        showDegradation: false,
                      ),
                      size: Size.infinite,
                    ),
                  ),
                ),
              
              // Dégradations animées (fissures, nids-de-poule)
              if (degradationProgress > 0)
                RepaintBoundary(
                  child: CustomPaint(
                    painter: DegradationPainter(
                      progress: degradationProgress,
                    ),
                    size: Size.infinite,
                  ),
                ),
              
              // Routes endommagées qui deviennent rouges/orange
              if (degradationProgress > 0.3)
                RepaintBoundary(
                  child: CustomPaint(
                    painter: DamagedRoadPainter(
                      progress: (degradationProgress - 0.3) / 0.7,
                    ),
                    size: Size.infinite,
                  ),
                ),
              
              // Icônes d'alertes qui apparaissent sur les routes endommagées
              if (alertsProgress > 0)
                ..._buildAlertIcons(alertsProgress),
              
              // Particules d'effet pour les dégradations
              if (degradationProgress > 0.5)
                RepaintBoundary(
                  child: CustomPaint(
                    painter: ParticlePainter(
                      progress: (degradationProgress - 0.5) / 0.5,
                    ),
                    size: Size.infinite,
                  ),
                ),
              
              // NOUVELLE INTERFACE: Design moderne avec badges en bas
              SafeArea(
                child: Column(
                  children: [
                    // SECTION 1: Titre compact en haut
                    Padding(
                      padding: const EdgeInsets.only(top: 40, left: 24, right: 24),
                      child: Column(
                        children: [
                          _buildAnimatedTitle(
                            'Routes en mauvais état',
                            textProgress,
                            0.0,
                          ),
                          const SizedBox(height: 8),
                          _buildAnimatedTitle(
                            'Dangers partout',
                            textProgress,
                            0.2,
                          ),
                        ],
                      ),
                    ),
                    
                    // SECTION 2: Espace pour la carte (centre)
                    const Spacer(),
                    
                    // SECTION 3: Badges en grille horizontale en bas
                    if (textProgress > 0.5)
                      Opacity(
                        opacity: ((textProgress - 0.5) * 2).clamp(0.0, 1.0),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 100, left: 16, right: 16),
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.4),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.2),
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.5),
                                blurRadius: 30,
                                spreadRadius: 5,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Expanded(
                                child: _buildCompactBadge(
                                  FontAwesomeIcons.road,
                                  'Routes',
                                  'Dégradées',
                                  SmartRoadColors.redDanger,
                                  textProgress,
                                  0.6,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _buildCompactBadge(
                                  FontAwesomeIcons.triangleExclamation,
                                  'Zones',
                                  'À risque',
                                  SmartRoadColors.orangeRisk,
                                  textProgress,
                                  0.7,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _buildCompactBadge(
                                  FontAwesomeIcons.cloudRain,
                                  'Inondations',
                                  'Fréquentes',
                                  SmartRoadColors.blueLight,
                                  textProgress,
                                  0.8,
                                ),
                              ),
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
      },
    );
  }
  
  // Widgets helper pour la scène 1 améliorée
  Widget _buildAnimatedTitle(String text, double progress, double delay) {
    final opacity = ((progress - delay) * 2).clamp(0.0, 1.0);
    final slideY = 20 * (1 - opacity);
    
    return Opacity(
      opacity: opacity,
      child: Transform.translate(
        offset: Offset(0, slideY),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.8,
            height: 1.3,
            shadows: [
              Shadow(
                color: Colors.black.withValues(alpha: 0.9),
                blurRadius: 15,
                offset: const Offset(0, 2),
              ),
              Shadow(
                color: SmartRoadColors.redDanger.withValues(alpha: 0.3),
                blurRadius: 20,
                offset: const Offset(0, 0),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildStatBadge(
    IconData icon,
    String title,
    String subtitle,
    Color color,
    double progress,
    double delay,
  ) {
    final opacity = ((progress - delay) * 2).clamp(0.0, 1.0);
    final scale = 0.9 + (0.1 * opacity);
    
    // Déterminer la lettre à afficher selon la couleur
    String letter = '';
    Color badgeColor = color;
    if (color == SmartRoadColors.redDanger) {
      letter = 'H'; // Hospital / High risk
      badgeColor = SmartRoadColors.redDanger;
    } else if (color == SmartRoadColors.orangeRisk) {
      letter = 'A'; // Alert / Administration
      badgeColor = SmartRoadColors.yellowBright; // Utiliser jaune clair au lieu d'orange
    } else if (color == SmartRoadColors.blueLight) {
      letter = 'I'; // Inondation / Info
      badgeColor = SmartRoadColors.blueLight;
    }
    
    final isYellow = badgeColor == SmartRoadColors.yellowBright;
    
    return Opacity(
      opacity: opacity,
      child: Transform.scale(
        scale: scale,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 300),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          decoration: BoxDecoration(
            color: badgeColor.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: badgeColor,
              width: 3,
            ),
            boxShadow: [
              BoxShadow(
                color: badgeColor.withValues(alpha: 0.6),
                blurRadius: 20,
                spreadRadius: 4,
                offset: const Offset(0, 4),
              ),
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 15,
                spreadRadius: 2,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Lettre dans un cercle à gauche
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: badgeColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: badgeColor.withValues(alpha: 0.8),
                      blurRadius: 12,
                      spreadRadius: 3,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    letter,
                    style: TextStyle(
                      color: isYellow ? Colors.black87 : Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Contenu à droite
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Icône et titre sur la même ligne
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          icon,
                          color: badgeColor,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            title,
                            style: TextStyle(
                              color: badgeColor,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withValues(alpha: 0.5),
                                  blurRadius: 4,
                                  offset: const Offset(0, 1),
                                ),
                              ],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    // Sous-titre
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.3,
                        shadows: [
                          Shadow(
                            color: Colors.black.withValues(alpha: 0.7),
                            blurRadius: 4,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  // Badge compact pour la nouvelle interface horizontale
  Widget _buildCompactBadge(
    IconData icon,
    String title,
    String subtitle,
    Color color,
    double progress,
    double delay,
  ) {
    final opacity = ((progress - delay) * 2).clamp(0.0, 1.0);
    final scale = 0.9 + (0.1 * opacity);
    
    // Déterminer la lettre à afficher selon la couleur
    String letter = '';
    Color badgeColor = color;
    if (color == SmartRoadColors.redDanger) {
      letter = 'H';
      badgeColor = SmartRoadColors.redDanger;
    } else if (color == SmartRoadColors.orangeRisk) {
      letter = 'A';
      badgeColor = SmartRoadColors.yellowBright;
    } else if (color == SmartRoadColors.blueLight) {
      letter = 'I';
      badgeColor = SmartRoadColors.blueLight;
    }
    
    final isYellow = badgeColor == SmartRoadColors.yellowBright;
    
    return Opacity(
      opacity: opacity,
      child: Transform.scale(
        scale: scale,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          decoration: BoxDecoration(
            color: badgeColor.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: badgeColor,
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: badgeColor.withValues(alpha: 0.5),
                blurRadius: 15,
                spreadRadius: 2,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Lettre dans un cercle en haut (réduite)
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: badgeColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: badgeColor.withValues(alpha: 0.6),
                      blurRadius: 6,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    letter,
                    style: TextStyle(
                      color: isYellow ? Colors.black87 : Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              // Icône
              Icon(
                icon,
                color: badgeColor,
                size: 16,
              ),
              const SizedBox(height: 6),
              // Titre
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: badgeColor,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.2,
                  shadows: [
                    Shadow(
                      color: Colors.black.withValues(alpha: 0.4),
                      blurRadius: 2,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 3),
              // Sous-titre
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.1,
                  shadows: [
                    Shadow(
                      color: Colors.black.withValues(alpha: 0.6),
                      blurRadius: 2,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  List<Widget> _buildAlertIcons(double progress) {
    final alerts = [
      {'x': 0.35, 'y': 0.45, 'delay': 0.0},
      {'x': 0.65, 'y': 0.50, 'delay': 0.2},
      {'x': 0.50, 'y': 0.60, 'delay': 0.4},
      {'x': 0.40, 'y': 0.55, 'delay': 0.6},
    ];
    
    return alerts.map((alert) {
      final alertProgress = ((progress - (alert['delay'] as double)) * 1.5).clamp(0.0, 1.0);
      final opacity = alertProgress;
      final scale = 0.0 + (1.0 * alertProgress);
      final pulseScale = 1.0 + (0.3 * (1 - alertProgress));
      
      return Builder(
        builder: (context) => Positioned(
          left: MediaQuery.of(context).size.width * (alert['x'] as double) - 15,
          top: MediaQuery.of(context).size.height * (alert['y'] as double) - 15,
          child: Opacity(
            opacity: opacity,
            child: Transform.scale(
              scale: scale,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Effet de pulsation
                  if (alertProgress > 0.3)
                    Transform.scale(
                      scale: pulseScale,
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: SmartRoadColors.redDanger.withValues(alpha: 0.2 * (1 - alertProgress)),
                        ),
                      ),
                    ),
                  // Icône d'alerte
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: SmartRoadColors.redDanger,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: SmartRoadColors.redDanger.withValues(alpha: 0.6),
                          blurRadius: 15,
                          spreadRadius: 3,
                        ),
                      ],
                    ),
                    child: const Icon(
                      FontAwesomeIcons.triangleExclamation,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }).toList();
  }

  // ============================================
  // SCÈNE 2: LIMITES ACTUELLES (AMÉLIORÉE)
  // ============================================
  Widget _buildScene2() {
    return AnimatedBuilder(
      animation: _scene2Controller,
      builder: (context, child) {
        final progress = _scene2Controller.value;
        
        // Phases d'animation
        final titleProgress = (progress / 0.3).clamp(0.0, 1.0);
        final actorsProgress = ((progress - 0.2) / 0.5).clamp(0.0, 1.0);
        final problemProgress = ((progress - 0.5) / 0.3).clamp(0.0, 1.0);
        final textProgress = ((progress - 0.7) / 0.3).clamp(0.0, 1.0);
        
        return Container(
          key: const ValueKey('scene2'),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                SmartRoadColors.blueDark,
                SmartRoadColors.darkCard,
              ],
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(
                left: 24,
                right: 24,
                top: 20,
                bottom: 120, // Espace pour les boutons de navigation
              ),
              child: Column(
                children: [
                  // Titre de la scène
                  _buildSceneTitle(
                    'Le Problème',
                    titleProgress,
                    0.0,
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Description simplifiée
                  _buildAnimatedText(
                    'Chacun travaille seul, sans communication.',
                    progress: titleProgress,
                    delay: 0.1,
                    fontSize: 18,
                  ),
                  
                  const SizedBox(height: 40),
                  
                  // Acteurs isolés avec animations améliorées
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isSmallScreen = constraints.maxWidth < 360;
                      if (isSmallScreen) {
                        // Layout vertical pour très petits écrans
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _buildIsolatedActor(
                              icon: FontAwesomeIcons.user,
                              label: 'Citoyen',
                              problem: 'Pas d\'information claire',
                              progress: actorsProgress,
                              delay: 0.0,
                            ),
                            const SizedBox(height: 16),
                            _buildIsolatedActor(
                              icon: FontAwesomeIcons.userTie,
                              label: 'Administrateur',
                              problem: 'Alertes désorganisées',
                              progress: actorsProgress,
                              delay: 0.2,
                            ),
                            const SizedBox(height: 16),
                            _buildIsolatedActor(
                              icon: FontAwesomeIcons.hardHat,
                              label: 'Inspecteur',
                              problem: 'Pas de vision globale',
                              progress: actorsProgress,
                              delay: 0.4,
                            ),
                          ],
                        );
                      } else {
                        // Layout horizontal pour écrans plus grands
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Expanded(
                              child: _buildIsolatedActor(
                                icon: FontAwesomeIcons.user,
                                label: 'Citoyen',
                                problem: 'Pas d\'information claire',
                                progress: actorsProgress,
                                delay: 0.0,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _buildIsolatedActor(
                                icon: FontAwesomeIcons.userTie,
                                label: 'Administrateur',
                                problem: 'Alertes désorganisées',
                                progress: actorsProgress,
                                delay: 0.2,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _buildIsolatedActor(
                                icon: FontAwesomeIcons.hardHat,
                                label: 'Inspecteur',
                                problem: 'Pas de vision globale',
                                progress: actorsProgress,
                                delay: 0.4,
                              ),
                            ),
                          ],
                        );
                      }
                    },
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // Problème principal
                  if (problemProgress > 0)
                    Opacity(
                      opacity: problemProgress,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: SmartRoadColors.orangeRisk.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: SmartRoadColors.orangeRisk.withValues(alpha: 0.5),
                            width: 2,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              FontAwesomeIcons.circleExclamation,
                              color: SmartRoadColors.orangeRisk,
                              size: 24,
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Résultat',
                                    style: TextStyle(
                                      color: SmartRoadColors.orangeRisk,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Informations dispersées, décisions tardives',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  
                  const SizedBox(height: 20),
                  
                  // Description simplifiée
                  if (textProgress > 0)
                    Opacity(
                      opacity: textProgress,
                      child: _buildAnimatedText(
                        'Il faut une solution qui rassemble tout le monde',
                        progress: textProgress,
                        delay: 0.0,
                        fontSize: 18,
                      ),
                    ),
                  
                  const SizedBox(height: 120), // Espace pour les boutons de navigation
                ],
              ),
            ),
          ),
        );
      },
    );
  }
  
  Widget _buildSceneTitle(String title, double progress, double delay) {
    final opacity = ((progress - delay) * 2).clamp(0.0, 1.0);
    final slideY = 20 * (1 - opacity);
    
    return Opacity(
      opacity: opacity,
      child: Transform.translate(
        offset: Offset(0, slideY),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: SmartRoadColors.blueLight,
            fontSize: 32,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
  
  Widget _buildIsolatedActor({
    required IconData icon,
    required String label,
    required String problem,
    required double progress,
    required double delay,
  }) {
    final opacity = ((progress - delay) * 2).clamp(0.0, 1.0);
    final scale = 0.8 + (0.2 * opacity);
    
    return Opacity(
      opacity: opacity,
      child: Transform.scale(
        scale: scale,
        child: Column(
          children: [
            // Icône avec effet d'isolement
            Stack(
              alignment: Alignment.center,
              children: [
                // Cercle d'isolement (gris, pas connecté)
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.grey.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.grey.withValues(alpha: 0.5),
                      width: 2,
                      style: BorderStyle.solid,
                    ),
                  ),
                ),
                Icon(
                  icon,
                  color: Colors.grey,
                  size: 35,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: SmartRoadColors.orangeRisk.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                problem,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: SmartRoadColors.orangeRisk,
                  fontSize: 10,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================
  // SCÈNE 3: APPARITION SMARTROAD (AMÉLIORÉE)
  // ============================================
  Widget _buildScene3() {
    return AnimatedBuilder(
      animation: _scene3Controller,
      builder: (context, child) {
        final progress = _scene3Controller.value;
        
        // Phases d'animation
        final logoProgress = (progress / 0.4).clamp(0.0, 1.0);
        final nameProgress = ((progress - 0.3) / 0.3).clamp(0.0, 1.0);
        final subtitleProgress = ((progress - 0.5) / 0.3).clamp(0.0, 1.0);
        final featuresProgress = ((progress - 0.6) / 0.4).clamp(0.0, 1.0);
        
        final scale = Curves.easeOutBack.transform(logoProgress);
        final glowOpacity = (logoProgress * 1.5).clamp(0.0, 1.0);
        
        return Container(
          key: const ValueKey('scene3'),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                SmartRoadColors.blueDark,
                SmartRoadColors.darkCard,
              ],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 60),
                
                // Logo avec effet glow amélioré
                Stack(
                  alignment: Alignment.center,
                  children: [
                    // Glow effect multiple
                    Opacity(
                      opacity: glowOpacity * 0.6,
                      child: Container(
                        width: 200 * scale,
                        height: 200 * scale,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: SmartRoadColors.blueLight,
                              blurRadius: 60 * scale,
                              spreadRadius: 20 * scale,
                            ),
                            BoxShadow(
                              color: SmartRoadColors.greenSafe,
                              blurRadius: 40 * scale,
                              spreadRadius: 10 * scale,
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                    // Logo principal avec rotation subtile
                    Transform.scale(
                      scale: scale,
                      child: Transform.rotate(
                        angle: (1 - logoProgress) * 0.1,
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: SmartRoadColors.blueLight.withValues(alpha: 0.5),
                                blurRadius: 30,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: const Icon(
                            FontAwesomeIcons.road,
                            color: SmartRoadColors.blueDark,
                            size: 60,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 40),
                
                // Nom de l'app avec animation améliorée
                Opacity(
                  opacity: nameProgress,
                  child: Transform.translate(
                    offset: Offset(0, 20 * (1 - nameProgress)),
                    child: ShaderMask(
                      shaderCallback: (bounds) => LinearGradient(
                        colors: [
                          SmartRoadColors.blueLight,
                          SmartRoadColors.greenSafe,
                        ],
                      ).createShader(bounds),
                      child: const Text(
                        'SmartRoad',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: -1,
                        ),
                      ),
                    ),
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Sous-titre avec description claire
                Opacity(
                  opacity: subtitleProgress,
                  child: Transform.translate(
                    offset: Offset(0, 15 * (1 - subtitleProgress)),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Column(
                        children: [
                          Text(
                            'Surveillance intelligente',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'des routes de Tunisie',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                
                const Spacer(),
                
                // Technologies utilisées
                if (featuresProgress > 0)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Opacity(
                      opacity: featuresProgress,
                      child: Column(
                        children: [
                          Text(
                            'Basé sur',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildTechBadge(
                                FontAwesomeIcons.brain,
                                'IA',
                                featuresProgress,
                                0.1,
                              ),
                              const SizedBox(width: 12),
                              _buildTechBadge(
                                FontAwesomeIcons.satellite,
                                'GEE',
                                featuresProgress,
                                0.2,
                              ),
                              const SizedBox(width: 12),
                              _buildTechBadge(
                                FontAwesomeIcons.cloudSun,
                                'Météo',
                                featuresProgress,
                                0.3,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                
                const SizedBox(height: 60),
              ],
            ),
          ),
        );
      },
    );
  }
  
  Widget _buildTechBadge(IconData icon, String label, double progress, double delay) {
    final opacity = ((progress - delay) * 2).clamp(0.0, 1.0);
    final scale = 0.8 + (0.2 * opacity);
    
    return Opacity(
      opacity: opacity,
      child: Transform.scale(
        scale: scale,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: SmartRoadColors.blueLight.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: SmartRoadColors.blueLight.withValues(alpha: 0.5),
              width: 1.5,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: SmartRoadColors.blueLight, size: 24),
              const SizedBox(height: 6),
              Text(
                label,
                style: TextStyle(
                  color: SmartRoadColors.blueLight,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================
  // SCÈNE 4: INTELLIGENCE DU SYSTÈME (AMÉLIORÉE)
  // ============================================
  Widget _buildScene4() {
    return AnimatedBuilder(
      animation: _scene4Controller,
      builder: (context, child) {
        final progress = _scene4Controller.value;
        
        // Phases d'animation
        final titleProgress = (progress / 0.2).clamp(0.0, 1.0);
        final mapProgress = ((progress - 0.1) / 0.3).clamp(0.0, 1.0);
        final heatmapProgress = ((progress - 0.2) / 0.3).clamp(0.0, 1.0);
        final satelliteProgress = ((progress - 0.4) / 0.2).clamp(0.0, 1.0);
        final vehicleProgress = ((progress - 0.5) / 0.2).clamp(0.0, 1.0);
        final dataFlowProgress = ((progress - 0.6) / 0.2).clamp(0.0, 1.0);
        final textProgress = ((progress - 0.7) / 0.3).clamp(0.0, 1.0);
        
        return Container(
          key: const ValueKey('scene4'),
          child: Stack(
            children: [
              // Fond carte avec fade-in
              Opacity(
                opacity: mapProgress,
                child: _buildTunisiaMapBackground(),
              ),
              
              // Heatmap prédictive
              if (heatmapProgress > 0)
                RepaintBoundary(
                  child: Opacity(
                    opacity: heatmapProgress,
                    child: CustomPaint(
                      painter: HeatmapPainter(progress: heatmapProgress),
                      size: Size.infinite,
                    ),
                  ),
                ),
              
              // Icônes satellites avec animation améliorée
              if (satelliteProgress > 0)
                ..._buildSatelliteIcons(satelliteProgress),
              
              // Véhicule intelligent avec mouvement fluide
              if (vehicleProgress > 0)
                Positioned(
                  bottom: 200,
                  left: 30 + (vehicleProgress * 250),
                  child: Opacity(
                    opacity: vehicleProgress,
                    child: Transform.scale(
                      scale: 0.8 + (0.2 * vehicleProgress),
                      child: _buildSmartVehicle(),
                    ),
                  ),
                ),
              
              // Lignes de connexion vers centre
              if (dataFlowProgress > 0)
                RepaintBoundary(
                  child: Opacity(
                    opacity: dataFlowProgress,
                    child: CustomPaint(
                      painter: DataFlowPainter(progress: dataFlowProgress),
                      size: Size.infinite,
                    ),
                  ),
                ),
              
              // Contenu textuel en overlay
              SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      
                      // Titre
                      _buildSceneTitle(
                        'L\'Intelligence du Système',
                        titleProgress,
                        0.0,
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Description simplifiée
                      _buildAnimatedText(
                        '3 technologies qui travaillent ensemble',
                        progress: titleProgress,
                        delay: 0.1,
                        fontSize: 18,
                      ),
                      
                      const SizedBox(height: 40),
                      
                      // Technologies avec descriptions
                      if (textProgress > 0)
                        Opacity(
                          opacity: textProgress,
                          child: Column(
                            children: [
                              _buildTechCard(
                                FontAwesomeIcons.brain,
                                'Intelligence Artificielle',
                                'Prévoit les dangers',
                                SmartRoadColors.blueLight,
                                textProgress,
                                0.0,
                              ),
                              const SizedBox(height: 16),
                              _buildTechCard(
                                FontAwesomeIcons.satellite,
                                'Satellites',
                                'Voit tout depuis le ciel',
                                SmartRoadColors.greenSafe,
                                textProgress,
                                0.1,
                              ),
                              const SizedBox(height: 16),
                              _buildTechCard(
                                FontAwesomeIcons.car,
                                'Véhicules Intelligents',
                                'Détectent les problèmes',
                                SmartRoadColors.orangeRisk,
                                textProgress,
                                0.2,
                              ),
                            ],
                          ),
                        ),
                      
                      const SizedBox(height: 120), // Espace pour les boutons de navigation
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  
  List<Widget> _buildSatelliteIcons(double progress) {
    final satellites = [
      {'x': 0.15, 'y': 0.15, 'delay': 0.0},
      {'x': 0.85, 'y': 0.20, 'delay': 0.2},
      {'x': 0.20, 'y': 0.25, 'delay': 0.4},
    ];
    
    return satellites.map((sat) {
      final satProgress = ((progress - (sat['delay'] as double)) * 1.5).clamp(0.0, 1.0);
      
      return Builder(
        builder: (context) => Positioned(
          left: MediaQuery.of(context).size.width * (sat['x'] as double) - 25,
          top: MediaQuery.of(context).size.height * (sat['y'] as double) - 25,
          child: Opacity(
            opacity: satProgress,
            child: Transform.scale(
              scale: 0.5 + (0.5 * satProgress),
              child: _buildSatelliteIcon(),
            ),
          ),
        ),
      );
    }).toList();
  }
  
  Widget _buildTechCard(
    IconData icon,
    String title,
    String description,
    Color color,
    double progress,
    double delay,
  ) {
    final opacity = ((progress - delay) * 2).clamp(0.0, 1.0);
    final slideX = 30 * (1 - opacity);
    
    return Opacity(
      opacity: opacity,
      child: Transform.translate(
        offset: Offset(slideX, 0),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: color.withValues(alpha: 0.4),
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: color,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================
  // SCÈNE 5: CAS RÉEL JENDOUBA (AMÉLIORÉE)
  // ============================================
  Widget _buildScene5() {
    return AnimatedBuilder(
      animation: _scene5Controller,
      builder: (context, child) {
        final progress = _scene5Controller.value;
        
        // Phases d'animation
        final titleProgress = (progress / 0.2).clamp(0.0, 1.0);
        final zoomProgress = ((progress - 0.1) / 0.4).clamp(0.0, 1.0);
        final routeProgress = ((progress - 0.3) / 0.3).clamp(0.0, 1.0);
        final alertProgress = ((progress - 0.5) / 0.2).clamp(0.0, 1.0);
        final textProgress = ((progress - 0.6) / 0.4).clamp(0.0, 1.0);
        
        final zoomScale = 1.0 + (zoomProgress * 1.5);
        
        return Container(
          key: const ValueKey('scene5'),
          child: Stack(
            children: [
              // Fond carte avec zoom animé
              Transform.scale(
                scale: zoomScale,
                child: Transform.translate(
                  offset: Offset(-80 * zoomProgress, -120 * zoomProgress),
                  child: Opacity(
                    opacity: 0.7 + (0.3 * zoomProgress),
                    child: _buildTunisiaMapBackground(),
                  ),
                ),
              ),
              
              // Route GP17 en rouge critique
              if (routeProgress > 0)
                RepaintBoundary(
                  child: Opacity(
                    opacity: routeProgress,
                    child: CustomPaint(
                      painter: CriticalRoadPainter(progress: routeProgress),
                      size: Size.infinite,
                    ),
                  ),
                ),
              
              // Contenu textuel
              SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      
                      // Titre
                      _buildSceneTitle(
                        'Exemple : Jendouba',
                        titleProgress,
                        0.0,
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Description simplifiée
                      _buildAnimatedText(
                        'Détection du danger avant qu\'il arrive',
                        progress: titleProgress,
                        delay: 0.1,
                        fontSize: 18,
                      ),
                      
                      const SizedBox(height: 40),
                      
                      // Zone d'alerte avec détails
                      if (alertProgress > 0)
                        Opacity(
                          opacity: alertProgress,
                          child: Transform.scale(
                            scale: 0.8 + (0.2 * alertProgress),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                // Pulsation
                                Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: SmartRoadColors.redDanger.withValues(
                                      alpha: 0.2 * (1 - alertProgress),
                                    ),
                                  ),
                                ),
                                // Icône alerte
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    color: SmartRoadColors.redDanger,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: SmartRoadColors.redDanger.withValues(alpha: 0.8),
                                        blurRadius: 25,
                                        spreadRadius: 5,
                                      ),
                                    ],
                                  ),
                                  child: const Icon(
                                    FontAwesomeIcons.triangleExclamation,
                                    color: Colors.white,
                                    size: 30,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      
                      const SizedBox(height: 40),
                      
                      // Informations sur l'alerte
                      if (textProgress > 0)
                        Opacity(
                          opacity: textProgress,
                          child: Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: SmartRoadColors.redDanger.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: SmartRoadColors.redDanger.withValues(alpha: 0.6),
                                width: 2,
                              ),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      FontAwesomeIcons.road,
                                      color: SmartRoadColors.redDanger,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        'Route GP17 - Jendouba',
                                        style: TextStyle(
                                          color: SmartRoadColors.redDanger,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  'Danger détecté à l\'avance',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Alerte envoyée 24h avant',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      
                      const SizedBox(height: 120), // Espace pour les boutons de navigation
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ============================================
  // SCÈNE 6: ACTEURS CONNECTÉS (AMÉLIORÉE)
  // ============================================
  Widget _buildScene6() {
    return AnimatedBuilder(
      animation: _scene6Controller,
      builder: (context, child) {
        final progress = _scene6Controller.value;
        
        // Phases d'animation
        final titleProgress = (progress / 0.2).clamp(0.0, 1.0);
        final actorsProgress = ((progress - 0.2) / 0.4).clamp(0.0, 1.0);
        final networkProgress = ((progress - 0.5) / 0.3).clamp(0.0, 1.0);
        final textProgress = ((progress - 0.7) / 0.3).clamp(0.0, 1.0);
        
        return Container(
          key: const ValueKey('scene6'),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                SmartRoadColors.blueDark,
                SmartRoadColors.darkCard,
              ],
            ),
          ),
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // SECTION 1: En-tête clair et compact
                          Padding(
                            padding: const EdgeInsets.only(top: 16, bottom: 16),
                            child: Column(
                              children: [
                                _buildSceneTitle(
                                  'Tous Connectés',
                                  titleProgress,
                                  0.0,
                                ),
                                const SizedBox(height: 8),
                                _buildAnimatedText(
                                  'Tout le monde travaille ensemble',
                                  progress: titleProgress,
                                  delay: 0.1,
                                  fontSize: 16,
                                ),
                              ],
                            ),
                          ),
                          
                          // SECTION 2: Hub central avec badges organisés
                          // Hub de données central - Plus grand et visible
                          Opacity(
                            opacity: networkProgress,
                            child: Container(
                              width: 75,
                              height: 75,
                              decoration: BoxDecoration(
                                color: SmartRoadColors.blueLight,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: SmartRoadColors.blueLight.withValues(alpha: 0.7),
                                    blurRadius: 25,
                                    spreadRadius: 8,
                                  ),
                                ],
                              ),
                              child: const Icon(
                                FontAwesomeIcons.database,
                                color: Colors.white,
                                size: 38,
                              ),
                            ),
                          ),
                          
                          const SizedBox(height: 28),
                          
                          // Badges organisés en grille claire
                          if (actorsProgress > 0)
                            Opacity(
                              opacity: actorsProgress,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Ligne 1: Citoyen et Admin
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: _buildClearActorBadge(
                                          icon: FontAwesomeIcons.user,
                                          label: 'Citoyen',
                                          sublabel: 'Consultation',
                                          progress: actorsProgress,
                                          delay: 0.0,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: _buildClearActorBadge(
                                          icon: FontAwesomeIcons.userTie,
                                          label: 'Admin',
                                          sublabel: 'Dashboard',
                                          progress: actorsProgress,
                                          delay: 0.15,
                                        ),
                                      ),
                                    ],
                                  ),
                                  
                                  const SizedBox(height: 14),
                                  
                                  // Ligne 2: IA + GEE (centré)
                                  Center(
                                    child: SizedBox(
                                      width: (constraints.maxWidth - 40) * 0.65,
                                      child: _buildClearActorBadge(
                                        icon: FontAwesomeIcons.satellite,
                                        label: 'IA + GEE',
                                        sublabel: 'Analyse',
                                        progress: actorsProgress,
                                        delay: 0.3,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          
                          const SizedBox(height: 24),
                          
                          // SECTION 3: Message final clair
                          if (textProgress > 0)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: Opacity(
                                opacity: textProgress,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                                  decoration: BoxDecoration(
                                    color: SmartRoadColors.greenSafe.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: SmartRoadColors.greenSafe,
                                      width: 2,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        FontAwesomeIcons.checkCircle,
                                        color: SmartRoadColors.greenSafe,
                                        size: 20,
                                      ),
                                      const SizedBox(width: 12),
                                      Flexible(
                                        child: Text(
                                          'Tous connectés pour plus de sécurité',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: SmartRoadColors.greenSafe,
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  // ============================================
  // SCÈNE 7: RÉSULTAT (AMÉLIORÉE)
  // ============================================
  Widget _buildScene7() {
    return AnimatedBuilder(
      animation: _scene7Controller,
      builder: (context, child) {
        final progress = _scene7Controller.value;
        
        // Phases d'animation
        final mapProgress = (progress / 0.3).clamp(0.0, 1.0);
        final roadsProgress = ((progress - 0.2) / 0.3).clamp(0.0, 1.0);
        final iconProgress = ((progress - 0.4) / 0.3).clamp(0.0, 1.0);
        final textProgress = ((progress - 0.6) / 0.4).clamp(0.0, 1.0);
        
        return Container(
          key: const ValueKey('scene7'),
          child: Stack(
            children: [
              // Fond carte avec fade-in
              Opacity(
                opacity: mapProgress,
                child: _buildTunisiaMapBackground(),
              ),
              
              // Routes réparées (vertes) avec transition
              if (roadsProgress > 0)
                RepaintBoundary(
                  child: Opacity(
                    opacity: roadsProgress,
                    child: CustomPaint(
                      painter: RepairedRoadPainter(progress: roadsProgress),
                      size: Size.infinite,
                    ),
                  ),
                ),
              
              // Contenu textuel
              SafeArea(
                child: Column(
                  children: [
                    const SizedBox(height: 40),
                    
                    // Titre
                    _buildSceneTitle(
                      'Le Résultat',
                      textProgress,
                      0.0,
                    ),
                    
                    const Spacer(),
                    
                    // Icône sécurité avec animation améliorée
                    if (iconProgress > 0)
                      Opacity(
                        opacity: iconProgress,
                        child: Transform.scale(
                          scale: 0.7 + (0.3 * iconProgress),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Glow effect
                              Container(
                                width: 150,
                                height: 150,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: SmartRoadColors.greenSafe.withValues(
                                    alpha: 0.3 * iconProgress,
                                  ),
                                ),
                              ),
                              // Icône principale
                              Container(
                                width: 100,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: SmartRoadColors.greenSafe,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: SmartRoadColors.greenSafe.withValues(alpha: 0.8),
                                      blurRadius: 40,
                                      spreadRadius: 10,
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  FontAwesomeIcons.shield,
                                  color: Colors.white,
                                  size: 50,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    
                    const Spacer(),
                    
                    // Bénéfices
                    if (textProgress > 0.3)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Opacity(
                          opacity: ((textProgress - 0.3) / 0.7).clamp(0.0, 1.0),
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              // Utiliser la largeur de l'écran pour déterminer le layout
                              final screenWidth = MediaQuery.of(context).size.width;
                              final isSmallScreen = screenWidth < 380;
                              
                              if (isSmallScreen) {
                                // Layout vertical pour très petits écrans
                                return Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    _buildResultItem(
                                      FontAwesomeIcons.clock,
                                      'Anticiper',
                                      'Savoir 24h avant',
                                      textProgress,
                                      0.4,
                                    ),
                                    const SizedBox(height: 12),
                                    _buildResultItem(
                                      FontAwesomeIcons.listCheck,
                                      'Prioriser',
                                      'Routes les plus urgentes d\'abord',
                                      textProgress,
                                      0.5,
                                    ),
                                    const SizedBox(height: 12),
                                    _buildResultItem(
                                      FontAwesomeIcons.shield,
                                      'Protéger',
                                      'Sécurité pour tous',
                                      textProgress,
                                      0.6,
                                    ),
                                  ],
                                );
                              } else {
                                // Layout horizontal pour écrans moyens et grands
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: _buildResultItem(
                                        FontAwesomeIcons.clock,
                                        'Anticiper',
                                        'Savoir 24h avant',
                                        textProgress,
                                        0.4,
                                      ),
                                    ),
                                    SizedBox(width: screenWidth < 450 ? 8 : 12),
                                    Expanded(
                                      child: _buildResultItem(
                                        FontAwesomeIcons.listCheck,
                                        'Prioriser',
                                        'Routes les plus urgentes d\'abord',
                                        textProgress,
                                        0.5,
                                      ),
                                    ),
                                    SizedBox(width: screenWidth < 450 ? 8 : 12),
                                    Expanded(
                                      child: _buildResultItem(
                                        FontAwesomeIcons.shield,
                                        'Protéger',
                                        'Sécurité pour tous',
                                        textProgress,
                                        0.6,
                                      ),
                                    ),
                                  ],
                                );
                              }
                            },
                          ),
                        ),
                      ),
                    
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  
  Widget _buildResultItem(
    IconData icon,
    String title,
    String description,
    double progress,
    double delay,
  ) {
    final opacity = ((progress - delay) * 2).clamp(0.0, 1.0);
    final slideX = 30 * (1 - opacity);
    
    return Opacity(
      opacity: opacity,
      child: Transform.translate(
        offset: Offset(slideX, 0),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isCompact = constraints.maxWidth < 120;
            return Container(
              padding: EdgeInsets.all(isCompact ? 12 : 16),
              decoration: BoxDecoration(
                color: SmartRoadColors.greenSafe.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: SmartRoadColors.greenSafe.withValues(alpha: 0.4),
                  width: 1.5,
                ),
              ),
              child: isCompact
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: SmartRoadColors.greenSafe.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(icon, color: SmartRoadColors.greenSafe, size: 20),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          title,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: SmartRoadColors.greenSafe,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          description,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    )
                  : Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: SmartRoadColors.greenSafe.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(icon, color: SmartRoadColors.greenSafe, size: 24),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                title,
                                style: TextStyle(
                                  color: SmartRoadColors.greenSafe,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                description,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
            );
          },
        ),
      ),
    );
  }

  // ============================================
  // SCÈNE 8: DESCRIPTION DE L'APP ET TRANSITION FINALE
  // ============================================
  Widget _buildScene8() {
    return AnimatedBuilder(
      animation: _scene8Controller,
      builder: (context, child) {
        final progress = _scene8Controller.value;
        
        // Sections animées progressivement (0.0 à 0.9 pour description, 0.9 à 1.0 pour bouton)
        final introProgress = (progress / 0.3).clamp(0.0, 1.0); // 0-30%
        final problemProgress = ((progress - 0.3) / 0.2).clamp(0.0, 1.0); // 30-50%
        final solutionProgress = ((progress - 0.5) / 0.2).clamp(0.0, 1.0); // 50-70%
        final featuresProgress = ((progress - 0.7) / 0.2).clamp(0.0, 1.0); // 70-90%
        final buttonProgress = ((progress - 0.9) / 0.1).clamp(0.0, 1.0); // 90-100%
        
        return Container(
          key: const ValueKey('scene8'),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                SmartRoadColors.blueDark,
                SmartRoadColors.darkCard,
              ],
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Logo SmartRoad (fade out progressivement)
                  Center(
                    child: Opacity(
                      opacity: (1.0 - progress * 1.5).clamp(0.0, 1.0),
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: SmartRoadColors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: SmartRoadColors.blueLight.withValues(alpha: 0.3),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: const Icon(
                          FontAwesomeIcons.road,
                          color: SmartRoadColors.blueDark,
                          size: 40,
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // INTRODUCTION GÉNÉRALE
                  _buildAnimatedSection(
                    title: 'Introduction Générale',
                    progress: introProgress,
                    delay: 0.0,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildAnimatedText(
                          'Le réseau routier tunisien est fortement impacté par les conditions climatiques, l\'usure, le manque de maintenance prédictive et, plus récemment, par l\'augmentation de la fréquence des inondations.',
                          progress: introProgress,
                          delay: 0.2,
                        ),
                        const SizedBox(height: 12),
                        _buildAnimatedText(
                          'Ces phénomènes provoquent des dégradations majeures des routes (affaissements, fissures, routes glissantes, coupures temporaires) et augmentent considérablement le risque d\'accidents.',
                          progress: introProgress,
                          delay: 0.4,
                        ),
                        const SizedBox(height: 16),
                        _buildAnimatedFeature(
                          icon: FontAwesomeIcons.satellite,
                          text: 'Google Earth IA & Google Earth Engine (GEE)',
                          progress: introProgress,
                          delay: 0.6,
                        ),
                        const SizedBox(height: 8),
                        _buildAnimatedFeature(
                          icon: FontAwesomeIcons.brain,
                          text: 'Intelligence Artificielle (IA)',
                          progress: introProgress,
                          delay: 0.7,
                        ),
                        const SizedBox(height: 8),
                        _buildAnimatedFeature(
                          icon: FontAwesomeIcons.cloudSun,
                          text: 'Données météorologiques en temps réel',
                          progress: introProgress,
                          delay: 0.8,
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // PROBLÈME
                  _buildAnimatedSection(
                    title: 'Le Défi',
                    progress: problemProgress,
                    delay: 0.0,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildAnimatedText(
                          'Protéger les citoyens en fournissant des informations intelligentes, prédictives et en temps réel sur :',
                          progress: problemProgress,
                          delay: 0.2,
                        ),
                        const SizedBox(height: 12),
                        _buildAnimatedFeature(
                          icon: FontAwesomeIcons.road,
                          text: 'État des routes',
                          progress: problemProgress,
                          delay: 0.4,
                        ),
                        const SizedBox(height: 8),
                        _buildAnimatedFeature(
                          icon: FontAwesomeIcons.triangleExclamation,
                          text: 'Risques d\'accidents',
                          progress: problemProgress,
                          delay: 0.5,
                        ),
                        const SizedBox(height: 8),
                        _buildAnimatedFeature(
                          icon: FontAwesomeIcons.cloudRain,
                          text: 'Risques climatiques et d\'inondations',
                          progress: problemProgress,
                          delay: 0.6,
                        ),
                        const SizedBox(height: 8),
                        _buildAnimatedFeature(
                          icon: FontAwesomeIcons.shield,
                          text: 'Sécurité d\'un trajet avant et pendant le déplacement',
                          progress: problemProgress,
                          delay: 0.7,
                        ),
                        const SizedBox(height: 12),
                        _buildAnimatedHighlight(
                          'Anticipation des dangers au moins 24 heures à l\'avance',
                          progress: problemProgress,
                          delay: 0.9,
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // SOLUTION
                  _buildAnimatedSection(
                    title: 'La Solution SmartRoad',
                    progress: solutionProgress,
                    delay: 0.0,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildAnimatedText(
                          'Analyse combinée de l\'IA, des données satellites et des prévisions météorologiques pour :',
                          progress: solutionProgress,
                          delay: 0.2,
                        ),
                        const SizedBox(height: 16),
                        _buildAnimatedFeatureCard(
                          icon: FontAwesomeIcons.magnifyingGlass,
                          title: 'Recherche Intelligente',
                          description: 'Évaluation automatique du niveau de danger du trajet',
                          progress: solutionProgress,
                          delay: 0.3,
                        ),
                        const SizedBox(height: 12),
                        _buildAnimatedFeatureCard(
                          icon: FontAwesomeIcons.map,
                          title: 'Carte Interactive',
                          description: 'Routes par niveau de sécurité (🟢 Sûre, 🟠 À risque, 🔴 Dangereuse)',
                          progress: solutionProgress,
                          delay: 0.5,
                        ),
                        const SizedBox(height: 12),
                        _buildAnimatedFeatureCard(
                          icon: FontAwesomeIcons.bell,
                          title: 'Alertes Intelligentes',
                          description: 'Notifications 24h avant un risque majeur',
                          progress: solutionProgress,
                          delay: 0.7,
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // FONCTIONNALITÉS
                  _buildAnimatedSection(
                    title: 'Fonctionnalités Principales',
                    progress: featuresProgress,
                    delay: 0.0,
                    child: Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        _buildAnimatedChip(
                          icon: FontAwesomeIcons.user,
                          label: 'Authentification',
                          progress: featuresProgress,
                          delay: 0.1,
                        ),
                        _buildAnimatedChip(
                          icon: FontAwesomeIcons.microphone,
                          label: 'Recherche Vocale',
                          progress: featuresProgress,
                          delay: 0.2,
                        ),
                        _buildAnimatedChip(
                          icon: FontAwesomeIcons.mapLocationDot,
                          label: 'Carte Interactive',
                          progress: featuresProgress,
                          delay: 0.3,
                        ),
                        _buildAnimatedChip(
                          icon: FontAwesomeIcons.bell,
                          label: 'Alertes 24h',
                          progress: featuresProgress,
                          delay: 0.4,
                        ),
                        _buildAnimatedChip(
                          icon: FontAwesomeIcons.cloudRain,
                          label: 'Prévisions Météo',
                          progress: featuresProgress,
                          delay: 0.5,
                        ),
                        _buildAnimatedChip(
                          icon: FontAwesomeIcons.satellite,
                          label: 'Google Earth IA',
                          progress: featuresProgress,
                          delay: 0.6,
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 40),
                  
                  // Bouton Commencer (apparaît à la fin)
                  Center(
                    child: Opacity(
                      opacity: buttonProgress,
                      child: Transform.scale(
                        scale: 0.8 + (buttonProgress * 0.2),
                        child: ElevatedButton(
                          onPressed: _skipToLogin,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 60,
                              vertical: 20,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ).copyWith(
                            elevation: MaterialStateProperty.all(0),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              gradient: LinearGradient(
                                colors: [
                                  SmartRoadColors.blueLight,
                                  SmartRoadColors.greenSafe,
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: SmartRoadColors.blueLight.withValues(alpha: 0.5),
                                  blurRadius: 20,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 60,
                              vertical: 20,
                            ),
                            child: const Text(
                              'Commencer',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
  
  // Widgets helper pour les animations
  Widget _buildAnimatedSection({
    required String title,
    required double progress,
    required double delay,
    required Widget child,
  }) {
    final opacity = ((progress - delay) * 2).clamp(0.0, 1.0);
    final slideOffset = Offset(0, 20 * (1 - opacity));
    
    return Opacity(
      opacity: opacity,
      child: Transform.translate(
        offset: slideOffset,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: SmartRoadColors.blueLight,
                fontSize: 22,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }
  
  Widget _buildAnimatedText(String text, {required double progress, required double delay, double fontSize = 16}) {
    final opacity = ((progress - delay) * 2).clamp(0.0, 1.0);
    
    return Opacity(
      opacity: opacity,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.white,
          fontSize: fontSize,
          height: 1.6,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
  
  Widget _buildAnimatedFeature({
    required IconData icon,
    required String text,
    required double progress,
    required double delay,
  }) {
    final opacity = ((progress - delay) * 2).clamp(0.0, 1.0);
    
    return Opacity(
      opacity: opacity,
      child: Row(
        children: [
          Icon(
            icon,
            color: SmartRoadColors.blueLight,
            size: 16,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildAnimatedFeatureCard({
    required IconData icon,
    required String title,
    required String description,
    required double progress,
    required double delay,
  }) {
    final opacity = ((progress - delay) * 2).clamp(0.0, 1.0);
    final scale = 0.95 + (0.05 * opacity);
    
    return Opacity(
      opacity: opacity,
      child: Transform.scale(
        scale: scale,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: SmartRoadColors.darkCard.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: SmartRoadColors.blueLight.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: SmartRoadColors.blueLight.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: SmartRoadColors.blueLight,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildAnimatedHighlight(String text, {required double progress, required double delay}) {
    final opacity = ((progress - delay) * 2).clamp(0.0, 1.0);
    
    return Opacity(
      opacity: opacity,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: SmartRoadColors.greenSafe.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: SmartRoadColors.greenSafe.withValues(alpha: 0.5),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              FontAwesomeIcons.clock,
              color: SmartRoadColors.greenSafe,
              size: 16,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  color: SmartRoadColors.greenSafe,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildAnimatedChip({
    required IconData icon,
    required String label,
    required double progress,
    required double delay,
  }) {
    final opacity = ((progress - delay) * 2).clamp(0.0, 1.0);
    final scale = 0.9 + (0.1 * opacity);
    
    return Opacity(
      opacity: opacity,
      child: Transform.scale(
        scale: scale,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: SmartRoadColors.darkCard.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: SmartRoadColors.blueLight.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: SmartRoadColors.blueLight,
                size: 14,
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================
  // WIDGETS HELPER
  // ============================================

  Widget _buildTunisiaMapBackground() {
    return RepaintBoundary(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          colors: [
            SmartRoadColors.darkCard,
            SmartRoadColors.blueDark,
            SmartRoadColors.darkCard,
          ],
          ),
        ),
        child: CustomPaint(
          painter: TunisiaMapPainter(),
          size: Size.infinite,
        ),
      ),
    );
  }


  Widget _buildSatelliteIcon() {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: SmartRoadColors.blueLight.withValues(alpha: 0.2),
        shape: BoxShape.circle,
        border: Border.all(
          color: SmartRoadColors.blueLight,
          width: 2,
        ),
      ),
      child: const Icon(
        FontAwesomeIcons.satellite,
        color: SmartRoadColors.blueLight,
        size: 25,
      ),
    );
  }

  Widget _buildSmartVehicle() {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: SmartRoadColors.greenSafe,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: SmartRoadColors.greenSafe.withValues(alpha: 0.6),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: const Icon(
        FontAwesomeIcons.car,
        color: Colors.white,
        size: 20,
      ),
    );
  }

  // Badge d'acteur clair et structuré pour la nouvelle interface
  Widget _buildClearActorBadge({
    required IconData icon,
    required String label,
    required String sublabel,
    required double progress,
    required double delay,
  }) {
    final opacity = ((progress - delay) * 2).clamp(0.0, 1.0);
    final scale = 0.95 + (0.05 * opacity);
    
    return Opacity(
      opacity: opacity,
      child: Transform.scale(
        scale: scale,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: SmartRoadColors.blueLight.withValues(alpha: 0.5),
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.25),
                blurRadius: 15,
                spreadRadius: 1,
                offset: const Offset(0, 4),
              ),
              BoxShadow(
                color: SmartRoadColors.blueLight.withValues(alpha: 0.1),
                blurRadius: 20,
                spreadRadius: 0,
                offset: const Offset(0, 0),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icône dans un cercle coloré
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      SmartRoadColors.blueLight.withValues(alpha: 0.3),
                      SmartRoadColors.blueLight.withValues(alpha: 0.15),
                    ],
                  ),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: SmartRoadColors.blueLight,
                    width: 2.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: SmartRoadColors.blueLight.withValues(alpha: 0.3),
                      blurRadius: 8,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: Icon(
                  icon,
                  color: SmartRoadColors.blueLight,
                  size: 22,
                ),
              ),
              const SizedBox(height: 10),
              // Label principal
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.4,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 3),
              // Sous-label
              Text(
                sublabel,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.85),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.2,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildConnectedActor({
    required IconData icon,
    required String label,
    required String sublabel,
    required double angle,
    required double progress,
    required double delay,
  }) {
    final opacity = ((progress - delay) * 2).clamp(0.0, 1.0);
    final radius = 120.0;
    final radian = angle * (math.pi / 180);
    final x = radius * (1 + progress * 0.3) * math.cos(radian);
    final y = radius * (1 + progress * 0.3) * math.sin(radian);
    
    return Positioned(
      left: 150 + x - 40,
      top: 150 + y - 40,
      child: Opacity(
        opacity: opacity,
        child: Column(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: SmartRoadColors.blueLight.withValues(alpha: 0.2),
                shape: BoxShape.circle,
                border: Border.all(
                  color: SmartRoadColors.blueLight,
                  width: 2,
                ),
              ),
              child: Icon(
                icon,
                color: SmartRoadColors.blueLight,
                size: 25,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              sublabel,
              style: TextStyle(
                color: Colors.white70,
                fontSize: 8,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// CUSTOM PAINTERS
// ============================================

/// Peintre pour la carte de la Tunisie (simplifiée)
class TunisiaMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // Forme simplifiée de la Tunisie
    final path = Path();
    path.moveTo(size.width * 0.3, size.height * 0.2);
    path.lineTo(size.width * 0.7, size.height * 0.15);
    path.lineTo(size.width * 0.85, size.height * 0.4);
    path.lineTo(size.width * 0.8, size.height * 0.7);
    path.lineTo(size.width * 0.5, size.height * 0.85);
    path.lineTo(size.width * 0.2, size.height * 0.75);
    path.lineTo(size.width * 0.15, size.height * 0.5);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Peintre pour les routes avec dégradation
class RoadPainter extends CustomPainter {
  final double progress;
  final bool showDegradation;

  RoadPainter({required this.progress, required this.showDegradation});

  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    // Routes principales
    final routes = [
      // Route horizontale
      Path()
        ..moveTo(size.width * 0.2, size.height * 0.4)
        ..lineTo(size.width * 0.8, size.height * 0.45),
      // Route verticale
      Path()
        ..moveTo(size.width * 0.5, size.height * 0.2)
        ..lineTo(size.width * 0.55, size.height * 0.8),
      // Route diagonale
      Path()
        ..moveTo(size.width * 0.3, size.height * 0.3)
        ..lineTo(size.width * 0.7, size.height * 0.7),
    ];

    for (var route in routes) {
      // Route normale (gris)
      roadPaint.color = Colors.grey.withValues(alpha: 0.6);
      canvas.drawPath(route, roadPaint);

      // Dégradation animée (rouge/orange) - simplifiée pour performance
      if (showDegradation && progress > 0.3) {
        final degradationProgress = ((progress - 0.3) / 0.7).clamp(0.0, 1.0);
        roadPaint.color = Color.lerp(
          Colors.grey,
          SmartRoadColors.redDanger,
          degradationProgress,
        )!.withValues(alpha: 0.8);
        
        // Dessiner des segments dégradés (beaucoup moins fréquents pour performance)
        final metrics = route.computeMetrics().first;
        final totalLength = metrics.length;
        final degradedLength = totalLength * 0.3 * degradationProgress;
        
        // Augmenter l'intervalle de 30 à 50 pour réduire drastiquement les dessins
        for (double i = 0; i < degradedLength; i += 50) {
          final point = metrics.getTangentForOffset(i)?.position;
          if (point != null) {
            canvas.drawCircle(point, 3, roadPaint);
          }
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant RoadPainter oldDelegate) {
    // Ne redessiner que si le changement de progress est significatif (> 0.05 pour performance)
    return (oldDelegate.progress - progress).abs() > 0.05 ||
           oldDelegate.showDegradation != showDegradation;
  }
}

/// Peintre pour la heatmap prédictive
class HeatmapPainter extends CustomPainter {
  final double progress;

  HeatmapPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    if (progress < 0.2) return;

    final heatmapProgress = ((progress - 0.2) / 0.8).clamp(0.0, 1.0);
    
    // Zones de heatmap (vert → orange → rouge) - réduit à 2 zones pour performance
    final zones = [
      {'x': 0.5, 'y': 0.5, 'color': SmartRoadColors.orangeRisk, 'radius': 45},
      {'x': 0.45, 'y': 0.55, 'color': SmartRoadColors.redDanger, 'radius': 35},
    ];

    for (var zone in zones) {
      final paint = Paint()
        ..color = (zone['color'] as Color).withValues(
          alpha: 0.3 * heatmapProgress,
        )
        ..style = PaintingStyle.fill;

      canvas.drawCircle(
        Offset(
          size.width * (zone['x'] as double),
          size.height * (zone['y'] as double),
        ),
        (zone['radius'] as int) * heatmapProgress,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant HeatmapPainter oldDelegate) {
    // Ne redessiner que si le changement de progress est significatif (> 0.05 pour performance)
    return (oldDelegate.progress - progress).abs() > 0.05;
  }
}

/// Peintre pour le flux de données
class DataFlowPainter extends CustomPainter {
  final double progress;

  DataFlowPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;
    
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..color = SmartRoadColors.blueLight.withValues(alpha: 0.6 * progress)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // Lignes de connexion depuis différents points vers le centre
    final sources = [
      Offset(size.width * 0.2, size.height * 0.3),
      Offset(size.width * 0.8, size.height * 0.3),
      Offset(size.width * 0.3, size.height * 0.7),
      Offset(size.width * 0.7, size.height * 0.7),
    ];

    for (var source in sources) {
      final path = Path()
        ..moveTo(source.dx, source.dy)
        ..lineTo(center.dx, center.dy);
      
      canvas.drawPath(path, paint);
      
      // Particules animées le long des lignes (seulement si progress > 0.3 et seulement sur 2 lignes pour performance)
      if (progress > 0.3 && sources.indexOf(source) < 2) {
        final particlePaint = Paint()
          ..color = SmartRoadColors.greenSafe.withValues(alpha: progress)
          ..style = PaintingStyle.fill;
        
        final particlePos = Offset.lerp(source, center, progress)!;
        canvas.drawCircle(particlePos, 4, particlePaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant DataFlowPainter oldDelegate) {
    // Ne redessiner que si le changement de progress est significatif (> 0.05 pour performance)
    return (oldDelegate.progress - progress).abs() > 0.05;
  }
}

/// Peintre pour la route critique (GP17)
class CriticalRoadPainter extends CustomPainter {
  final double progress;

  CriticalRoadPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;
    
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..color = SmartRoadColors.redDanger.withValues(alpha: progress);

    // Route GP17 (simulée dans la région de Jendouba)
    final path = Path()
      ..moveTo(size.width * 0.3, size.height * 0.4)
      ..lineTo(size.width * 0.7, size.height * 0.5);

    canvas.drawPath(path, paint);

    // Effet pulsation (seulement si progress > 0.5)
    if (progress > 0.5) {
      final pulsePaint = Paint()
        ..color = SmartRoadColors.redDanger.withValues(alpha: (1 - progress) * 0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 10;
      canvas.drawPath(path, pulsePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CriticalRoadPainter oldDelegate) {
    // Ne redessiner que si le changement de progress est significatif (> 0.05 pour performance)
    return (oldDelegate.progress - progress).abs() > 0.05;
  }
}

/// Peintre pour le réseau connecté
class NetworkPainter extends CustomPainter {
  final double progress;

  NetworkPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;
    
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..color = SmartRoadColors.blueLight.withValues(alpha: 0.4 * progress)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    // Lignes de connexion entre acteurs
    final actors = [
      Offset(size.width * 0.3, size.height * 0.3), // Citoyen
      Offset(size.width * 0.7, size.height * 0.3), // Admin
      Offset(size.width * 0.7, size.height * 0.7), // Inspecteur
      Offset(size.width * 0.3, size.height * 0.7), // Véhicule
      Offset(size.width * 0.5, size.height * 0.2), // IA
    ];

    // Connecter tous les acteurs au centre seulement (simplifié pour performance)
    for (var actor in actors) {
      final path = Path()
        ..moveTo(actor.dx, actor.dy)
        ..lineTo(center.dx, center.dy);
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant NetworkPainter oldDelegate) {
    // Ne redessiner que si le changement de progress est significatif (> 0.05 pour performance)
    return (oldDelegate.progress - progress).abs() > 0.05;
  }
}

/// Peintre pour les routes réparées
class RepairedRoadPainter extends CustomPainter {
  final double progress;

  RepairedRoadPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    // Routes principales
    final routes = [
      Path()
        ..moveTo(size.width * 0.2, size.height * 0.4)
        ..lineTo(size.width * 0.8, size.height * 0.45),
      Path()
        ..moveTo(size.width * 0.5, size.height * 0.2)
        ..lineTo(size.width * 0.55, size.height * 0.8),
      Path()
        ..moveTo(size.width * 0.3, size.height * 0.3)
        ..lineTo(size.width * 0.7, size.height * 0.7),
    ];

    for (var route in routes) {
      // Transition de rouge vers vert
      paint.color = Color.lerp(
        SmartRoadColors.redDanger,
        SmartRoadColors.greenSafe,
        progress,
      )!.withValues(alpha: 0.8);
      canvas.drawPath(route, paint);
    }
  }

  @override
  bool shouldRepaint(covariant RepairedRoadPainter oldDelegate) {
    // Ne redessiner que si le changement de progress est significatif (> 0.05 pour performance)
    return (oldDelegate.progress - progress).abs() > 0.05;
  }
}

/// Peintre pour les dégradations (fissures, nids-de-poule)
class DegradationPainter extends CustomPainter {
  final double progress;

  DegradationPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // Fissures sur les routes
    final cracks = [
      // Fissure 1
      Path()
        ..moveTo(size.width * 0.35, size.height * 0.42)
        ..lineTo(size.width * 0.38, size.height * 0.44)
        ..lineTo(size.width * 0.36, size.height * 0.46),
      // Fissure 2
      Path()
        ..moveTo(size.width * 0.60, size.height * 0.48)
        ..lineTo(size.width * 0.63, size.height * 0.50)
        ..lineTo(size.width * 0.61, size.height * 0.52)
        ..lineTo(size.width * 0.64, size.height * 0.54),
      // Fissure 3
      Path()
        ..moveTo(size.width * 0.52, size.height * 0.35)
        ..lineTo(size.width * 0.54, size.height * 0.37)
        ..lineTo(size.width * 0.53, size.height * 0.40),
    ];

    for (var crack in cracks) {
      paint.color = SmartRoadColors.orangeRisk.withValues(
        alpha: 0.8 * progress,
      );
      canvas.drawPath(crack, paint);
    }

    // Nids-de-poule (cercles)
    final potholes = [
      {'x': 0.37, 'y': 0.43, 'radius': 8},
      {'x': 0.62, 'y': 0.49, 'radius': 10},
      {'x': 0.53, 'y': 0.36, 'radius': 6},
      {'x': 0.45, 'y': 0.55, 'radius': 9},
    ];

    for (var pothole in potholes) {
      final potholePaint = Paint()
        ..color = SmartRoadColors.redDanger.withValues(
          alpha: 0.6 * progress,
        )
        ..style = PaintingStyle.fill;

      canvas.drawCircle(
        Offset(
          size.width * (pothole['x'] as double),
          size.height * (pothole['y'] as double),
        ),
        (pothole['radius'] as int) * progress,
        potholePaint,
      );

      // Bordure du nid-de-poule
      final borderPaint = Paint()
        ..color = SmartRoadColors.orangeRisk.withValues(alpha: 0.8 * progress)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;

      canvas.drawCircle(
        Offset(
          size.width * (pothole['x'] as double),
          size.height * (pothole['y'] as double),
        ),
        (pothole['radius'] as int) * progress,
        borderPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant DegradationPainter oldDelegate) {
    return (oldDelegate.progress - progress).abs() > 0.03;
  }
}

/// Peintre pour les routes endommagées (transition vers rouge/orange)
class DamagedRoadPainter extends CustomPainter {
  final double progress;

  DamagedRoadPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;

    // Routes principales qui deviennent endommagées
    final routes = [
      Path()
        ..moveTo(size.width * 0.2, size.height * 0.4)
        ..lineTo(size.width * 0.8, size.height * 0.45),
      Path()
        ..moveTo(size.width * 0.5, size.height * 0.2)
        ..lineTo(size.width * 0.55, size.height * 0.8),
    ];

    for (var route in routes) {
      // Transition de gris vers orange puis rouge
      Color routeColor;
      if (progress < 0.5) {
        routeColor = Color.lerp(
          Colors.grey,
          SmartRoadColors.orangeRisk,
          progress * 2,
        )!;
      } else {
        routeColor = Color.lerp(
          SmartRoadColors.orangeRisk,
          SmartRoadColors.redDanger,
          (progress - 0.5) * 2,
        )!;
      }

      paint.color = routeColor.withValues(alpha: 0.9 * progress);

      // Dessiner la route par segments pour effet de progression
      final metrics = route.computeMetrics().first;
      final totalLength = metrics.length;
      final drawnLength = totalLength * progress;

      for (double i = 0; i < drawnLength; i += 15) {
        final point = metrics.getTangentForOffset(i)?.position;
        if (point != null) {
          canvas.drawCircle(point, 3, paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant DamagedRoadPainter oldDelegate) {
    return (oldDelegate.progress - progress).abs() > 0.03;
  }
}

/// Peintre pour les particules d'effet (poussière, débris)
class ParticlePainter extends CustomPainter {
  final double progress;

  ParticlePainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;

    final particlePaint = Paint()
      ..style = PaintingStyle.fill;

    // Particules autour des zones endommagées
    final particleZones = [
      {'x': 0.37, 'y': 0.43, 'count': 8},
      {'x': 0.62, 'y': 0.49, 'count': 10},
      {'x': 0.53, 'y': 0.36, 'count': 6},
    ];

    for (var zone in particleZones) {
      final centerX = size.width * (zone['x'] as double);
      final centerY = size.height * (zone['y'] as double);
      final count = zone['count'] as int;

      for (int i = 0; i < count; i++) {
        final angle = (i / count) * 2 * math.pi;
        final distance = 15 + (10 * progress);
        final x = centerX + math.cos(angle) * distance;
        final y = centerY + math.sin(angle) * distance;

        particlePaint.color = SmartRoadColors.orangeRisk.withValues(
          alpha: (0.4 * progress) * (1 - (i / count) * 0.5),
        );

        canvas.drawCircle(
          Offset(x, y),
          2 * progress,
          particlePaint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant ParticlePainter oldDelegate) {
    return (oldDelegate.progress - progress).abs() > 0.05;
  }
}

/// Peintre pour le réseau lumineux de la vidéo (lignes et nœuds orange/jaune)
class VideoNetworkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final nodePaint = Paint()
      ..style = PaintingStyle.fill;

    // Définir les nœuds (points de connexion)
    final nodes = [
      {'x': 0.15, 'y': 0.25, 'size': 8, 'color': SmartRoadColors.orangeRisk},
      {'x': 0.35, 'y': 0.20, 'size': 6, 'color': SmartRoadColors.yellowBright},
      {'x': 0.55, 'y': 0.30, 'size': 10, 'color': SmartRoadColors.orangeRisk},
      {'x': 0.75, 'y': 0.25, 'size': 7, 'color': SmartRoadColors.yellowBright},
      {'x': 0.20, 'y': 0.50, 'size': 9, 'color': SmartRoadColors.orangeRisk},
      {'x': 0.45, 'y': 0.55, 'size': 8, 'color': SmartRoadColors.yellowBright},
      {'x': 0.70, 'y': 0.60, 'size': 6, 'color': SmartRoadColors.orangeRisk},
      {'x': 0.30, 'y': 0.75, 'size': 10, 'color': SmartRoadColors.yellowBright},
      {'x': 0.60, 'y': 0.80, 'size': 7, 'color': SmartRoadColors.orangeRisk},
      {'x': 0.85, 'y': 0.70, 'size': 8, 'color': SmartRoadColors.yellowBright},
    ];

    // Lignes de connexion supprimées (comme demandé)

    // Dessiner les nœuds
    for (var node in nodes) {
      final x = size.width * (node['x'] as double);
      final y = size.height * (node['y'] as double);
      final radius = (node['size'] as double);
      final color = node['color'] as Color;

      // Halo autour du nœud
      nodePaint.color = color.withValues(alpha: 0.3);
      canvas.drawCircle(Offset(x, y), radius + 5, nodePaint);

      // Nœud principal
      nodePaint.color = color.withValues(alpha: 0.9);
      canvas.drawCircle(Offset(x, y), radius, nodePaint);

      // Point central brillant
      nodePaint.color = Colors.white.withValues(alpha: 0.8);
      canvas.drawCircle(Offset(x, y), radius * 0.4, nodePaint);
    }

    // Ajouter quelques petits points lumineux supplémentaires
    final smallPoints = [
      {'x': 0.10, 'y': 0.40, 'color': Colors.white},
      {'x': 0.25, 'y': 0.35, 'color': SmartRoadColors.blueLight},
      {'x': 0.50, 'y': 0.45, 'color': Colors.white},
      {'x': 0.65, 'y': 0.50, 'color': SmartRoadColors.blueLight},
      {'x': 0.40, 'y': 0.70, 'color': Colors.white},
      {'x': 0.80, 'y': 0.65, 'color': SmartRoadColors.blueLight},
    ];

    for (var point in smallPoints) {
      final x = size.width * (point['x'] as double);
      final y = size.height * (point['y'] as double);
      final color = point['color'] as Color;

      nodePaint.color = color.withValues(alpha: 0.6);
      canvas.drawCircle(Offset(x, y), 3, nodePaint);
    }
  }

  @override
  bool shouldRepaint(covariant VideoNetworkPainter oldDelegate) {
    // Ne jamais redessiner - c'est statique
    return false;
  }
}
