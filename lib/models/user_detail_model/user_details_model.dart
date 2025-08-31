import 'package:equatable/equatable.dart';

class UserDetails extends Equatable {
  final String name;
  final String address;
  final String paymentMethod;

  const UserDetails({
    required this.name,
    required this.address,
    required this.paymentMethod,
  });

  @override
  List<Object> get props => [name, address, paymentMethod];
}
