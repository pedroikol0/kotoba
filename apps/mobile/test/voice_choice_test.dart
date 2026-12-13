import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/features/study/voice_choice.dart';

void main() {
  const local = {'name': 'ja-jp-x-jab-local', 'network_required': '0'};
  const server = {'name': 'ja-jp-x-jab-network', 'network_required': '1'};
  const google = {'name': 'Google 日本語'};
  const kyoko = {'name': 'Kyoko'};
  const other = {'name': 'Haruka'};

  test('Google voices come first', () {
    expect(preferredVoice([other, kyoko, google]), google);
    expect(preferredVoice([local, server]), server);
    expect(preferredVoice([other, kyoko]), kyoko);
  });

  test('without a connection a voice on the device is used', () {
    expect(preferredVoice([server, local], online: false), local);
    expect(preferredVoice([google, other], online: false), other);
  });

  test('a server voice is still better than none', () {
    expect(preferredVoice([server], online: false), server);
    expect(preferredVoice([]), isNull);
  });
}
