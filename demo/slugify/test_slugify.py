import unittest

from slugify import slugify


class SlugifyTest(unittest.TestCase):
    def test_punctuation(self):
        self.assertEqual(slugify("Hello, World!"), "hello-world")

    def test_spaces(self):
        self.assertEqual(slugify("  Fix the Tests  "), "fix-the-tests")


if __name__ == "__main__":
    unittest.main()
