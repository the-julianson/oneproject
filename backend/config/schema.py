import strawberry
from oneproject.users.mutations import UserMutation
from oneproject.users.queries import UserQuery
from strawberry_django.optimizer import DjangoOptimizerExtension

schema = strawberry.Schema(
    query=UserQuery,
    mutation=UserMutation,
    extensions=[
        # other extensions...
        DjangoOptimizerExtension,
    ],
)
