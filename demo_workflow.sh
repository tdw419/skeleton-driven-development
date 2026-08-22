#!/bin/bash
# Demonstration: 5-Phase Skeleton-Driven Development Workflow
# This script walks through each phase with actual git commits

set -e

PROJECT="simple_encoder_demo"
WORK_DIR="/tmp/$PROJECT"

echo "=== Skeleton-Driven Development Demo ==="
echo "Creating demo in $WORK_DIR"

# Clean start
rm -rf "$WORK_DIR"
mkdir -p "$WORK_DIR"
cd "$WORK_DIR"
git init

echo ""
echo "=== Phase 1 (Round 1): Make stub files ==="
cat > codec.py << 'EOF'
"""Simple Byte Encoder/Decoder - Skeleton Phase 1"""

class SimpleEncoder:
    def encode(self, data: bytes) -> bytes:
        pass  # STUB

class SimpleDecoder:
    def decode(self, data: bytes) -> bytes:
        pass  # STUB
EOF

python3 -c "import codec; print('✓ Skeleton compiles')"
git add .
git commit -m "feat: skeleton stub files"

echo ""
echo "=== Phase 2 (Round 2): Comment those stubs ==="
cat > codec.py << 'EOF'
"""Simple Byte Encoder/Decoder - Skeleton Phase 2"""

class SimpleEncoder:
    def encode(self, data: bytes) -> bytes:
        # Intent: Transform each byte with XOR using prefix_byte
        # Invariant: Output length equals input length
        # Edge cases: Empty input, non-bytes input
        # Performance: Should process at least 1MB/sec
        pass  # STUB

class SimpleDecoder:
    def decode(self, data: bytes) -> bytes:
        # Intent: Reverse encode() transformation (XOR is self-inverse)
        # Invariant: decode(encode(x)) == x
        # Edge cases: Empty input, non-bytes input
        pass  # STUB
EOF

python3 -c "import codec; print('✓ Comments added, still compiles')"
git add .
git commit -m "docs: add implementation comments"

echo ""
echo "=== Phase 3 (Round 3): Make some code ==="
cat > codec.py << 'EOF'
"""Simple Byte Encoder/Decoder - Skeleton Phase 3"""

class SimpleEncoder:
    def __init__(self, prefix_byte: int = 0xAA):
        self.prefix_byte = prefix_byte

    def encode(self, data: bytes) -> bytes:
        # Intent: Transform each byte with XOR using prefix_byte
        # Invariant: Output length equals input length
        if not isinstance(data, bytes):
            raise TypeError("data must be bytes")
        result = []
        for byte in data:
            encoded = byte ^ self.prefix_byte
            result.append(encoded)
        return bytes(result)

class SimpleDecoder:
    def __init__(self, prefix_byte: int = 0xAA):
        self.prefix_byte = prefix_byte

    def decode(self, data: bytes) -> bytes:
        # Intent: Reverse encode() transformation
        # Invariant: decode(encode(x)) == x
        if not isinstance(data, bytes):
            raise TypeError("data must be bytes")
        result = []
        for byte in data:
            decoded = byte ^ self.prefix_byte
            result.append(decoded)
        return bytes(result)
EOF

python3 -c "from codec import SimpleEncoder; e = SimpleEncoder(); print('✓ Basic control flow implemented')"
git add .
git commit -m "impl: initial control flow"

echo ""
echo "=== Phase 4 (Round 4a): Test-first - encode output format ==="
cat > test_codec.py << 'EOF'
import pytest
from codec import SimpleEncoder, SimpleDecoder

def test_encode_returns_bytes():
    encoder = SimpleEncoder()
    result = encoder.encode(b"hello")
    assert isinstance(result, bytes)

def test_encode_not_empty():
    encoder = SimpleEncoder()
    result = encoder.encode(b"hello")
    assert len(result) > 0
EOF

pytest test_codec.py -v
git checkout -b round4-encode
git add .
git commit -m "round4a: encode() output format tests pass"
git checkout main
git merge round4-encode -m "Merge round4-encode: encode output format verified"

echo ""
echo "=== Phase 4 (Round 4b): Test-first - round-trip ==="
cat > test_codec.py << 'EOF'
import pytest
from codec import SimpleEncoder, SimpleDecoder

def test_encode_returns_bytes():
    encoder = SimpleEncoder()
    result = encoder.encode(b"hello")
    assert isinstance(result, bytes)

def test_encode_not_empty():
    encoder = SimpleEncoder()
    result = encoder.encode(b"hello")
    assert len(result) > 0

def test_round_trip_simple():
    encoder = SimpleEncoder()
    decoder = SimpleDecoder()
    original = b"hello world"
    encoded = encoder.encode(original)
    decoded = decoder.decode(encoded)
    assert decoded == original

def test_round_trip_all_bytes():
    encoder = SimpleEncoder()
    decoder = SimpleDecoder()
    original = bytes(range(256))
    encoded = encoder.encode(original)
    decoded = decoder.decode(encoded)
    assert decoded == original
EOF

pytest test_codec.py -v
git checkout -b round4-decode
git add .
git commit -m "round4b: decode() passes round_trip test

next: round4c add edge case handling (empty input, null bytes)"
git checkout main
git merge round4-decode -m "Merge round4-decode: round-trip verified"

echo ""
echo "=== Demo Complete ==="
echo ""
echo "Git history:"
git log --oneline --graph
echo ""
echo "Demo files in: $WORK_DIR"
echo "To explore: cd $WORK_DIR && git log --all --oneline"