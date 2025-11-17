class TemplateModel {
  final String id;
  final String title;
  final String headerText;
  final String footerText;
  final String logoPath;
  final String primaryColor;
  final String secondaryColor;
  TemplateModel({required this.id, this.title='', this.headerText='', this.footerText='', this.logoPath='', this.primaryColor='#3F51B5', this.secondaryColor='#FF5722'});
  Map<String,dynamic> toMap() => {'id': id, 'title': title, 'header_text': headerText, 'footer_text': footerText, 'logo_path': logoPath, 'primary_color': primaryColor, 'secondary_color': secondaryColor};
  factory TemplateModel.fromMap(Map<String,dynamic> m) => TemplateModel(
    id: m['id'], title: m['title'] ?? '', headerText: m['header_text'] ?? '', footerText: m['footer_text'] ?? '', logoPath: m['logo_path'] ?? '', primaryColor: m['primary_color'] ?? '#3F51B5', secondaryColor: m['secondary_color'] ?? '#FF5722'
  );
}
