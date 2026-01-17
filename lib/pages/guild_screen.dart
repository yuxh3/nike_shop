import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shop_nike/pages/on_board_helper.dart';
import '../router/nike_router.dart';

class GuildScreen extends StatefulWidget {
  const GuildScreen({super.key});

  @override
  State<GuildScreen> createState() => _GuildScreenState();
}

class _GuildScreenState extends State<GuildScreen> {
  int currentImageIndex = 0;
  int animationCount = 0;
  final List<String> imagePaths = [
    'assets/images/nike.webp',
    'assets/images/jordan.png',
  ];

  @override
  void initState() {
    super.initState();
    _startAnimation();
  }

  void _startAnimation() {
    if (animationCount >= 6) {
      OnBoardHelper.markOnboardingSeen();
      context.go(NikeRouter.home);
      return;
    }

    setState(() {
      animationCount++;
    });

    Future.delayed(const Duration(milliseconds: 1500), () {
      _startAnimation();
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = (animationCount - 1) % 2; // 当前要显示的图索引
    final imagePath = imagePaths[currentIndex];
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 1200),
          switchInCurve: Curves.elasticOut, // 进场弹性放大
          switchOutCurve: Curves.easeIn,    // 退场快速淡出（可选）
          transitionBuilder: (Widget child, Animation<double> animation) {
            // 缩放 + 淡入
            return ScaleTransition(
              scale: animation,
              child: FadeTransition(
                opacity: animation,
                child: child,
              ),
            );
          },
          child: Image.asset(
            imagePath,
            key: ValueKey(animationCount), // 👈 关键！让 Flutter 知道这是新图片
            width: 200,
            height: 200,
            color: Colors.white,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }

  _buildLogo() {
    return Center(
      child: Image.asset(
        'assets/images/jordan.png',
        fit: BoxFit.fitWidth,
        color: Colors.black,
        width: 240,
      ),
    );
  }
}
