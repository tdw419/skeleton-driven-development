"""
Test harness for SimpleEncoder/Decoder - Round 4 Test-First Pattern

Each test represents a Round 4 iteration:
- Round 4a: Write test first, implement just enough to pass
- Round 4b: Write round-trip test, implement decode()
- Round 4c: Edge cases (empty input, special bytes)
"""

import pytest
from codec import SimpleEncoder, SimpleDecoder


class TestRound4a_EncodeOutputFormat:
    """Round 4a: Verify encode() output format."""

    def test_encode_returns_bytes(self):
        """Should return bytes, not list or other type."""
        encoder = SimpleEncoder()
        result = encoder.encode(b"hello")
        assert isinstance(result, bytes)

    def test_encode_not_empty(self):
        """Output should not be empty for non-empty input."""
        encoder = SimpleEncoder()
        result = encoder.encode(b"hello")
        assert len(result) > 0


class TestRound4b_RoundTrip:
    """Round 4b: Verify round-trip encoding."""

    def test_round_trip_simple(self):
        """decode(encode(x)) should equal x."""
        encoder = SimpleEncoder()
        decoder = SimpleDecoder()
        original = b"hello world"
        encoded = encoder.encode(original)
        decoded = decoder.decode(encoded)
        assert decoded == original

    def test_round_trip_all_bytes(self):
        """Round-trip should work for all byte values 0-255."""
        encoder = SimpleEncoder()
        decoder = SimpleDecoder()
        original = bytes(range(256))
        encoded = encoder.encode(original)
        decoded = decoder.decode(encoded)
        assert decoded == original


class TestRound4c_EdgeCases:
    """Round 4c: Edge cases and error handling."""

    def test_empty_input(self):
        """Empty input should produce empty output."""
        encoder = SimpleEncoder()
        decoder = SimpleDecoder()
        assert encoder.encode(b"") == b""
        assert decoder.decode(b"") == b""

    def test_prefix_byte_zero(self):
        """Should work with prefix_byte = 0 (identity transform)."""
        encoder = SimpleEncoder(prefix_byte=0)
        decoder = SimpleDecoder(prefix_byte=0)
        original = b"test"
        assert encoder.encode(original) == original
        assert decoder.decode(original) == original

    def test_invalid_input_type(self):
        """Should raise TypeError for non-bytes input."""
        encoder = SimpleEncoder()
        decoder = SimpleDecoder()
        with pytest.raises(TypeError):
            encoder.encode("not bytes")  # type: ignore
        with pytest.raises(TypeError):
            decoder.decode("not bytes")  # type: ignore


class TestRound4d_Peformance:
    """Round 4d: Performance targets (if applicable)."""

    def test_encode_performance(self):
        """Should encode at least 1MB/sec."""
        import time

        encoder = SimpleEncoder()
        data = b"x" * (10 * 1024 * 1024)  # 10MB

        start = time.time()
        encoder.encode(data)
        elapsed = time.time() - start

        throughput = len(data) / elapsed
        assert throughput >= 1_000_000, f"Throughput {throughput:.0f} B/sec < 1MB/sec target"