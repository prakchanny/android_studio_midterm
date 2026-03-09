import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class AnimatedBalloonWidget extends StatefulWidget {
  const AnimatedBalloonWidget({super.key});

  @override
  State<AnimatedBalloonWidget> createState() => _AnimatedBalloonWidgetState();
}

class _AnimatedBalloonWidgetState extends State<AnimatedBalloonWidget>
    with TickerProviderStateMixin {
  // Balloon 1
  late AnimationController _controllerFloatUp;
  late AnimationController _controllerGrowSize;
  late AnimationController _controllerDrift;
  late AnimationController _controllerPulse;

  // Balloon 2
  late AnimationController _controllerFloatUp2;
  late AnimationController _controllerGrowSize2;
  late AnimationController _controllerDrift2;
  late AnimationController _controllerPulse2;

  // Balloon 3
  late AnimationController _controllerFloatUp3;
  late AnimationController _controllerGrowSize3;
  late AnimationController _controllerDrift3;
  late AnimationController _controllerPulse3;

  // Background
  late AnimationController _controllerClouds;
  late AnimationController _controllerBirds;

  // Tap resize
  double _tapScale = 1.0;
  double _tapScale2 = 1.2;
  double _tapScale3 = 1.3;

  // Simple audio
  final AudioPlayer _audioPlayer = AudioPlayer();

  @override
  void initState() {
    super.initState();

    // balloon 1
    _controllerFloatUp = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    );
    _controllerGrowSize = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );
    _controllerDrift = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
    _controllerPulse = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    // Balloon 2
    _controllerFloatUp2 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 11),
    );
    _controllerGrowSize2 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
    _controllerDrift2 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _controllerPulse2 = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    // Balloon 3
    _controllerFloatUp3 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    );
    _controllerGrowSize3 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );
    _controllerDrift3 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
    _controllerPulse3 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    // Background
    _controllerClouds = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();
    _controllerBirds = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();

    _initAudio();

    _controllerFloatUp.forward();
    _controllerGrowSize.forward();

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      _controllerFloatUp2.forward();
      _controllerGrowSize2.forward();
    });

    Future.delayed(const Duration(seconds: 4), () {
      if (!mounted) return;
      _controllerFloatUp3.forward();
      _controllerGrowSize3.forward();
    });
  }

  Future<void> _initAudio() async {
    await _audioPlayer.setReleaseMode(ReleaseMode.loop);
    await _audioPlayer.setVolume(0.5);
    await _audioPlayer.play(AssetSource('audio/wind.mp3'));
  }

  void _toggleBalloon1() {
    if (_controllerFloatUp.isCompleted) {
      _controllerFloatUp.reverse();
      _controllerGrowSize.reverse();
    } else {
      _controllerFloatUp.forward();
      _controllerGrowSize.forward();
    }
  }

  void _toggleBalloon2() {
    if (_controllerFloatUp2.isCompleted) {
      _controllerFloatUp2.reverse();
      _controllerGrowSize2.reverse();
    } else {
      _controllerFloatUp2.forward();
      _controllerGrowSize2.forward();
    }
  }

  void _toggleBalloon3() {
    if (_controllerFloatUp3.isCompleted) {
      _controllerFloatUp3.reverse();
      _controllerGrowSize3.reverse();
    } else {
      _controllerFloatUp3.forward();
      _controllerGrowSize3.forward();
    }
  }

  @override
  void dispose() {
    _controllerFloatUp.dispose();
    _controllerGrowSize.dispose();
    _controllerDrift.dispose();
    _controllerPulse.dispose();

    _controllerFloatUp2.dispose();
    _controllerGrowSize2.dispose();
    _controllerDrift2.dispose();
    _controllerPulse2.dispose();

    _controllerFloatUp3.dispose();
    _controllerGrowSize3.dispose();
    _controllerDrift3.dispose();
    _controllerPulse3.dispose();

    _controllerClouds.dispose();
    _controllerBirds.dispose();

    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final balloonHeight = screenHeight / 2;
    final balloonWidth = screenHeight / 3;
    final balloonBottomLocation = screenHeight - balloonHeight;

    // Balloon 1 animations
    final animationFloatUp = Tween<double>(
      begin: balloonBottomLocation,
      end: -balloonHeight,
    ).animate(
      CurvedAnimation(parent: _controllerFloatUp, curve: Curves.easeInOut),
    );

    final animationGrowSize = Tween<double>(
      begin: 50, end: balloonWidth,
    ).animate(
      CurvedAnimation(parent: _controllerGrowSize, curve: Curves.easeOutBack),
    );

    final animationRotation = Tween<double>(
      begin: -0.25, end: 0.25,
    ).animate(
      CurvedAnimation(parent: _controllerDrift, curve: Curves.easeInOut),
    );

    final animationHorizontal = Tween<double>(
      begin: -16, end: 16,
    ).animate(
      CurvedAnimation(parent: _controllerDrift, curve: Curves.easeInOut),
    );

    final animationPulse = Tween<double>(
      begin: 0.99, end: 1.02,
    ).animate(
      CurvedAnimation(parent: _controllerPulse, curve: Curves.easeInOut),
    );

    // Balloon 2 animations
    final animationFloatUp2 = Tween<double>(
      begin: balloonBottomLocation, end: -balloonHeight,
    ).animate(
      CurvedAnimation(parent: _controllerFloatUp2, curve: Curves.easeIn),
    );

    final animationGrowSize2 = Tween<double>(
      begin: 30, end: balloonWidth * 0.80,
    ).animate(
      CurvedAnimation(parent: _controllerGrowSize2, curve: Curves.elasticOut),
    );

    final animationRotation2 = Tween<double>(
      begin: -0.15, end: 0.15,
    ).animate(
      CurvedAnimation(parent: _controllerDrift2, curve: Curves.easeInOut),
    );

    final animationHorizontal2 = Tween<double>(
      begin: -24, end: 24,
    ).animate(
      CurvedAnimation(parent: _controllerDrift2, curve: Curves.easeInOut),
    );

    final animationPulse2 = Tween<double>(
      begin: 0.97, end: 1.04,
    ).animate(
      CurvedAnimation(parent: _controllerPulse2, curve: Curves.easeInOut),
    );

    // Balloon 3 animations
    final animationFloatUp3 = Tween<double>(
      begin: balloonBottomLocation, end: -balloonHeight,
    ).animate(
      CurvedAnimation(parent: _controllerFloatUp3, curve: Curves.easeOut),
    );

    final animationGrowSize3 = Tween<double>(
      begin: 40, end: balloonWidth * 0.90,
    ).animate(
      CurvedAnimation(parent: _controllerGrowSize3, curve: Curves.bounceOut),
    );

    final animationRotation3 = Tween<double>(
      begin: -0.30, end: 0.30,
    ).animate(
      CurvedAnimation(parent: _controllerDrift3, curve: Curves.easeInOut),
    );

    final animationHorizontal3 = Tween<double>(
      begin: -8, end: 8,
    ).animate(
      CurvedAnimation(parent: _controllerDrift3, curve: Curves.easeInOut),
    );

    final animationPulse3 = Tween<double>(
      begin: 1.00, end: 1.03,
    ).animate(
      CurvedAnimation(parent: _controllerPulse3, curve: Curves.easeInOut),
    );

    // Clouds
    final animationCloud1 = Tween<double>(
      begin: screenWidth + 200, end: -200,
    ).animate(
      CurvedAnimation(
        parent: _controllerClouds, curve: const Interval(0.00, 1.0, curve: Curves.linear),
      ),
    );

    final animationCloud2 = Tween<double>(
      begin: screenWidth + 200, end: -200,
    ).animate(
      CurvedAnimation(
        parent: _controllerClouds, curve: const Interval(0.40, 1.0, curve: Curves.linear),
      ),
    );

    final animationCloud3 = Tween<double>(
      begin: screenWidth + 200, end: -200,
    ).animate(
      CurvedAnimation(
        parent: _controllerClouds, curve: const Interval(0.70, 1.0, curve: Curves.linear),
      ),
    );

    // Birds
    final animationBirds1 = Tween<double>(
      begin: screenWidth + 100, end: -150,
    ).animate(
      CurvedAnimation(
        parent: _controllerBirds, curve: const Interval(0.00, 1.0, curve: Curves.linear),
      ),
    );

    final animationBirds2 = Tween<double>(
      begin: screenWidth + 100, end: -150,
    ).animate(
      CurvedAnimation(
        parent: _controllerBirds, curve: const Interval(0.50, 1.0, curve: Curves.linear),
      ),
    );

    return AnimatedBuilder(
      animation: Listenable.merge([
        _controllerFloatUp,
        _controllerGrowSize,
        _controllerDrift,
        _controllerPulse,
        _controllerFloatUp2,
        _controllerGrowSize2,
        _controllerDrift2,
        _controllerPulse2,
        _controllerFloatUp3,
        _controllerGrowSize3,
        _controllerDrift3,
        _controllerPulse3,
        _controllerClouds,
        _controllerBirds,
      ]),
      builder: (context, child) {
        return Stack(
          children: [
            Container(
              width: screenWidth,
              height: screenHeight,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF00BCD4),
                    Color(0xFF80DEEA),
                    Color(0xFFE0F7FA),
                  ],
                  stops: [0.0, 0.55, 1.0],
                ),
              ),
            ),

            Positioned(
              left: -screenWidth * 0.10,
              bottom: 0,
              child: Image.asset(
                'assets/images/cloud.png',
                width: screenWidth * 0.60,
                fit: BoxFit.fitWidth,
                errorBuilder: (_, __, ___) => const SizedBox.shrink(),
              ),
            ),
            Positioned(
              right: -screenWidth * 0.08,
              bottom: 0,
              child: Image.asset(
                'assets/images/cloud.png',
                width: screenWidth * 0.50,
                fit: BoxFit.fitWidth,
                errorBuilder: (_, __, ___) => const SizedBox.shrink(),
              ),
            ),

            Positioned(
              top: screenHeight * 0.10,
              left: animationCloud1.value,
              child: Image.asset(
                'assets/images/cloud.png',
                width: 140,
                errorBuilder: (_, __, ___) => const SizedBox.shrink(),
              ),
            ),
            Positioned(
              top: screenHeight * 0.22,
              left: animationCloud2.value,
              child: Opacity(
                opacity: 0.85,
                child: Image.asset(
                  'assets/images/cloud.png',
                  width: 110,
                  errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                ),
              ),
            ),
            Positioned(
              top: screenHeight * 0.15,
              left: animationCloud3.value,
              child: Opacity(
                opacity: 0.75,
                child: Image.asset(
                  'assets/images/cloud.png',
                  width: 90,
                  errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                ),
              ),
            ),

            Positioned(
              top: screenHeight * 0.18,
              left: animationBirds1.value,
              child: Image.asset(
                'assets/images/bird.webp',
                width: 70,
                errorBuilder: (_, __, ___) => const SizedBox.shrink(),
              ),
            ),
            Positioned(
              top: screenHeight * 0.12,
              left: animationBirds2.value,
              child: Image.asset(
                'assets/images/bird.webp',
                width: 50,
                errorBuilder: (_, __, ___) => const SizedBox.shrink(),
              ),
            ),

            Positioned(
              top: animationFloatUp2.value,
              left: screenWidth * 0.05 + animationHorizontal2.value,
              child: GestureDetector(
                onTap: () {
                  _toggleBalloon2();
                  setState(() {
                    _tapScale2 = _tapScale2 == 1.0 ? 1.4 : 1.0;
                  });
                },
                child: Transform.rotate(
                  angle: animationRotation2.value,
                  child: Transform.scale(
                    scale: animationPulse2.value * _tapScale2,
                    child: SizedBox(
                      width: animationGrowSize2.value,
                      child: ColorFiltered(
                        colorFilter: const ColorFilter.matrix(<double>[
                          1.2, 0, 0, 0, 20,
                          0, 0.6, 0, 0, 0,
                          0, 0, 0.6, 0, 0,
                          0, 0, 0, 1, 0,
                        ]),
                        child: Image.asset(
                          'assets/images/BeginningGoogleFlutter-Balloon.png',
                          height: balloonHeight * 0.80,
                          width: balloonWidth * 0.80,
                          errorBuilder: (_, __, ___) => Container(
                            height: balloonHeight * 0.80,
                            width: balloonWidth * 0.80,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                colors: [Colors.redAccent, Colors.red],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            Positioned(
              top: animationFloatUp3.value,
              left: screenWidth * 0.62 + animationHorizontal3.value,
              child: GestureDetector(
                onTap: () {
                  _toggleBalloon3();
                  setState(() {
                    _tapScale3 = _tapScale3 == 1.0 ? 1.4 : 1.0;
                  });
                },
                child: Transform.rotate(
                  angle: animationRotation3.value,
                  child: Transform.scale(
                    scale: animationPulse3.value * _tapScale3,
                    child: SizedBox(
                      width: animationGrowSize3.value,
                      child: ColorFiltered(
                        colorFilter: const ColorFilter.matrix(<double>[
                          0.6, 0, 0, 0, 0,
                          0, 1.2, 0, 0, 20,
                          0, 0, 0.6, 0, 0,
                          0, 0, 0, 1, 0,
                        ]),
                        child: Image.asset(
                          'assets/images/BeginningGoogleFlutter-Balloon.png',
                          height: balloonHeight * 0.90,
                          width: balloonWidth * 0.90,
                          errorBuilder: (_, __, ___) => Container(
                            height: balloonHeight * 0.90,
                            width: balloonWidth * 0.90,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                colors: [
                                  Colors.lightGreenAccent,
                                  Colors.green,
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            Positioned(
              top: animationFloatUp.value,
              left: (screenWidth - animationGrowSize.value) / 2 +
                  animationHorizontal.value,
              child: GestureDetector(
                onTap: () {
                  _toggleBalloon1();
                  setState(() {
                    _tapScale = _tapScale == 1.0 ? 1.4 : 1.0;
                  });
                },
                child: Transform.rotate(
                  angle: animationRotation.value,
                  child: Transform.scale(
                    scale: animationPulse.value * _tapScale,
                    child: SizedBox(
                      width: animationGrowSize.value,
                      child: child,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          Transform.translate(
            offset: const Offset(6, 10),
            child: Opacity(
              opacity: 0.3,
              child: ColorFiltered(
                colorFilter: const ColorFilter.mode(
                  Colors.black,
                  BlendMode.srcIn,
                ),
                child: Image.asset(
                  'assets/images/BeginningGoogleFlutter-Balloon.png',
                  height: balloonHeight,
                  width: balloonWidth,
                ),
              ),
            ),
          ),
          Image.asset(
            'assets/images/BeginningGoogleFlutter-Balloon.png',
            height: balloonHeight,
            width: balloonWidth,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: balloonHeight,
                width: balloonWidth,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    center: Alignment(-0.3, -0.4),
                    radius: 0.9,
                    colors: [
                      Colors.white,
                      Colors.lightBlueAccent,
                      Colors.blue,
                      Colors.indigo,
                    ],
                  ),
                ),
                child: const Center(
                  child: Icon(
                    Icons.image_not_supported,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}