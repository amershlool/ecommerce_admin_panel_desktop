import 'dart:convert';
import 'dart:io';
import 'package:adminluxeaura/core/class/statusRequest.dart';
import 'package:adminluxeaura/core/function/checkinternet.dart';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
class Crud {

  Future<Either<StatusRequest, Map>> postData( String linkUrl, Map data) async {
      if (await checkInternet()) {
        print("+++++++++++++++++++++++postData++++++++++++++++++++++++++++++++");

        var response = await http.post(Uri.parse(linkUrl), body: data);
        if (response.statusCode == 200 || response.statusCode == 201) {
          Map responseBody = jsonDecode(response.body);
          print("+++++++++++++++++++++++responseBodyYes++++++++++++++++++++++++++++++++ $responseBody");
          return Right(responseBody);

        } else {
          print("+++++++++++++++++++++++responseBody else ++++++++++++++++++++++++++++++++");
          return const Left(StatusRequest.serverFailure);
        }

      } else {

        return const Left(StatusRequest.offLineFailure);
      }
  }
  Future<Either<StatusRequest, Map>> postDataWithFile(
      String linkUrl,
      Map<String, String> fields,
      List<String> filePaths,
      String fileFieldName
      ) async {
    if (await checkInternet()) {
      try {
        // 1- إنشاء طلب من نوع Multipart
        var request = http.MultipartRequest('POST', Uri.parse(linkUrl));

        // 2- إضافة البيانات النصية إلى الطلب
        fields.forEach((key, value) {
          request.fields[key] = value;
        });

        // 3- إضافة جميع الملفات إلى الطلب
        for (var path in filePaths) {
          request.files.add(await http.MultipartFile.fromPath(
            fileFieldName,
            path,
            filename: path.split('/').last,
          ));
        }

        // 4- إرسال الطلب إلى السيرفر
        var response = await request.send();

        // 5- قراءة استجابة السيرفر
        var responseBody = await response.stream.bytesToString();

        // 6- تحويل الاستجابة من JSON إلى Map
        Map result = jsonDecode(responseBody);

        return Right(result);
      } catch (e) {
        print("Error in postDataWithFile: $e");
        return const Left(StatusRequest.serverFailure);
      }
    } else {
      return const Left(StatusRequest.offLineFailure);
    }
  }
  Future<Either<StatusRequest, Map>> postProductWithImages(
      String linkUrl,
      Map<String, String> fields,
      Map<String, List<String>> imageFiles,
      String jsonDataField,
      String jsonData
      ) async {
    if (await checkInternet()) {
      try {
        print("=============== Starting postProductWithImages ===============");
        print("📊 Fields to send: $fields");
        print("📊 Image files structure: $imageFiles");
        print("📊 JSON data: $jsonData");

        var request = http.MultipartRequest('POST', Uri.parse(linkUrl));

        // 1. إضافة البيانات النصية
        fields.forEach((key, value) {
          request.fields[key] = value;
        });

        // 2. إضافة حقل JSON للصور الفرعية
        request.fields[jsonDataField] = jsonData;

        // 3. إضافة الملفات بشكل صحيح
        for (var entry in imageFiles.entries) {
          String fieldName = entry.key;
          List<String> filePaths = entry.value;

          print("📁 Processing field: $fieldName with ${filePaths.length} files");

          // 🔴 FIXED: إذا كانت additional_images (صور متعددة)
          if (fieldName == "additional_images" && filePaths.length > 1) {
            // إضافة كل صورة باسم حقل فريد: additional_images[0], additional_images[1], etc.
            for (int i = 0; i < filePaths.length; i++) {
              try {
                var file = File(filePaths[i]);
                if (await file.exists()) {
                  // 🔴 FIXED: استخدام أسماء حقول مفهرسة
                  String indexedFieldName = "${fieldName}[$i]";

                  request.files.add(await http.MultipartFile.fromPath(
                    indexedFieldName,  // additional_images[0], additional_images[1], etc.
                    filePaths[i],
                    filename: "${DateTime.now().millisecondsSinceEpoch}_${filePaths[i].split('/').last}",
                  ));

                  print("✅ Added file #${i+1}: ${filePaths[i]} to field: $indexedFieldName");
                } else {
                  print("❌ File not found: ${filePaths[i]}");
                }
              } catch (e) {
                print("❌ Error adding file ${filePaths[i]}: $e");
              }
            }
          } else {
            // للملفات المفردة (main_image أو single files)
            for (int i = 0; i < filePaths.length; i++) {
              try {
                var file = File(filePaths[i]);
                if (await file.exists()) {
                  request.files.add(await http.MultipartFile.fromPath(
                    fieldName,
                    filePaths[i],
                    filename: filePaths[i].split('/').last,
                  ));
                  print("✅ Added file: ${filePaths[i]} to field: $fieldName");
                } else {
                  print("❌ File not found: ${filePaths[i]}");
                }
              } catch (e) {
                print("❌ Error adding file ${filePaths[i]}: $e");
              }
            }
          }
        }

        // 4. إرسال الطلب
        print("🚀 Sending request to: $linkUrl");
        var response = await request.send();
        print("📥 Response status: ${response.statusCode}");

        // 5. قراءة الاستجابة
        var responseBody = await response.stream.bytesToString();
        print("📦 Response body: $responseBody");


        // 7. تحويل الاستجابة
        try {
          Map result = jsonDecode(responseBody);

          if (response.statusCode == 200 || response.statusCode == 201) {
            print("✅ Successfully sent product with images");
            return Right(result);
          } else {
            print("❌ Server error: ${response.statusCode}");
            return const Left(StatusRequest.serverFailure);
          }
        } catch (e) {
          print("❌ Error parsing JSON: $e");
          print("📝 Response that failed to parse: $responseBody");
          return const Left(StatusRequest.serverFailure);
        }
      } catch (e) {
        print("❌ Error in postProductWithImages: $e");
        return const Left(StatusRequest.serverFailure);
      }
    } else {
      return const Left(StatusRequest.offLineFailure);
    }
  }}
