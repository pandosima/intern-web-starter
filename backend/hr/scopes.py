default_scopes = {
    "offices:view": "View my business's offices",
    "organization:view": "View my business's offices",
    "contracts:view": "View contracts",
}

approvable_scopes = {
    "offices:edit": "Edit my business's offices",
    "organization:edit": "Edit my business's offices",
    "contracts:edit": "Edit contracts",
}

scopes = {}
scopes.update(default_scopes)
scopes.update(approvable_scopes)
