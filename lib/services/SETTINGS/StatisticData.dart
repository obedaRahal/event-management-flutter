
import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class StatisticsData {
  Crud crud;
  StatisticsData(this.crud);
  getStatisticsDigitalData() async {
    print('getStatisticsDigitalData');
    var response = await crud.getMethod(AppLink.getStatisticsDigital);
    return response.fold((l) => l, (r) => r);
  }

  getStatisticsUserCountData() async {
    print('get Statistic User Count Data');
    var response = await crud.getMethod(AppLink.getStatisticsUserCount);
    return response.fold((l) => l, (r) => r);
  }

  getStatisticsSchemeData() async {
    print('get Statistic Scheme Data');
    var response = await crud.getMethod(AppLink.getStatisticsScheme);
    return response.fold((l) => l, (r) => r);
  }
}
