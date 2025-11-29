

import 'package:ween/core/class/statusRequest.dart';

handlingData(response) {
  if (response == StatusRequest) {
    return response;
  } else {
    return StatusRequest.success;
  }
}
