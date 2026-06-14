import 'package:flutter/material.dart';
import '../../models/topic.dart';

class TrendingTopics extends StatelessWidget {
  final List<Topic> topics;
  final void Function(Topic topic) onTap;

  const TrendingTopics({
    super.key,
    required this.topics,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Row(
          children: [

            Text(
              "🔥 Live Discussions",
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),

            const Spacer(),

            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 7,
              ),

              decoration: BoxDecoration(
                color: Theme.of(context)
                    .colorScheme
                    .primaryContainer,
                borderRadius:
                    BorderRadius.circular(20),
              ),

              child: Text(
                "${topics.length} Topics",
              ),
            ),
          ],
        ),

        const SizedBox(height: 18),

        if (topics.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(40),
              child: Text(
                "No discussions available.",
              ),
            ),
          ),

        ...topics.asMap().entries.map(
          (entry) {

            final index = entry.key;
            final topic = entry.value;

            return _TopicCard(
              topic: topic,
              rank: index + 1,
              onTap: () => onTap(topic),
            );
          },
        ),
      ],
    );
  }
}

class _TopicCard extends StatelessWidget {

  final Topic topic;
  final int rank;
  final VoidCallback onTap;

  const _TopicCard({
    required this.topic,
    required this.rank,
    required this.onTap,
  });

  Color _heatColor(int heat) {

    if (heat >= 400) {
      return Colors.red;
    }

    if (heat >= 250) {
      return Colors.orange;
    }

    if (heat >= 120) {
      return Colors.amber;
    }

    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {

    final scheme = Theme.of(context)
        .colorScheme;

    return Container(
      margin:
          const EdgeInsets.only(bottom: 18),

      decoration: BoxDecoration(
        color: scheme.surface,

        borderRadius:
            BorderRadius.circular(24),

        boxShadow: [

          BoxShadow(
            color: Colors.black
                .withOpacity(.05),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: InkWell(
        borderRadius:
            BorderRadius.circular(24),

        onTap: onTap,

        child: Padding(
          padding:
              const EdgeInsets.all(20),

          child: Column(
            children: [

              //--------------------------------

              Row(
                children: [

                  CircleAvatar(
                    radius: 26,

                    backgroundColor:
                        _heatColor(
                      topic.heatScore,
                    ).withOpacity(.15),

                    child: Text(
                      "$rank",
                      style:
                          TextStyle(
                        color:
                            _heatColor(
                          topic
                              .heatScore,
                        ),
                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [

                        Text(
                          topic.name,
                          style:
                              const TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),

                        const SizedBox(
                            height: 5),

                        Text(
                          "Created by ${topic.createdBy}",
                          style: TextStyle(
                            color: Colors
                                .grey
                                .shade600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  if (rank == 1)

                    Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal:
                            10,
                        vertical: 6,
                      ),

                      decoration:
                          BoxDecoration(
                        color: Colors
                            .orange,

                        borderRadius:
                            BorderRadius.circular(
                          20,
                        ),
                      ),

                      child:
                          const Text(
                        "HOT",
                        style:
                            TextStyle(
                          color: Colors
                              .white,
                          fontWeight:
                              FontWeight
                                  .bold,
                          fontSize:
                              11,
                        ),
                      ),
                    ),
                ],
              ),

              const SizedBox(height: 18),

              //--------------------------------

              Row(
                children: [

                  Expanded(
                    child:
                        _StatChip(
                      Icons.people,
                      "${topic.activeUsers}",
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child:
                        _StatChip(
                      Icons.local_fire_department,
                      "${topic.heatScore}",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              //--------------------------------

              ClipRRect(
                borderRadius:
                    BorderRadius.circular(
                        20),

                child:
                    LinearProgressIndicator(
                  value: topic.heatScore >
                          500
                      ? 1
                      : topic.heatScore /
                          500,

                  minHeight: 8,

                  color: _heatColor(
                    topic.heatScore,
                  ),

                  backgroundColor:
                      Colors.grey
                          .shade300,
                ),
              ),

              const SizedBox(height: 14),

              //--------------------------------

              Row(
                children: [

                  Text(
                    "Community Activity",
                    style: TextStyle(
                      color: Colors
                          .grey
                          .shade600,
                    ),
                  ),

                  const Spacer(),

                  Icon(
                    Icons
                        .arrow_forward_ios,
                    size: 16,
                    color: Colors
                        .grey,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {

  final IconData icon;
  final String value;

  const _StatChip(
    this.icon,
    this.value,
  );

  @override
  Widget build(BuildContext context) {

    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 10,
      ),

      decoration: BoxDecoration(
        color: Theme.of(context)
            .colorScheme
            .primaryContainer,

        borderRadius:
            BorderRadius.circular(18),
      ),

      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.center,

        children: [

          Icon(
            icon,
            size: 18,
          ),

          const SizedBox(width: 8),

          Text(
            value,
            style:
                const TextStyle(
              fontWeight:
                  FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}