enum DownloadStatus {
  idle,
  downloading,
  paused,
  completed,
  failed,
  verifying,
}

class DownloadState {
  final String resourceId;
  final double progress; // 0.0 to 1.0
  final DownloadStatus status;
  final String? error;

  DownloadState({
    required this.resourceId,
    this.progress = 0.0,
    this.status = DownloadStatus.idle,
    this.error,
  });

  DownloadState copyWith({
    String? resourceId,
    double? progress,
    DownloadStatus? status,
    String? error,
  }) {
    return DownloadState(
      resourceId: resourceId ?? this.resourceId,
      progress: progress ?? this.progress,
      status: status ?? this.status,
      error: error ?? this.error,
    );
  }
}
