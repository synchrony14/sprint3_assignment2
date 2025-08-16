import 'package:flutter/material.dart';

class FinancialPage extends StatelessWidget {
  const FinancialPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final additionalIncomes = [{"source": "Public Assistance", "owner": "John Doe", "amount": 1500.00}];
    final totalAdditionalIncome = additionalIncomes.fold<double>(0,
      (sum, item) => sum + (item["amount"] as double),
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSection(
            title: "Assets Information",
            cards: [
              _buildAssetCard(
                bankName: "US BANK",
                accountType: "Checking Account - xxxxxxx1234",
                owner: "John Doe",
                amount: "\$12,503.81",
              ),
            ],
            addButtonText: "Add Asset",
          ),
          const SizedBox(height: 16),
          _buildSection(
            title: "Employment Information",
            cards: [
              _buildEmploymentCard(
                company: "American Network",
                jobStatus: "Current Job",
                jobDetails: "Full Time - Since Oct 2019",
                owner: "John Doe",
                salary: "\$80,000.00/Year",
              ),
            ],
            addButtonText: "Add Employment",
          ),
          const SizedBox(height: 16),
          _buildSection(
            title: "Additional Gross Monthly Income",
            cards: [
              for (var income in additionalIncomes)
                _buildAdditionalIncomeCard(
                  source: income["source"] as String,
                  owner: income["owner"] as String,
                  amount: "\$${(income["amount"] as double).toStringAsFixed(2)}",
                ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Total Additional Income",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    Text(
                      "\$${totalAdditionalIncome.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            addButtonText: "Add Income",
          ),
        ],
      ),
    );
  }

//Builder Section
  Widget _buildSection({
    required String title,
    required List<Widget> cards,
    required String addButtonText,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F6FA),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...cards,
          const SizedBox(height: 10),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add),
            label: Text(addButtonText),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF3D5AFE),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 52),
            ),
          ),
        ],
      ),
    );
  }

//Asset Card Section
  Widget _buildAssetCard({
    required String bankName,
    required String accountType,
    required String owner,
    required String amount,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: ListTile(
          title: Text(
            bankName,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(accountType, style: const TextStyle(fontSize: 14)),
              Text(owner, style: const TextStyle(fontSize: 14)),
            ],
          ),
          trailing: Text(amount,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        ),
      ),
    );
  }

//Employee Card Section
  Widget _buildEmploymentCard({
    required String company,
    required String jobStatus,
    required String jobDetails,
    required String owner,
    required String salary,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: ListTile(
          title: Row(
            children: [
              Expanded(
                child: Text(
                  company,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  jobStatus,
                  style: const TextStyle(color: Colors.green, fontSize: 13),
                ),
              ),
            ],
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(jobDetails, style: const TextStyle(fontSize: 14)),
              Text(owner, style: const TextStyle(fontSize: 14)),
            ],
          ),
          trailing: Text(
            salary,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
      ),
    );
  }

//Additional Income Section
  Widget _buildAdditionalIncomeCard({
    required String source,
    required String owner,
    required String amount,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: ListTile(
          title: Text(source,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          subtitle: Text(owner, style: const TextStyle(fontSize: 14)),
          trailing: Text(amount,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        ),
      ),
    );
  }
}
