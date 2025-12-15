import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/modules/qrcode/controllers/qrcode_controller.dart';

class QRCodeScannerView extends StatefulWidget {
  const QRCodeScannerView({Key? key}) : super(key: key);

  @override
  _QRCodeScannerState createState() => _QRCodeScannerState();
}

class _QRCodeScannerState extends State<QRCodeScannerView> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  // Barcode? result;
  // QRViewController? controller;
  final qrCodeController = Get.find<QrcodeController>();

  @override
  void initState() {
    super.initState();
  }

  @override
  void reassemble() {
    super.reassemble();
    // if (Platform.isAndroid) {
    //   controller!.pauseCamera();
    // }
    //  controller!.resumeCamera();
  }

  @override
  void dispose() {
    super.dispose();
    //controller?.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // var scanArea = (MediaQuery.of(context).size.width < 400 || MediaQuery.of(context).size.height < 400) ? 300.0 : 300.0;
    // return QRView(
    //   key: qrKey,
    //   onQRViewCreated: _onQrCodeReading,
    //   cameraFacing: CameraFacing.back,
    //   overlay: QrScannerOverlayShape(
    //     borderColor: Colors.red,
    //     borderRadius: 10,
    //     borderLength: 30,
    //     borderWidth: 10,
    //     cutOutSize: scanArea,
    //   ),
    //   onPermissionSet: (ctrl, p) => _onPermissionSet(context, ctrl, p),
    // );
    return Container();
  }

  // void _onQrCodeReading(QRViewController controller) {
  //   this.controller = controller;
  //   this.controller?.resumeCamera();
  //   controller.scannedDataStream.listen((scanData) {
  //     controller.pauseCamera();
  //     qrCodeController.setQRViewController(controller);
  //     qrCodeController.showQrcodeWebView(scanData.code);
  //   });
  // }
  //
  // _onPermissionSet(BuildContext context, QRViewController ctrl, bool p) {
  //   if (!p) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(content: Text('no Permission')),
  //     );
  //   }
  // }
}
