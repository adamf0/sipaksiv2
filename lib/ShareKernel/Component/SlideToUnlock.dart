import 'package:flutter/material.dart';
import 'package:sipaksi/ShareKernel/Component/ShinyText.dart';

enum SlideStatus { idle, loading, error, success }

class SlideToUnlock extends StatefulWidget {
  final SlideStatus status;
  final VoidCallback onUnlockRequested;
  final bool enabled;

  const SlideToUnlock({
    super.key,
    required this.status,
    required this.onUnlockRequested,
    this.enabled = true,
  });

  @override
  State<SlideToUnlock> createState() => _SlideToUnlockState();
}

class _SlideToUnlockState extends State<SlideToUnlock> {
  double _dragPosition = 0.0;
  double _maxDrag = 0.0;

  @override
  void didUpdateWidget(SlideToUnlock oldWidget) {
    super.didUpdateWidget(oldWidget);

    // reset posisi saat idle atau error (biar bisa dicoba lagi)
    if (widget.status == SlideStatus.idle ||
        widget.status == SlideStatus.error) {
      setState(() => _dragPosition = 0.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    const thumbSize = 32.0;
    const heightSlider = 50.0;
    const horizontalPadding = 10.0;

    final scheme = Theme.of(context).colorScheme;

    final baseColor = !widget.enabled
        ? Colors.grey
        : switch (widget.status) {
            SlideStatus.idle => scheme.primary,
            SlideStatus.loading => scheme.primary,
            SlideStatus.error => scheme.error,
            SlideStatus.success => scheme.primary,
          };

    // boleh drag ketika bukan loading dan bukan success.
    final canDrag = widget.enabled &&
        widget.status != SlideStatus.loading &&
        widget.status != SlideStatus.success;

    return AbsorbPointer(
      // ketika success, absorb semua pointer sehingga UI "locked" sampai parent menutup sheet
      absorbing: widget.status == SlideStatus.success,
      child: LayoutBuilder(
        builder: (context, constraints) {
          _maxDrag = constraints.maxWidth - thumbSize - (horizontalPadding * 2);

          final swipeFraction = (_dragPosition / _maxDrag).clamp(0.0, 1.0);

          final trackColor = Color.lerp(
            baseColor.withOpacity(0.9),
            baseColor.withOpacity(0.7),
            (swipeFraction / 0.4).clamp(0.0, 1.0),
          )!;

          final hintOpacity = 1.0 - (swipeFraction / 0.35).clamp(0.0, 1.0);

          final hintText = switch (widget.status) {
            SlideStatus.error => "Gagal. Geser lagi",
            SlideStatus.loading => "Mengirim...",
            _ => "Geser untuk kirim data",
          };

          return Container(
            height: heightSlider,
            padding: const EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: trackColor,
              borderRadius: BorderRadius.circular(28),
            ),
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [
                // Hint text dengan AnimatedSwitcher (smooth)
                Opacity(
                  opacity: hintOpacity,
                  child: Center(
                    child: Padding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: thumbSize + 8),
                      child: !widget.enabled
                          ? Text(
                              "Data belum lengkap",
                              style: TextStyle(color: Colors.white),
                            )
                          : AnimatedSwitcher(
                              duration: const Duration(milliseconds: 300),
                              child: ShinyText(
                                key: ValueKey(hintText),
                                text: hintText,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(fontWeight: FontWeight.w600),
                              ),
                            ),
                    ),
                  ),
                ),

                // Thumb
                Positioned(
                  left: _dragPosition,
                  child: GestureDetector(
                    // gunakan behavior supaya area yang transparan juga menerima taps jika perlu
                    behavior: HitTestBehavior.translucent,
                    // PASANG handler HANYA bila boleh drag
                    onHorizontalDragUpdate: canDrag
                        ? (details) {
                            setState(() {
                              _dragPosition = (_dragPosition + details.delta.dx)
                                  .clamp(0.0, _maxDrag);
                            });
                          }
                        : null,
                    onHorizontalDragEnd: canDrag
                        ? (details) {
                            if (_dragPosition > _maxDrag * 0.8) {
                              setState(() {
                                _dragPosition = _maxDrag;
                              });
                              widget.onUnlockRequested();
                            } else {
                              setState(() {
                                _dragPosition = 0.0;
                              });
                            }
                          }
                        : null,
                    child: Container(
                      width: thumbSize,
                      height: thumbSize,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      padding: const EdgeInsets.all(8),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        transitionBuilder: (child, animation) =>
                            ScaleTransition(scale: animation, child: child),
                        child: switch (widget.status) {
                          SlideStatus.loading => CircularProgressIndicator(
                              key: const ValueKey("loading"),
                              strokeWidth: 2,
                              valueColor:
                                  AlwaysStoppedAnimation<Color>(baseColor),
                            ),
                          SlideStatus.error => Icon(
                              key: const ValueKey("error"),
                              Icons.close,
                              color: baseColor,
                              size: 18,
                            ),
                          SlideStatus.success => Icon(
                              key: const ValueKey("success"),
                              Icons.check,
                              color: baseColor,
                              size: 18,
                            ),
                          _ => Icon(
                              key: const ValueKey("idle"),
                              Icons.arrow_forward,
                              color: baseColor,
                              size: 18,
                            ),
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
