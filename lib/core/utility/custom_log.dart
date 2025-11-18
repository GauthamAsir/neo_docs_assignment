import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

class CustomLogPrinter {
  CustomLogPrinter._();

  static bool logOnly = kDebugMode;

  static Logger logger = Logger();

  static void printDebugLog(Object val, Object er, StackTrace st) {
    try {
      if (logOnly) {
        logger.log(Level.debug, val, stackTrace: st, error: er);
      }
    } catch (e, s) {
      logger.log(Level.debug, val, stackTrace: s, error: e);
    }
  }

  static void printLog(Object val) {
    try {
      if (logOnly) {
        logger.log(Level.info, val);
      }
    } catch (e, s) {
      logger.log(Level.debug, val, stackTrace: s, error: e);
    }
  }
}
