class TransactionSummaryData {
  String? date;
  Summary? summary;
  List<Incomes>? incomes;
  List<Expenses>? expenses;

  TransactionSummaryData(
      {this.date, this.summary, this.incomes, this.expenses});

  TransactionSummaryData.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    summary =
    json['summary'] != null ? Summary.fromJson(json['summary']) : null;
    if (json['incomes'] != null) {
      incomes = <Incomes>[];
      json['incomes'].forEach((v) {
        incomes!.add(Incomes.fromJson(v));
      });
    }
    if (json['expenses'] != null) {
      expenses = <Expenses>[];
      json['expenses'].forEach((v) {
        expenses!.add(Expenses.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['date'] = date;
    if (summary != null) {
      data['summary'] = summary!.toJson();
    }
    if (incomes != null) {
      data['incomes'] = incomes!.map((v) => v.toJson()).toList();
    }
    if (expenses != null) {
      data['expenses'] = expenses!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Summary {
  int? totalIncome;
  int? totalExpense;
  int? balance;
  int? incomeCount;
  int? expenseCount;

  Summary(
      {this.totalIncome,
        this.totalExpense,
        this.balance,
        this.incomeCount,
        this.expenseCount});

  Summary.fromJson(Map<String, dynamic> json) {
    totalIncome = json['total_income'];
    totalExpense = json['total_expense'];
    balance = json['balance'];
    incomeCount = json['income_count'];
    expenseCount = json['expense_count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['total_income'] = totalIncome;
    data['total_expense'] = totalExpense;
    data['balance'] = balance;
    data['income_count'] = incomeCount;
    data['expense_count'] = expenseCount;
    return data;
  }
}

class Incomes {
  int? id;
  int? amount;
  String? description;
  String? createdAt;
  User? user;
  Provider? provider;

  Incomes(
      {this.id,
        this.amount,
        this.description,
        this.createdAt,
        this.user,
        this.provider});

  Incomes.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    amount = json['amount'];
    description = json['description'];
    createdAt = json['created_at'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    provider = json['provider'] != null
        ? Provider.fromJson(json['provider'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['amount'] = amount;
    data['description'] = description;
    data['created_at'] = createdAt;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    if (provider != null) {
      data['provider'] = provider!.toJson();
    }
    return data;
  }
}

class User {
  int? id;
  String? email;
  String? name;

  User({this.id, this.email, this.name});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['email'] = email;
    data['name'] = name;
    return data;
  }
}

class Provider {
  int? id;
  String? name;
  String? description;

  Provider({this.id, this.name, this.description});

  Provider.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['description'] = description;
    return data;
  }
}

class Expenses {
  int? id;
  int? amount;
  String? description;
  String? createdAt;
  Provider? category;

  Expenses(
      {this.id, this.amount, this.description, this.createdAt, this.category});

  Expenses.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    amount = json['amount'];
    description = json['description'];
    createdAt = json['created_at'];
    category = json['category'] != null
        ? Provider.fromJson(json['category'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['amount'] = amount;
    data['description'] = description;
    data['created_at'] = createdAt;
    if (category != null) {
      data['category'] = category!.toJson();
    }
    return data;
  }
}
