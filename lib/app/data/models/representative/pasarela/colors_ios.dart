class ColorsChechout
{
  // General colors of the checkout UI
  String? primaryBackgroundColor;
  String? primaryForegroundColor;
  String? confirmationButtonColor;
  String? confirmationButtonTextColor;
  String? errorColor;
  String? separatorColor;

  // Navigation bar customization
  String? navigationBarTintColor;
  String? navigationBarBackgroundColor;
  String? navigationBarTextAttributes;
  String? navigationItemTextAttributes;

  // Payment brands list customization
  String? cellHighlightedBackgroundColor;
  String? cellHighlightedTextColor;

  // Fonts customization
  double? primaryFont;
  double? secondaryFont;
  double? confirmationButtonFont;
  double? errorFont;


  ColorsChechout({
    this.primaryBackgroundColor,
    this.primaryForegroundColor,
    this.confirmationButtonColor,
    this.confirmationButtonTextColor,
    this.errorColor,
    this.separatorColor,
    this.navigationBarTintColor,
    this.navigationBarBackgroundColor,
    this.navigationBarTextAttributes,
    this.navigationItemTextAttributes,
    this.cellHighlightedBackgroundColor,
    this.cellHighlightedTextColor,
    this.primaryFont,
    this.secondaryFont,
    this.confirmationButtonFont,
    this.errorFont});

  Map<String, dynamic> toJson() {
    return {
      "primaryBackgroundColor": primaryBackgroundColor,
      "primaryForegroundColor": primaryForegroundColor,
      "confirmationButtonColor": confirmationButtonColor,
      "confirmationButtonTextColor": confirmationButtonTextColor,
      "errorColor": errorColor,
      "separatorColor": separatorColor,
      "navigationBarTintColor": navigationBarTintColor,
      "navigationBarBackgroundColor": navigationBarBackgroundColor,
      "navigationBarTextAttributes": navigationBarTextAttributes,
      "navigationItemTextAttributes": navigationItemTextAttributes,
      "cellHighlightedBackgroundColor": cellHighlightedBackgroundColor,
      "cellHighlightedTextColor": cellHighlightedTextColor,
      "primaryFont": primaryFont,
      "secondaryFont": secondaryFont,
      "confirmationButtonFont": confirmationButtonFont,
      "errorFont": errorFont
    };
  }
}
