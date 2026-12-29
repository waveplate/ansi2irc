import unittest

from ansi2irc import ansi2irc, irc2ansi


class Ansi2IrcTests(unittest.TestCase):
    def test_ansi_to_irc_basic(self):
        out = ansi2irc("\x1b[31mhello\x1b[0m", use_cache=False)
        self.assertIn("hello", out)
        self.assertIn("\x03", out)

    def test_irc_to_ansi_basic(self):
        out = irc2ansi("\x0304hello\x0f", use_cache=False)
        self.assertIn("hello", out)
        self.assertIn("\x1b[", out)

    def test_truecolor_output(self):
        out = irc2ansi("\x0304hello\x0f", use_cache=False, truecolor=True)
        self.assertIn("38;2;", out)


if __name__ == "__main__":
    unittest.main()
