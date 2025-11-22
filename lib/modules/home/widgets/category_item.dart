import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:provider/provider.dart';
import '../../../App_Manager/app_provider.dart';
import '../../../Models/category_data.dart';
import '../../../l10n/app_localizations.dart';


class CategoryItem extends StatefulWidget {
  final CategoryData categoryData;
  final int index;
  final Function(CategoryData) onTap;

  const CategoryItem({
    super.key,
    required this.categoryData,
    required this.index,
    required this.onTap,
  });

  @override
  State<CategoryItem> createState() => _CategoryItemState();
}

class _CategoryItemState extends State<CategoryItem> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppProvider>(context);
    var local = AppLocalizations.of(context)!;
    var theme = Theme.of(context);

    final Color buttonBackgroundColor = provider.isDark() ? const Color(0x80000000) : const Color(0x80FFFFFF);
    final Color circleColor = provider.isDark() ? Colors.black : Colors.white;
    final Color arrowColor = provider.isDark() ? Colors.white : Colors.black;
    final TextDirection buttonDirection = widget.index.isEven ? TextDirection.ltr : TextDirection.rtl;

    return Container(
      alignment: widget.index.isEven
          ? Alignment.bottomRight
          : Alignment.bottomLeft,
      margin: const EdgeInsets.all(10),
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: DecorationImage(
          image: AssetImage(
            provider.isDark()
                ? widget.categoryData.darkImage
                : widget.categoryData.lightImage,
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Bounceable(
        onTap: () {
          widget.onTap(widget.categoryData);
        },
        child: Container(
          margin: const EdgeInsets.all(10),
          width: 170,
          height: 60,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: buttonBackgroundColor,
          ),
          child: Directionality(
            textDirection: buttonDirection,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: Text(
                    local.viewAll,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: arrowColor,
                    ),
                  ),
                ),
                CircleAvatar(
                  radius: 30,
                  backgroundColor: circleColor,
                  child: Icon(
                    widget.index.isEven ? Icons.arrow_forward_ios : Icons.arrow_back_ios,
                    size: 20,
                    color: arrowColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}