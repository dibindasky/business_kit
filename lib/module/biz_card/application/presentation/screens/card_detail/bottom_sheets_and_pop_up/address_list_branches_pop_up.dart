import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/copy_clipboard/copy_clipboard.dart';
import 'package:bizkit/utils/url_launcher/url_launcher_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

class AddressTilePopUp extends StatelessWidget {
  const AddressTilePopUp({
    super.key,
    this.address,
    this.phone,
    this.contactPerson,
    this.location,
  });

  final String? location;
  final String? address;
  final List<String>? phone;
  final String? contactPerson;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildInfoRow(Iconsax.location, "Location", location, context),
            _buildInfoRow(Iconsax.home, "Address", address, context,
                maxLines: 3),
            if (contactPerson != null && contactPerson!.isNotEmpty)
              _buildInfoRow(
                  Iconsax.user, "Contact Person", contactPerson, context),
            if (phone != null && phone!.isNotEmpty)
              Column(
                  children: List.generate(
                phone?.length ?? 0,
                (index) => _buildInfoRow(
                    Iconsax.call, "Phone", phone?[index] ?? '', context,
                    isPhone: true),
              )),

            const SizedBox(height: 12),

            /// Action Buttons (Call & View Map)
            Row(
              children: [
                // if (phone != null && phone!.isNotEmpty)
                //   Expanded(
                //     child: OutlinedButton.icon(
                //       onPressed: () {
                //         LaunchUrl.launchCall(phone: phone?.first ?? "");
                //       },
                //       style: OutlinedButton.styleFrom(
                //         side: const BorderSide(color: kneon, width: 1),
                //       ),
                //       icon: const Icon(Iconsax.call_calling, color: kneon),
                //       label: Text(
                //         'Call',
                //         overflow: TextOverflow.ellipsis,
                //         style: Theme.of(context)
                //             .textTheme
                //             .bodySmall
                //             ?.copyWith(color: kneon),
                //       ),
                //     ),
                //   ),
                // if (phone != null && phone!.isNotEmpty)
                //   const SizedBox(width: 10),
                if (address != null && address!.isNotEmpty)
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        await LaunchUrl.launchMap(
                                address: address ?? '', context: context)
                            .then((value) => Navigator.pop(context));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kneon,
                        foregroundColor: Theme.of(context).cardColor,
                      ),
                      icon: const Icon(Iconsax.map_1),
                      label: Text(
                        'View Map',
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Helper Widget for Building Rows
  Widget _buildInfoRow(
      IconData icon, String title, String? value, BuildContext context,
      {int maxLines = 1, bool isPhone = false}) {
    if (value == null || value.isEmpty) return const SizedBox();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _iconBuilderButon(context, icon),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontSize: 11.sp,
                        color: Theme.of(context)
                            .colorScheme
                            .secondary
                            .withOpacity(0.4),
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  maxLines: maxLines,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.displaySmall,
                ),
              ],
            ),
          ),
          if (isPhone)
            _iconBuilderButon(context, Icons.copy, onPressed: () {
              copyToClipboard(text: value, context: context);
            }),
          kWidth10,
          if (isPhone)
            _iconBuilderButon(context, Iconsax.call_calling, onPressed: () {
              LaunchUrl.launchCall(phone: value);
            }),
        ],
      ),
    );
  }

  Widget _iconBuilderButon(BuildContext context, IconData icon,
      {VoidCallback? onPressed}) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child:
            Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
      ),
    );
  }
}
