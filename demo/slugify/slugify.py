"""Turn a title into a URL slug."""
import re


def slugify(title):
    """'Hello, World!' -> 'hello-world'"""
    slug = re.sub(r"[^a-z0-9]+", "-", title)
    return slug.lower()
