abstract class HomeEvent {}

class FetchEmployees implements HomeEvent {
  final int? offSet;
  final int? limit;

  const FetchEmployees({this.offSet, this.limit});
}
