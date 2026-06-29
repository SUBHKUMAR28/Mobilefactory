

class ToggleStatusResponse {
  final bool success;
  final String message;
  final bool isActive;

  ToggleStatusResponse({
    required this.success,
    required this.message,
    required this.isActive,
  });

  factory ToggleStatusResponse.fromJson(Map<String, dynamic> json) {
    return ToggleStatusResponse(
      success: json["success"] ?? false,
      message: json["message"] ?? "",
      isActive: json["data"]?["isActive"] ?? false,
    );
  }
}