/// Enhanced API Methods with Comprehensive Logging
/// 
/// This class provides HTTP methods (GET, POST, PUT, DELETE, PATCH) with detailed logging:
/// 
/// Features:
/// - 📡 Request counter for tracking API calls
/// - ⏰ Timestamp for each request/response
/// - 🌐 Complete URL logging
/// - 📋 Request/Response headers (with sensitive data masking)
/// - 📦 Request/Response body formatting
/// - ✅ Status code indicators with emojis
/// - 📊 Response size information
/// - 🚀 Clear separation between different API calls
/// 
/// Usage:
/// ```dart
/// final api = ApiMethods();
/// final response = await api.get(url: 'users');
/// ```
/// 
/// Logging Output Example:
/// ```
/// 🚀======================================================================🚀
/// 📡 API REQUEST #1 - GET
/// ℹ️  Fetching data from server
/// 🚀======================================================================🚀
/// ⏰ TIMESTAMP: 2024-01-15 10:30:45.123
/// 
/// 🌐 URL:
///    https://api.example.com/users
/// 
/// 📋 REQUEST HEADERS:
///    Content-type: application/json
///    Authorization: Bearer ***1234
/// 
/// 📥 RESPONSE:
///    Status Code: 200
///    Status Message: OK
///    ✅ Status: SUCCESS
/// 
/// 📦 RESPONSE BODY:
///    {
///      "data": [...]
///    }
/// 
/// 📊 RESPONSE SIZE: 1024 characters
/// 🚀======================================================================🚀
/// ```
/// 
/// created by eng nour othman ***
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:path/path.dart';

import '../resource/constant_manager.dart';
import '../storage/shared/shared_pref.dart';
import 'api_url.dart';

class ApiMethods {
  late Map<String, String> headers;
  final bool? isSecondBaseUrl;
  static int _requestCounter = 0;

  ApiMethods({Map<String, String>? header, this.isSecondBaseUrl}) {
    if (header == null) {
      headers = {
        "Content-type": "application/json",
        "Accept": "application/json",
      };
      if (AppSharedPreferences.getToken().isNotEmpty) {
        headers['Authorization'] = 'Bearer ${AppSharedPreferences.getToken()}';
      }
    } else {
      headers = header;
    }
  }

  //Filter Map From Incorrect Or Empty Values Function
  //with deafult value for each data type
  Map<String, dynamic> filterRequest(Map<String, dynamic> inputMap) {
    final filteredMap = inputMap
      ..removeWhere((key, value) =>
      value == null ||
          value == DateTime(0) ||
          value == '' ||
          value == -1 ||
          value == {} ||
          value == '{}' ||
          value is Map && value.isEmpty ||
          value == "0000-01-01" ||
          value == [] ||
          value == "0000-01-0");
    //Looping To Check Also The Objeccts Inside The Request
    filteredMap.forEach(
          (key, value) {
        if (value is Map<String, dynamic>) {
          filterRequest(value);
          filteredMap[key] = filterRequest(value);
        }
      },
    );
    return filteredMap;
  }

  // Enhanced logging method with better formatting and separation
  void _printApiLog(String method, String url, Map<String, String>? headers, dynamic body, http.Response? response, {String? additionalInfo}) {
    _requestCounter++;
    
    print('\n' + '🚀' + '=' * 78 + '🚀');
    print('📡 API REQUEST #$_requestCounter - $method');
    if (additionalInfo != null) {
      print('ℹ️  $additionalInfo');
    }
    print('🚀' + '=' * 78 + '🚀');
    
    // Print timestamp
    print('⏰ TIMESTAMP: ${DateTime.now().toString()}');
    print('');
    
    // Print URL
    print('🌐 URL:');
    print('   $url');
    print('');
    
    // Print Headers
    if (headers != null && headers.isNotEmpty) {
      print('📋 REQUEST HEADERS:');
      headers.forEach((key, value) {
        // Mask sensitive headers
        if (key.toLowerCase().contains('authorization')) {
          print('   $key: Bearer ***${value.substring(value.length - 4)}');
        } else {
          print('   $key: $value');
        }
      });
      print('');
    }
    
    // Print Request Body
    if (body != null) {
      print('📦 REQUEST BODY:');
      if (body is Map) {
        print('   ${JsonEncoder.withIndent('   ').convert(body)}');
      } else if (body is String) {
        print('   $body');
      } else {
        print('   ${body.toString()}');
      }
      print('');
    }
    
    // Print Response
    if (response != null) {
      print('📥 RESPONSE:');
      print('   Status Code: ${response.statusCode}');
      print('   Status Message: ${response.reasonPhrase}');
      
      // Color code status
      if (response.statusCode >= 200 && response.statusCode < 300) {
        print('   ✅ Status: SUCCESS');
      } else if (response.statusCode >= 400 && response.statusCode < 500) {
        print('   ⚠️  Status: CLIENT ERROR');
      } else if (response.statusCode >= 500) {
        print('   ❌ Status: SERVER ERROR');
      } else {
        print('   ℹ️  Status: INFO');
      }
      print('');
      
      // Print Response Headers
      if (response.headers.isNotEmpty) {
        print('📋 RESPONSE HEADERS:');
        response.headers.forEach((key, value) {
          print('   $key: $value');
        });
        print('');
      }
      
      // Print Response Body
      if (response.body.isNotEmpty) {
        print('📦 RESPONSE BODY:');
        try {
          // Try to format as JSON
          final jsonResponse = json.decode(response.body);
          print('   ${JsonEncoder.withIndent('   ').convert(jsonResponse)}');
        } catch (e) {
          // If not JSON, print as string
          print('   ${response.body}');
        }
      } else {
        print('📦 RESPONSE BODY: (Empty)');
      }
      
      // Print response size
      print('');
      print('📊 RESPONSE SIZE: ${response.body.length} characters');
    }
    
    print('🚀' + '=' * 78 + '🚀');
    print(''); // Extra line for better separation
  }

