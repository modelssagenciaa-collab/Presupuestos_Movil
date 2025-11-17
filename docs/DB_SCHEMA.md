# Esquema de la base de datos (SQLite)

Tablas:

manuals
| id | name |

products
| id | manual_id | name | unit_price | unit_type |

clients
| id | name | company | phone | email | address | city | document | notes |

template
| id | title | header_text | footer_text | logo_path | primary_color | secondary_color |

budgets
| id | manual_id | client_id | note | created_at |

budget_items
| id | budget_id | product_id | quantity | total_price |
