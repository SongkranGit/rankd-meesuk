import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/modules/about/bindings/about_binding.dart';
import 'package:rankdmeesuk/app/modules/about/views/about_view.dart';
import 'package:rankdmeesuk/app/modules/assessment_history/bindings/assessment_history_binding.dart';
import 'package:rankdmeesuk/app/modules/assessment_history/views/assessment_history_view.dart';
import 'package:rankdmeesuk/app/modules/main/controllers/main_controller.dart';
import 'package:rankdmeesuk/app/modules/main/models/menu.dart';

enum DrawerSections { worker, purpose }

class SidebarDrawer extends StatefulWidget {
  final VoidCallback onPressLogout;
  final Map sidbarMenuIcon;
  final String memberFullname;
  final List<Menu> sideBarMenus;

  SidebarDrawer(
      {Key? key,
      required this.onPressLogout,
      required this.sidbarMenuIcon,
      required this.memberFullname,
      required this.sideBarMenus})
      : super(key: key);

  @override
  _SidebarDrawerState createState() {
    return _SidebarDrawerState();
  }
}

class _SidebarDrawerState extends State<SidebarDrawer> {
  var currentPage = DrawerSections.worker;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            buildSidebarHeader(),
            Expanded(child: buildMenuList()),
            buildLogout(),
          ],
        ),
      ),
    );
  }

  Widget buildSidebarHeader() {
    return Container(
      color: ThemeConfig.primaryColor,
      width: double.infinity,
      height: 200,
      padding: EdgeInsets.only(top: 20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GetX<MainController>(
            builder: (_) => _.profileImageUrl.isNotEmpty
                ? Container(
                    margin: EdgeInsets.only(bottom: 10),
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                      image: DecorationImage(
                        image: NetworkImage(_.profileImageUrl.value),
                      ),
                    ),
                  )
                : Icon(
                    Icons.account_circle,
                    color: Colors.grey[100],
                    size: 100,
                  ),
          ),
          Text(
            widget.memberFullname,
            style: TextStyle(color: Colors.white, fontSize: 18, fontFamily: ThemeConfig.PROMPT_REGULAR),
          ),
        ],
      ),
    );
  }

  Widget buildMenuList() {
    return Container(
      padding: EdgeInsets.only(top: 15),
      child: SingleChildScrollView(
        child: Column(
          children: [
            menuItem(1, "เกี่ยวกับคณะทำงาน", widget.sidbarMenuIcon["about"],
                currentPage == DrawerSections.worker ? true : false),
            Divider(height: 1, color: Colors.grey[300]),
            menuItem(3, "ประวัติการประเมิน", widget.sidbarMenuIcon["examHistory"],
                currentPage == DrawerSections.purpose ? true : false),
            Divider(height: 1, color: Colors.grey[300]),
            menuItem(2, "ลบบัญชีผู้ใช้", widget.sidbarMenuIcon["removeAccount"],
                currentPage == DrawerSections.purpose ? true : false,
                webviewUrl: getWebviewUrlByMenuId('12')),
            Divider(height: 1, color: Colors.grey[300]),
          ],
        ),
      ),
    );
  }

  Widget menuItem(int id, String? title, String? iconUrl, bool selected, {String? webviewUrl = ''}) {
    return Material(
      child: InkWell(
        onTap: () {
          ZoomDrawer.of(context)!.close();
          switch (id) {
            case 1:
              Get.to(() => AboutView(), binding: AboutBinding(), transition: Transition.rightToLeft);
              break;
            case 2:
              break;
            case 3:
              Get.to(() => AssessmentHistoryView(),
                  binding: AssessmentHistoryBinding(), transition: Transition.rightToLeft);
              break;
          }
        },
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 10, top: 8, bottom: 8),
              child: iconUrl != null
                  ? SvgPicture.network(
                      iconUrl,
                      height: 30,
                      width: 30,
                      color: Colors.grey[500],
                    )
                  : SizedBox(),
            ),
            Expanded(
              flex: 3,
              child: Text(title ?? '',
                  style: TextStyle(
                      color: ThemeConfig.primaryTextColor, fontSize: 14.sp, fontFamily: ThemeConfig.PROMPT_REGULAR)),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildLogout() {
    return Container(
      margin: const EdgeInsets.only(left: 20, right: 20, bottom: 15),
      child: SizedBox(
        height: 40.h,
        width: double.infinity,
        child: ElevatedButton.icon(
          icon: Icon(
            FontAwesomeIcons.signOutAlt,
            color: Colors.white,
            size: 25.0,
          ),
          label: Text('ออกจากระบบ',
              style: TextStyle(fontSize: 14.sp, fontFamily: ThemeConfig.PROMPT_REGULAR, color: Colors.white)),
          onPressed: () {
            widget.onPressLogout();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.pink[300],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30.0),
            ),
          ),
        ),
      ),
    );
  }

  String? getWebviewUrlByMenuId(String menuId) {
    if (widget.sideBarMenus.isNotEmpty) {
      for (var item in widget.sideBarMenus) {
        if (item.id == menuId) {
          return item.linkUrl;
        }
      }
    }
    return '';
  }
}