  //Using this function for all get requests
  //When the parameter does not needed set as empty value
  Future<http.Response> get(
      {required String url,
        Map<String, dynamic>? path,
        Map<String, dynamic>? query}) async {
    late Map<String, String> newHeaders;
    newHeaders = headers;
    newHeaders.remove("Content-type");
    if (query != null) {
      query = filterRequest(query);
    }
    if (path != null) {
      path = filterRequest(path);
    }

    Uri finalUri;
    if (path != null && query != null && query.isNotEmpty && path.isNotEmpty) {
      finalUri = ApiUrl(url, useSecondBaseUrl: isSecondBaseUrl)
          .getPath(path)
          .getQuery(query)
          .getLink();
    } else if (query != null && query.isNotEmpty) {
      finalUri = ApiUrl(url, useSecondBaseUrl: isSecondBaseUrl)
          .getQuery(query)
          .getLink();
    } else if (path != null && path.isNotEmpty) {
      finalUri = ApiUrl(url, useSecondBaseUrl: isSecondBaseUrl)
          .getPath(path)
          .getLink();
    } else {
      finalUri = ApiUrl(url, useSecondBaseUrl: isSecondBaseUrl).getLink();
    }

    // Print request log
    _printApiLog('GET', finalUri.toString(), newHeaders, null, null, 
        additionalInfo: 'Fetching data from server');

    final response = await http.get(finalUri, headers: newHeaders);

    // Print response log
    _printApiLog('GET', finalUri.toString(), null, null, response, 
        additionalInfo: 'Data retrieval completed');

    return response;
  }

  //Using this function for all post requests
  //When the parameter does not needed set as empty value
  Future<http.Response> post(
      {required String url,
        Map<String, dynamic>? body,
        Map<String, dynamic>? query}) async {
    if (query != null) {
      query = filterRequest(query);
    }
    if (body != null) {
      body = filterRequest(body);
    }
    Uri finalUri;
    if (body != null && query != null && query.isNotEmpty) {
      finalUri = ApiUrl(url, useSecondBaseUrl: isSecondBaseUrl)
          .getQuery(query)
          .getLink();
    } else if (query != null && query.isNotEmpty) {
      finalUri = ApiUrl(url, useSecondBaseUrl: isSecondBaseUrl)
          .getQuery(query)
          .getLink();
    } else {
      finalUri = ApiUrl(url, useSecondBaseUrl: isSecondBaseUrl).getLink();
    }

    // Print request log
    _printApiLog('POST', finalUri.toString(), headers, body, null, 
        additionalInfo: 'Sending data to server');

    final response = await http.post(finalUri,
        body: body != null ? jsonEncode(body) : null, headers: headers);

    // Print response log
    _printApiLog('POST', finalUri.toString(), null, null, response, 
        additionalInfo: 'Data submission completed');

    return response;
  }

  //Using this function for all put requests
  //When the parameter does not needed set as empty value
  Future<http.Response> put(
      {required String url, body, required Map<String, dynamic> query}) async {
    query = filterRequest(query);
    Uri finalUri;
    if (query.isEmpty) {
      finalUri = ApiUrl(url, useSecondBaseUrl: isSecondBaseUrl).getLink();
    } else {
      finalUri = ApiUrl(url, useSecondBaseUrl: isSecondBaseUrl)
          .getQuery(query)
          .getLink();
    }

    // Print request log
    _printApiLog('PUT', finalUri.toString(), headers, body, null, 
        additionalInfo: 'Updating data on server');

    final response = await http.put(finalUri, body: jsonEncode(body), headers: headers);

    // Print response log
    _printApiLog('PUT', finalUri.toString(), null, null, response, 
        additionalInfo: 'Data update completed');

    return response;
  }

