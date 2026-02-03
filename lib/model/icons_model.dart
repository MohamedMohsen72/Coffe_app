class IconsModel{
 final String icon;
 final String name;

  IconsModel( {required this.name,required this.icon});
  static List<IconsModel>image=[
    IconsModel(icon: 'Assets/image/icon/Vector.svg', name: 'Smail'),
    IconsModel(icon: 'Assets/image/icon/Vector.svg', name: 'Medium'),
    IconsModel(icon: 'Assets/image/icon/Vector.svg', name: 'Large'),
    IconsModel(icon: 'Assets/image/icon/Group.svg', name: 'More'),
  ];
     
}