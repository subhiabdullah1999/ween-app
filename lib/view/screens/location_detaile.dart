import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'package:ween/controller/location_detaile_controller.dart';
import 'package:ween/core/constans/appColors.dart';

class LocationDetaile extends StatelessWidget {
  const LocationDetaile({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(LocationDetaileControllerImp());
    return GetBuilder<LocationDetaileControllerImp>(builder: (controller) {
      return Scaffold(
        backgroundColor: AppColors.whiteColor,
        body: SafeArea(
          child: Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            padding: const EdgeInsets.all(10),
            child: controller.explore.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : ListView(
                    children: [
                      Stack(
                        children: [
                          // الصورة الرئيسية
                          _buildMainImage(controller),
                          
                          // زر الرجوع
                          _buildBackButton(controller),
                          
                          // أزرار المفضلة والمشاركة
                          _buildActionButtons(context, controller),
                          
                          // معاينة الصور الصغيرة
                          if (controller.explore.length > 1)
                            _buildThumbnailPreviews(controller),
                        ],
                      ),
                    ],
                  ),
          ),
        ),
      );
    });
  }

  Widget _buildMainImage(LocationDetaileControllerImp controller) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(40),
      child: Image.asset(
        _getCorrectAssetPath(controller.explore[controller.indexItem]["image"]),
        height: 518,
        width: MediaQuery.of(Get.context!).size.width,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          color: Colors.grey[200],
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error, color: Colors.red, size: 50),
              Text('تعذر تحميل الصورة', style: Get.textTheme.titleLarge),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBackButton(LocationDetaileControllerImp controller) {
    return Positioned(
      top: 8,
      left: 10,
      child: InkWell(
        onTap: () => controller.goToBack(),
        child: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: AppColors.whiteColor.withOpacity(0.8),
            shape: BoxShape.circle,
          ),
          child: const Center(
            child: Icon(Icons.arrow_back_ios, size: 14),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, LocationDetaileControllerImp controller) {
    return Positioned(
      top: 8,
      right: 10,
      child: Row(
        children: [
          // زر المفضلة
          InkWell(
            onTap: () => _toggleFavorite(controller),
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: AppColors.whiteColor.withOpacity(0.8),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  controller.isFavorite ? Icons.favorite : Icons.favorite_border,
                  size: 24,
                  color: controller.isFavorite ? Colors.red : Colors.black,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          // زر المشاركة
          InkWell(
            onTap: () => _shareAssetImageWithRetry(
              context,
              controller.explore[controller.indexItem]["image"],
            ),
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: AppColors.whiteColor.withOpacity(0.8),
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Icon(
                  Icons.share,
                  size: 24,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThumbnailPreviews(LocationDetaileControllerImp controller) {
    return Positioned(
      right: 8,
      bottom: 10,
      child: Column(
        children: [
          for (int i = 0; i < (controller.explore.length > 4 ? 3 : controller.explore.length - 1); i++)
            _buildThumbnailItem(controller, i),
        ],
      ),
    );
  }

  Widget _buildThumbnailItem(LocationDetaileControllerImp controller, int index) {
    return InkWell(
      onTap: () => controller.changeIndex(index + 1),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 3),
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: controller.indexItem == index + 1
                ? AppColors.primaryColor
                : AppColors.whiteColor,
            width: 3,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Image.asset(
            _getCorrectAssetPath(controller.explore[index + 1]["image"]),
            fit: BoxFit.cover,
            width: 54,
            height: 54,
          ),
        ),
      ),
    );
  }

  // دالة مشاركة الصورة مع إمكانية إعادة المحاولة
  Future<void> _shareAssetImageWithRetry(BuildContext context, String assetPath) async {
    bool success = false;
    int retryCount = 0;
    
    while (!success && retryCount < 3) {
      try {
        await _shareAssetImage(context, assetPath);
        success = true;
      } catch (e) {
        retryCount++;
        debugPrint('محاولة مشاركة فاشلة ($retryCount): $e');
        if (retryCount >= 3) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('فشل في مشاركة الصورة بعد عدة محاولات'),
              duration: const Duration(seconds: 3),
              action: SnackBarAction(
                label: 'إعادة المحاولة',
                onPressed: () => _shareAssetImageWithRetry(context, assetPath),
              ),
            ),
          );
        }
      }
    }
  }

  // دالة مشاركة الصورة الأساسية
  Future<void> _shareAssetImage(BuildContext context, String assetPath) async {
    try {
      final correctPath = _getCorrectAssetPath(assetPath);
      
      // 1. التحقق من وجود الصورة في الـ assets
      final manifestContent = await rootBundle.loadString('AssetManifest.json');
      final Map<String, dynamic> manifestMap = json.decode(manifestContent);
      
      if (!manifestMap.containsKey(correctPath)) {
        throw Exception('الصورة غير موجودة في المسار: $correctPath');
      }

      // 2. إنشاء ملف مؤقت
      final tempDir = await getTemporaryDirectory();
      final tempFile = File('${tempDir.path}/share_${DateTime.now().millisecondsSinceEpoch}.jpg');
      
      // 3. نسخ الصورة
      final byteData = await rootBundle.load(correctPath);
      await tempFile.writeAsBytes(byteData.buffer.asUint8List());
      
      // 4. التحقق من وجود الملف
      if (!await tempFile.exists()) {
        throw Exception('فشل في إنشاء الملف المؤقت');
      }

      // 5. المشاركة
      await Share.shareXFiles(
        [XFile(tempFile.path)],
        text: 'شارك هذه الصورة من تطبيق Ween',
        subject: 'صورة رائعة من تطبيق Ween',
      );
      
    } catch (e) {
      debugPrint('خطأ في مشاركة الصورة: $e');
      rethrow;
    }
  }

  String _getCorrectAssetPath(String originalPath) {
    if (originalPath.startsWith('assets/')) {
      return originalPath;
    }
    return 'assets/$originalPath';
  }

  void _toggleFavorite(LocationDetaileControllerImp controller) {
    controller.toggleFavorite();
  }
}