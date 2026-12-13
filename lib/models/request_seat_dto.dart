class RequestSeatDto {
  const RequestSeatDto({this.pickupPoint});

  final String? pickupPoint;

  Map<String, dynamic> toJson() => {
        if (pickupPoint != null) 'pickupPoint': pickupPoint,
      };
}
