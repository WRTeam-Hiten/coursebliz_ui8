// What a profile menu row that opens no screen does when tapped. The data
// layer names the action; the menu card runs it (see ProfileMenuCard).
enum ProfileMenuAction {
  // Opens the Billing Details sheet.
  billingDetails,

  // Opens the System Language sheet.
  systemLanguage,

  // Opens the Logout confirmation sheet.
  logout,

  // Shows the demo notice (a row with no screen in this template).
  demoNotice,
}
