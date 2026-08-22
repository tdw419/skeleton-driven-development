"""
Simple Byte Encoder/Decoder - Skeleton-Driven Development Example

Demonstrates 5-phase workflow:
- Phase 1 (Round 1): Stub files with types and signatures
- Phase 2 (Round 2): Comments describing intent
- Phase 3 (Round 3): Initial control flow
- Phase 4 (Repeat): Test-first iterations
- Phase 5: Verification gates
"""

from typing import List, Tuple


class SimpleEncoder:
    """Encodes bytes with a simple transformation."""

    def __init__(self, prefix_byte: int = 0xAA):
        self.prefix_byte = prefix_byte

    def encode(self, data: bytes) -> bytes:
        # Round 2 comment: Should add prefix byte to each input byte
        # Round 3: Basic control flow, TODO for error handling
        if not isinstance(data, bytes):
            raise TypeError("data must be bytes")

        result = []
        for byte in data:
            # Round 2 comment: Transform byte with prefix
            # Round 3: Simple XOR transformation
            encoded = byte ^ self.prefix_byte
            result.append(encoded)
        return bytes(result)


class SimpleDecoder:
    """Decodes bytes encoded by SimpleEncoder."""

    def __init__(self, prefix_byte: int = 0xAA):
        self.prefix_byte = prefix_byte

    def decode(self, data: bytes) -> bytes:
        # Round 2 comment: Should reverse encode() transformation
        # Round 3: Basic control flow, TODO for error handling
        if not isinstance(data, bytes):
            raise TypeError("data must be bytes")

        result = []
        for byte in data:
            # Round 2 comment: Reverse XOR transformation
            # Round 3: Simple XOR (XOR is self-inverse)
            decoded = byte ^ self.prefix_byte
            result.append(decoded)
        return bytes(result)