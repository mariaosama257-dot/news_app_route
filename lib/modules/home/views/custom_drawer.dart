import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:provider/provider.dart';
import '../../../App_Manager/app_provider.dart';
import '../../../Core/Theme/color_palette.dart';
import '../../../gen/assets.gen.dart';
import '../../../l10n/app_localizations.dart';


class CustomDrawer extends StatefulWidget {
  final Function() onTap;

  const CustomDrawer({super.key, required this.onTap});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  @override
  Widget build(BuildContext context) {
    var mediaQuery = MediaQuery.of(context);
    var provider = Provider.of<AppProvider>(context);
    var local = AppLocalizations.of(context)!;
    var theme = Theme.of(context);
    final List<String> languageList = [local.english, local.arabic];
    final List<String> themeList = [local.light, local.dark];

    return Drawer(
      child: Container(
        width: mediaQuery.size.width * 0.7,
        color: Colors.black,
        child: Column(
          children: [
            Container(
              height: mediaQuery.size.height * 0.25,
              width: double.infinity,
              alignment: Alignment.center,
              color: Colors.white,
              child: Text(
                local.appTitle,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: ColorPalette.textDarkColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 19),
              child: Column(
                children: [

                  Bounceable(
                    onTap: () {
                      widget.onTap();
                    },
                    child: Row(
                      children: [
                        Assets.icons.home.image(width: 25, height: 25, color: Colors.white),
                        const SizedBox(width: 8),
                        Text(
                          local.goToHome,
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: ColorPalette.textLightColor,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                  Divider(
                    color: Colors.white,
                    thickness: 2,
                    indent: 10,
                    endIndent: 10,
                  ),
                  const SizedBox(height: 24),

                  Row(
                    children: [
                      Assets.icons.theme.image(width: 25, height: 25, color: Colors.white),
                      const SizedBox(width: 8),
                      Text(
                        local.theme,
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: ColorPalette.textLightColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: mediaQuery.size.width * 0.67,
                    child: DropdownButton<String>(
                      value: provider.currentTheme == ThemeMode.light
                          ? local.light
                          : local.dark,
                      dropdownColor: Colors.black,
                      style: theme.textTheme.titleLarge?.copyWith(color: Colors.white),
                      iconEnabledColor: Colors.white,
                      underline: Container(height: 2, color: Colors.white),
                      isExpanded: true,
                      onChanged: (value) {
                        if (value == local.light) {
                          provider.changeTheme(ThemeMode.light);
                        } else {
                          provider.changeTheme(ThemeMode.dark);
                        }
                      },
                      items: themeList.map((String themeName) {
                        return DropdownMenuItem<String>(
                          value: themeName,
                          child: Text(themeName),
                        );
                      }).toList(),
                    ),
                  ),

                  const SizedBox(height: 24),
                  Divider(
                    color: Colors.white,
                    thickness: 2,
                    indent: 10,
                    endIndent: 10,
                  ),
                  const SizedBox(height: 24),

                  Row(
                    children: [
                      Assets.icons.language.image(width: 25, height: 25, color: Colors.white),
                      const SizedBox(width: 8),
                      Text(
                        local.language,
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: ColorPalette.textLightColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: mediaQuery.size.width * 0.67,
                    child: DropdownButton<String>(
                      value: provider.currentLanguage == 'en' ? local.english : local.arabic,
                      dropdownColor: Colors.black,
                      style: theme.textTheme.titleLarge?.copyWith(color: Colors.white),
                      iconEnabledColor: Colors.white,
                      underline: Container(height: 2, color: Colors.white),
                      isExpanded: true,
                      onChanged: (value) {
                        provider.changeLanguage(
                          value == local.english ? 'en' : 'ar',
                        );
                      },
                      items: languageList.map((String langName) {
                        return DropdownMenuItem<String>(
                          value: langName,
                          child: Text(langName),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}