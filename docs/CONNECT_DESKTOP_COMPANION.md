# Pineapple Music Connect desktop companion

This checkout contains the Android Connect endpoint and protocol, but no
desktop application module, executable, or packaging configuration. The phone
side is implemented in `app/src/main/java/com/music/bitchord/connect`; a
desktop build cannot be produced from this repository alone.

## Existing phone contract

The phone advertises `_bitchord._tcp` with the active port (normally `47231`)
and accepts a WebSocket at `/connect`. The desktop is the dialler, which also
supports a phone hotspot or USB tethering where the phone is the network
gateway. `ConnectProtocol.kt` is the authoritative version-1 message schema.

Pairing is user-approved on the phone. The peers exchange ephemeral P-256
public keys and nonces, show the same six-digit verification code, and only
persist a pairing key after approval. `ConnectCrypto.kt` defines the
cross-platform transcript, HKDF key derivation, and AES-GCM frame format;
`ConnectCryptoTest`'s vectors must pass on both clients before changing it.
Store the desktop pairing key in the operating system's secure credential
store, never in plaintext settings or logs.

During a session, the active speaker publishes playback state and a bounded
queue window. The remote sends typed `Control` messages; `Load` transfers the
queue and playback position, after which the receiver becomes the speaker.
Addon URLs are sensitive and must only be sent inside an authenticated,
encrypted session. The protocol is local-network-only; do not expose a public
internet listener or accept commands from unpaired peers.

## Desktop work required

A separate desktop project must provide discovery and reconnection, the
versioned WebSocket client, the approved pairing flow, encrypted framing,
playback/queue control, progress and metadata synchronization, artwork
loading, and connection-state UI. It must handle a missing phone, a port or
interface change, an incompatible protocol version, and a declined pairing
without interrupting local playback. Test pairing vectors and malformed,
replayed, disconnected, and stale-session traffic before shipping.

The Android Connect UI depends on that companion for actual PC playback. No
desktop dependencies, credentials, or build instructions can be supplied by
this Android-only checkout.