  Future<http.Response> delete({
    required String url,
    required path,
  }) async {
    headers.removeWhere((key, value) => key.toLowerCase() == 'content-type');
    Uri finalUri = ApiUrl(url, useSecondBaseUrl: isSecondBaseUrl).getLink();

    // Print request log
    _printApiLog('DELETE', finalUri.toString(), headers, null, null, 
        additionalInfo: 'Deleting data from server');

    final response = await http.delete(finalUri, headers: headers, body: {});

    // Print response log
    _printApiLog('DELETE', finalUri.toString(), null, null, response, 
        additionalInfo: 'Data deletion completed');

    return response;
  }

  Future<http.Response> postWithMultiFile(
      {required String url,
        required Map data,
        required List<File> files,
        String? imageKey}) async {
    var multiPartRequest = http.MultipartRequest(
        'POST', Uri.parse('https://${AppConstantManager.baseUrl}/$url'));

    for (var image in files) {
      var stream = http.ByteStream(image.openRead());
      var length = await image.length();
      var multipartFile = http.MultipartFile(
        imageKey ?? 'photos[]',
        stream,
        length,
        filename: basename(image.path),
      );
      multiPartRequest.files.add(multipartFile);
    }

    multiPartRequest.headers.addAll({
      'Authorization': 'Bearer ${AppSharedPreferences.getToken()}',
    });

    data.forEach((key, value) {
      multiPartRequest.fields[key.toString()] = value.toString();
    });

    // Enhanced logging for multipart requests
    _requestCounter++;
    print('\n' + '🚀' + '=' * 78 + '🚀');
    print('📡 API REQUEST #$_requestCounter - POST MULTIFILE');
    print('ℹ️  Uploading files to server');
    print('🚀' + '=' * 78 + '🚀');
    print('⏰ TIMESTAMP: ${DateTime.now().toString()}');
    print('');
    print('🌐 URL:');
    print('   ${multiPartRequest.url}');
    print('');
    print('📋 REQUEST HEADERS:');
    multiPartRequest.headers.forEach((key, value) {
      if (key.toLowerCase().contains('authorization')) {
        print('   $key: Bearer ***${value.substring(value.length - 4)}');
      } else {
        print('   $key: $value');
      }
    });
    print('');
    print('📦 FILES TO UPLOAD:');
    print('   Total files: ${files.length}');
    files.forEach((file) {
      print('   - ${basename(file.path)}');
    });
    print('');
    print('📦 FORM FIELDS:');
    data.forEach((key, value) {
      print('   $key: $value');
    });
    print('🚀' + '=' * 78 + '🚀');
    print('');

    http.StreamedResponse streamedResponse = await multiPartRequest.send();
    final response = await http.Response.fromStream(streamedResponse);

    // Print response log
    _printApiLog('POST MULTIFILE', multiPartRequest.url.toString(), null, null, response, 
        additionalInfo: 'File upload completed');

    return response;
  }

  //Using this function for all patch requests
  //When the parameter does not needed set as empty value
  Future<http.Response> patch(
      {required String url,
        Map<String, dynamic>? body,
        Map<String, dynamic>? query}) async {
    if (query != null) {
      query = filterRequest(query);
    }

    if (body != null) {
      body = filterRequest(body);
    }
    Uri finalUri;
    if (body != null && query != null && query.isNotEmpty) {
      finalUri = ApiUrl(url, useSecondBaseUrl: isSecondBaseUrl)
          .getQuery(query)
          .getLink();
    } else if (query != null && query.isNotEmpty) {
      finalUri = ApiUrl(url, useSecondBaseUrl: isSecondBaseUrl)
          .getQuery(query)
          .getLink();
    } else {
      finalUri = ApiUrl(url, useSecondBaseUrl: isSecondBaseUrl).getLink();
    }

    // Print request log
    _printApiLog('PATCH', finalUri.toString(), headers, body, null, 
        additionalInfo: 'Partially updating data on server');

    final response = await http.patch(finalUri,
        body: body != null ? jsonEncode(body) : null, headers: headers);

    // Print response log
    _printApiLog('PATCH', finalUri.toString(), null, null, response, 
        additionalInfo: 'Partial data update completed');

    return response;
  }

  // Method to reset request counter (useful for testing or debugging)
  static void resetRequestCounter() {
    _requestCounter = 0;
    print('🔄 API Request counter reset to 0');
  }

  // Method to get current request count
  static int getCurrentRequestCount() {
    return _requestCounter;
  }

}
