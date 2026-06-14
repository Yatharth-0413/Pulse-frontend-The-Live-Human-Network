import 'package:flutter/material.dart';

import '../../models/user_profile.dart';

class ActivityTile extends StatelessWidget {
  final ActivityItem activity;

  const ActivityTile({
    super.key,
    required this.activity,
  });

  IconData _icon() {

    if (activity.description.contains(
      "Heart",
    )) {
      return Icons.favorite;
    }

    if (activity.description.contains(
      "Support",
    )) {
      return Icons.volunteer_activism;
    }

    if (activity.description.contains(
      "Topic",
    )) {
      return Icons.forum;
    }

    return Icons.chat_bubble;
  }

  @override
  Widget build(BuildContext context) {

    final scheme =
        Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      margin:
          const EdgeInsets.only(
        bottom: 14,
      ),

      shape:
          RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(
          20,
        ),
      ),

      child: Padding(
        padding:
            const EdgeInsets.all(18),

        child: Row(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            CircleAvatar(
              backgroundColor:
                  scheme.primaryContainer,

              child: Icon(
                _icon(),
                color:
                    scheme.primary,
              ),
            ),

            const SizedBox(
              width: 16,
            ),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [

                  Text(
                    activity.description,
                    style:
                        const TextStyle(
                      fontWeight:
                          FontWeight
                              .bold,
                    ),
                  ),

                  const SizedBox(
                    height: 5,
                  ),

                  Text(
                    activity.createdAt
                        .split("T")[0],
                    style: TextStyle(
                      color:
                          Theme.of(
                            context,
                          ).hintColor,
                    ),
                  ),
                ],
              ),
            ),

            Text(
              "+${activity.points}",
              style:
                  TextStyle(
                color:
                    Colors.green,
                fontWeight:
                    FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}