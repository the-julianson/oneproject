import pytest
from oneproject.users.models import User
from oneproject.users.tests.factories import UserFactory
from strawberry_django.test.client import TestClient


@pytest.fixture(autouse=True)
def media_storage(settings, tmpdir):
    settings.MEDIA_ROOT = tmpdir.strpath


@pytest.fixture
def user() -> User:
    return UserFactory()


@pytest.fixture
def graphql_client() -> TestClient:
    return TestClient("/graphql/")
