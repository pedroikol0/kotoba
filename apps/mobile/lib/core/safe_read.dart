/// Reading stored values that may not have the type we wrote: a restored
/// backup or a damaged box must never stop the app from opening.
int? readInt(Object? v) => v is num && v.isFinite ? v.toInt() : null;
