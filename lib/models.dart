// Data Models
class Customer {
  final String id;
  final String name;
  final DateTime createdAt;
  final double totalBalance;

  Customer({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.totalBalance,
  });

  factory Customer.fromMap(String id, Map<dynamic, dynamic> map) {
    DateTime parsedDate;
    String dateString = map['createdAt'] ?? '';

    try {
      // Try to parse DD-MM-YYYY format
      if (dateString.contains('-') && dateString.length == 10) {
        List<String> parts = dateString.split('-');
        if (parts.length == 3) {
          int day = int.parse(parts[0]);
          int month = int.parse(parts[1]);
          int year = int.parse(parts[2]);
          parsedDate = DateTime(year, month, day);
        } else {
          parsedDate = DateTime.now();
        }
      } else {
        // Try to parse ISO format (fallback for old data)
        parsedDate = DateTime.parse(dateString);
      }
    } catch (e) {
      // If parsing fails, use current date
      parsedDate = DateTime.now();
    }

    return Customer(
      id: id,
      name: map['name'] ?? '',
      createdAt: parsedDate,
      totalBalance: (map['totalBalance'] ?? 0.0).toDouble(),
    );
  }
}

class Record {
  final String id;
  final String description;
  final double amount;
  final DateTime createdAt;

  Record({
    required this.id,
    required this.description,
    required this.amount,
    required this.createdAt,
  });

  factory Record.fromMap(String id, Map<dynamic, dynamic> map) {
    DateTime parsedDate;
    String dateString = map['createdAt'] ?? '';

    try {
      // Try to parse DD-MM-YYYY format
      if (dateString.contains('-') && dateString.length == 10) {
        List<String> parts = dateString.split('-');
        if (parts.length == 3) {
          int day = int.parse(parts[0]);
          int month = int.parse(parts[1]);
          int year = int.parse(parts[2]);
          parsedDate = DateTime(year, month, day);
        } else {
          parsedDate = DateTime.now();
        }
      } else {
        // Try to parse ISO format (fallback for old data)
        parsedDate = DateTime.parse(dateString);
      }
    } catch (e) {
      // If parsing fails, use current date
      parsedDate = DateTime.now();
    }
    return Record(
      id: id,
      description: map['description'] ?? '',
      amount: (map['amount'] ?? 0.0).toDouble(),
      createdAt: parsedDate,    );
  }
}