// ============================================================================
//  lib/firebase_options.dart — PLACEHOLDER
//
//  Este archivo es generado automáticamente por FlutterFire CLI.
//  Ejecuta el siguiente comando para generar el real:
//
//    dart pub global activate flutterfire_cli
//    flutterfire configure
//
//  → Selecciona "artesanias-andinas-uac" en la lista
//  → Esto sobrescribirá este archivo con tus claves reales
//  → También generará android/app/google-services.json
//
//  ⚠ NO uses este archivo placeholder en producción.
// ============================================================================

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions: Linux no es soportado. '
          'Ejecuta: flutterfire configure',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions: Plataforma desconocida. '
          'Ejecuta: flutterfire configure',
        );
    }
  }

  // ── REEMPLAZA ESTOS VALORES CON LOS DE TU PROYECTO FIREBASE ──────────────
  // Ejecuta: flutterfire configure

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCq4LSyrZzetc-tDqqTVV2Skd0PNqEf6Kg',
    appId: '1:1070090569494:web:be1d09f578657f3adc3237',
    messagingSenderId: '1070090569494',
    projectId: 'artesanias-andinas-ed06f',
    authDomain: 'artesanias-andinas-ed06f.firebaseapp.com',
    storageBucket: 'artesanias-andinas-ed06f.firebasestorage.app',
    measurementId: 'G-LJS123940X',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCyRGf_aB5QPmgadUNyTV4RCT2PPS7YSyE',
    appId: '1:1070090569494:android:2f6d29dc5b0ca214dc3237',
    messagingSenderId: '1070090569494',
    projectId: 'artesanias-andinas-ed06f',
    storageBucket: 'artesanias-andinas-ed06f.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyD4VJIpfA2L_1fAW-iSTa6Cae8eEPE-3WY',
    appId: '1:1070090569494:ios:92937420c5fcc25bdc3237',
    messagingSenderId: '1070090569494',
    projectId: 'artesanias-andinas-ed06f',
    storageBucket: 'artesanias-andinas-ed06f.firebasestorage.app',
    iosBundleId: 'com.example.artesaniasAndinas',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyD4VJIpfA2L_1fAW-iSTa6Cae8eEPE-3WY',
    appId: '1:1070090569494:ios:92937420c5fcc25bdc3237',
    messagingSenderId: '1070090569494',
    projectId: 'artesanias-andinas-ed06f',
    storageBucket: 'artesanias-andinas-ed06f.firebasestorage.app',
    iosBundleId: 'com.example.artesaniasAndinas',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyCq4LSyrZzetc-tDqqTVV2Skd0PNqEf6Kg',
    appId: '1:1070090569494:web:8804ebb2e839c5addc3237',
    messagingSenderId: '1070090569494',
    projectId: 'artesanias-andinas-ed06f',
    authDomain: 'artesanias-andinas-ed06f.firebaseapp.com',
    storageBucket: 'artesanias-andinas-ed06f.firebasestorage.app',
    measurementId: 'G-JNY42DVNN8',
  );

}