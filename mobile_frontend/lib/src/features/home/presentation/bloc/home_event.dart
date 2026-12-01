abstract class HomeEvent {}

class FetchEmployees implements HomeEvent {
  final int? offset;
  final int? limit;

  const FetchEmployees({this.offset, this.limit});
}
