from enum import Enum


class ContractStatus(Enum):
    DRAFT = "draft"
    PENDING = "pending"
    ACTIVE = "active"
    EXPIRED = "expired"
    TERMINATED = "terminated"
    CANCELLED = "cancelled"

    @classmethod
    def choices(cls):
        return [(status.value, status.value.title()) for status in cls]


class ContractType(Enum):
    FULL_TIME = "full_time"
    PART_TIME = "part_time"
    CONTRACTOR = "contractor"
    INTERN = "intern"
    TEMPORARY = "temporary"
    FREELANCE = "freelance"

    @classmethod
    def choices(cls):
        return [(contract_type.value, contract_type.value.replace("_", " ").title()) for contract_type in cls]

