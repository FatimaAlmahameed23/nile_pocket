enum Currency {
  usd('USD', 'US Dollar', '🇺🇸', 2),
  jod('JOD', 'Jordanian Dinar', '🇯🇴', 3),
  egp('EGP', 'Egyptian Pound', '🇪🇬', 2);

  const Currency(this.code, this.name, this.flag, this.decimals);

  final String code;
  final String name;
  final String flag;
  final int decimals;
}