import 'package:banha_dio/model/login_request.dart';
import 'package:banha_dio/model/login_response.dart';
import 'package:banha_dio/network/api_result.dart';
import 'package:banha_dio/network/api_service.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String? error;
  LoginResponse? loginResponse;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => _login('emilys', 'emilyspass'),
              child: Text('Login'),
            ),
            isLoading ? CircularProgressIndicator() : ViewResult(),
          ],
        ),
      ),
    );
  }

  Future<void> _login(String username, String password) async {
    isLoading = true;
    ApiResult result = await ApiService.instance.login(
      LoginRequest(username: username, password: password),
    );
    Future.delayed(Duration(seconds: 3));
    if (result is ApiSuccess) {
      //success state
      setState(() {
        error = null;
        loginResponse = result.data;
        isLoading = false;
      });
    } else if (result is ApiFailure) {
      //error state
      setState(() {
        error = result.exception.message;
        loginResponse = null;
        isLoading = false;
      });
    } else if (isLoading) {
      //loading state
      setState(() {
        error = null;
        loginResponse = null;
      });
    } else {
      //initial state
      setState(() {
        error = null;
        loginResponse = null;
        isLoading = false;
      });
    }
  }

  Widget ViewResult() {
    if (error == null && loginResponse != null) {
      return Text(
        'Welcome ${loginResponse?.firstName} ${loginResponse?.lastName}',
      );
    } else if (error != null && loginResponse == null) {
      return Text(error!);
    } else {
      return Text('Please press login button');
    }
  }
}

/*
FutureBuilder<LoginResponse>(
          future: ApiService.instance.login(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return Text(
                'Welcome ${snapshot.data?.firstName} ${snapshot.data?.lastName}',
              );
            } else if (snapshot.hasError) {
              return Text(snapshot.error.toString());
            } else {
              return Center(child: CircularProgressIndicator());
            }
          },
        ),
 */
