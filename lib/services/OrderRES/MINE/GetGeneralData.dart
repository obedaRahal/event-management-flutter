// ignore_for_file: file_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class GeneralData{
  Crud crud;
  GeneralData(this.crud);
  
  getgenetalData(int id) async {
    var response = await crud.getMethodById(AppLink.generalDataEvent,id);
    return response.fold((l) => l, (r) => r);
  }
  getDetailsData(int id,String complementOfURL) async {
    var response = await crud.getMethodByIdAndComplementOfURL(AppLink.detailsDataEvent,id,complementOfURL);
    return response.fold((l) => l, (r) => r);
  }

  getBillData(int id) async {
    var response = await crud.getMethodById(AppLink.BillData,id);
    return response.fold((l) => l, (r) => r);
  }
  

  getQRData(int id,String complementOfURL) async {
    var response = await crud.getMethodByIdAndComplementOfURL(AppLink.detailsDataEvent,id,complementOfURL);
    return response.fold((l) => l, (r) => r);
  }

  generatePDFData(int id) async {
    var response = await crud.getMethodByIdFORPDF(AppLink.generatePDF,id);
    return response.fold((l) => l, (r) => r);
  }
}

