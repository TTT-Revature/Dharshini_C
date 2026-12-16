
opening_balances = {
    "AC101": 10000,
    "AC102": 2500,
    "AC103": 0
}

transactions = [
    ("T001", "AC101", "DEBIT", 2000, "2026-11-02"),
    ("T002", "AC102", "CREDIT", 1500, "2026-11-02"),
    ("T003", "AC103", "DEBIT", 500, "2026-11-03"),
    ("T004", "AC101", "CREDIT", 3000, "2026-11-05"),
    ("T002", "AC102", "CREDIT", 1500, "2026-11-02"),
    ("T005", "AC102", "DEBIT", 5000, "2026-11-10"),
    ("T006", "AC103", "CREDIT", 4000, "2026-12-01"),
    ("T007", "AC101", "DEBIT", 12000, "2026-12-04"),
    ("T008", "AC104", "CREDIT", 1000, "2026-12-05"),
    ("T009", "AC103", "DEBIT", 1500, "2026-12-06"),
]


# 1. Detect duplicate transactions
def detect_duplicates(transactions):
    seen = set()
    unique = []
    duplicates = []

    for txn in transactions:
        txn_id = txn[0]

        if txn_id in seen:
            duplicates.append(txn)
        else:
            seen.add(txn_id)
            unique.append(txn)

    return unique, duplicates


# 2. Process transactions
def reconcile_transactions(opening_balances, transactions):
    balances = opening_balances.copy()
    exceptions = []
    accepted_transactions = []

    sorted_transactions = sorted(
        transactions,
        key=lambda txn: txn[4]
    )

    for txn_id, account, txn_type, amount, date in sorted_transactions:

        if account not in balances:
            exceptions.append({
                "txn_id": txn_id,
                "reason": "Unknown account"
            })
            continue

        if txn_type == "CREDIT":
            balances[account] += amount

        elif txn_type == "DEBIT":

            if balances[account] - amount < 0:
                exceptions.append({
                    "txn_id": txn_id,
                    "reason": "Insufficient balance"
                })
                continue

            balances[account] -= amount

        else:
            exceptions.append({
                "txn_id": txn_id,
                "reason": "Invalid transaction type"
            })
            continue

        accepted_transactions.append(
            (txn_id, account, txn_type, amount, date)
        )

    return balances, accepted_transactions, exceptions


# 3. Return closing balances
def get_closing_balances(balances):
    return balances.copy()


# 4. Generate monthly summary
def generate_monthly_summary(accepted_transactions):

    monthly_summary = {}

    for txn_id, account, txn_type, amount, date in accepted_transactions:

        month = date[:7]

        if account not in monthly_summary:
            monthly_summary[account] = {}

        if month not in monthly_summary[account]:
            monthly_summary[account][month] = {
                "credit": 0,
                "debit": 0
            }

        if txn_type == "CREDIT":
            monthly_summary[account][month]["credit"] += amount

        elif txn_type == "DEBIT":
            monthly_summary[account][month]["debit"] += amount

    return monthly_summary


# 5. Apply interest
def apply_interest(balances, rate=0.035):

    interest_balances = {}

    for account, balance in balances.items():

        if balance > 0:
            interest_balances[account] = round(
                balance + (balance * rate), 2
            )
        else:
            interest_balances[account] = balance

    return interest_balances


# MAIN PROGRAM

# Step 1: Remove duplicates
unique_transactions, duplicates = detect_duplicates(transactions)

# Step 2: Reconcile transactions
balances, accepted_transactions, exceptions = reconcile_transactions(
    opening_balances,
    unique_transactions
)

# Step 3: Get closing balances
final_balances = get_closing_balances(balances)

# Step 4: Generate monthly summary
monthly_summary = generate_monthly_summary(accepted_transactions)

# Step 5: Apply interest
interest_balances = apply_interest(final_balances)


# DISPLAY RESULTS

print("\n1. DUPLICATE TRANSACTIONS:")
for txn in duplicates:
    print(txn)

print("\n2. ACCEPTED TRANSACTIONS:")
for txn in accepted_transactions:
    print(txn)

print("\n3. EXCEPTIONS:")
for exception in exceptions:
    print(exception)

print("\n4. CLOSING BALANCES:")
print(final_balances)

print("\n5. MONTHLY SUMMARY:")
print(monthly_summary)

print("\n6. BALANCES AFTER INTEREST:")
print(interest_balances)
