class PulseHomePage extends StatelessWidget {
  PulseHomePage({super.key});

  final List<String> topics = [
    "Loneliness",
    "Career Stress",
    "Startup Fear",
    "Relationships",
    "Family Pressure",
    "MBA Confusion"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("PULSE"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              "The Live Human Network",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            TextField(
              decoration: InputDecoration(
                hintText: "What are you feeling today?",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 25),
            Expanded(
              child: ListView.builder(
                itemCount: topics.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      leading: Icon(Icons.chat_bubble_outline),
                      title: Text(topics[index]),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}