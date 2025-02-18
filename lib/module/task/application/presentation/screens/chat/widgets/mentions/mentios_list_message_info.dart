import 'package:bizkit/module/task/domain/model/task/get_task_responce/assigned_to_detail.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:flutter/material.dart';

class MentionsListMessageInfo extends StatelessWidget {
  const MentionsListMessageInfo({
    super.key,
    required this.mentions,
  });

  final List<AssignedToDetail> mentions;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                'Mentions',
                style: Theme.of(context)
                    .textTheme
                    .displaySmall
                    ?.copyWith(fontSize: 14),
              )
            ],
          ),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: mentions.length,
              itemBuilder: (context, index) {
                final mention = mentions[index];
                return Card(
                  elevation: 0,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: kblack,
                        child: NetworkImageWithLoader(
                          mention.profilePicture ?? "",
                          radius: 50,
                          errorWidget: Text(
                            (((mention.name ?? '').length >= 2)
                                    ? mention.name?.substring(0, 2)
                                    : (mention.name ?? ''))!
                                .toUpperCase(),
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                      ),
                      title: Text(
                        mention.name ?? 'name',
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall
                            ?.copyWith(fontSize: 14),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
