// class ProjectsListScreen extends StatelessWidget {
//   const ProjectsListScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Flutter UI Challenges and Mini Projects')),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(Dimens.largePadding),
//         child: Column(
//           children: [
//             BorderedContainer(
//               child: InkWell(
//                 borderRadius: BorderRadius.circular(Dimens.corners),
//                 onTap: () {
//                   appPush(context, SplashScreen());
//                 },
//                 child: ListTile(
//                   title: Text('Coffee App UI'),
//                   leading: Icon(Icons.coffee_outlined),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
