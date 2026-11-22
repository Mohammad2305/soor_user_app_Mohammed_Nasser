class TermsSection {
  final String title;
  final List<String> items;

  const TermsSection({required this.title, required this.items});
}

class Terms {
  static const String intro =
      'Welcome to the "Soor" app. By using the app, you agree to be bound by these terms and conditions. '
      'Please read these terms carefully before using our services. '
      'Your use of or registration on the app constitutes full acceptance of all the provisions of these terms.';
  static const List<TermsSection> sections = [
    TermsSection(
      title: '2. Definitions',
      items: [
        'Application: The "Soor" application, designed for booking bodyguard and personal security services.',
        'User: Any person who downloads the application, registers, or uses its services.',
        'Service Provider: Any individual or company registered within the application to provide personal security services.',
        'Management: The "Soor" application team responsible for the operation and administration of the application.',
      ],
    ),
    TermsSection(
      title: '3. Use of the Application',
      items: [
        'Users must be at least 18 years of age to use "Soor" services.',
        'Users are required to provide accurate and truthful information during registration.',
        'The use of the application for any illegal purpose or in a manner that violates public morality is prohibited.',
        'The application reserves the right to suspend or delete an account in the event of any violation of these terms.',
      ],
    ),
    TermsSection(
      title: '4. Services',
      items: [
        'The application connects clients with bodyguard service providers based on availability and location.',
        'The application acts solely as an intermediary and assumes no direct liability for the actions of service providers while on duty.',
        'Service providers bear full responsibility for their performance, appearance, and professional conduct throughout the engagement period.',
      ],
    ),
    TermsSection(
      title: '5. Payment and Refunds',
      items: [
        'Payments for services must be made through the methods approved within the application.',
        'Service fees or cancellation charges may be applied in accordance with the application’s policy.',
        'Refunds are issued only in cases determined by the Management following a review.',
      ],
    ),
    TermsSection(
      title: '6. Legal Liability',
      items: [
        'The "Soor" application is not liable for any damages or losses resulting from the misuse of the service by the user or the service provider.',
        'The user is solely responsible for any transactions or agreements made outside the scope of the application.',
      ],
    ),
    TermsSection(
      title: '7. Privacy',
      items: [
        'The "Soor" application respects user privacy and maintains the confidentiality of data.',
        'For further details, please refer to the application’s Privacy Policy.',
      ],
    ),
    TermsSection(
      title: '8. Amendments to the Terms',
      items: [
        'The "Soor" application reserves the right to amend these terms at any time.',
        'Users will be notified of any material changes; continued use of the application following such amendments constitutes implicit acceptance of the new terms.',
      ],
    ),
  ];
}
