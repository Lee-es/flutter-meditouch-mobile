import 'package:flutter/cupertino.dart';
import 'package:meditouch/core/extension/l10n_ext.dart';

class TermsSection {
  final String title;
  final String body;

  const TermsSection({required this.title, required this.body});
}

List<TermsSection> getServiceSections(BuildContext context) {
  final l10n = context.l10n;
  final serviceSections = <TermsSection>[
    TermsSection(
      title: l10n.termsServiceOneTitle,
      body: l10n.termsServiceOneBody,
    ),
    TermsSection(
      title: l10n.termsServiceTwoTitle,
      body: l10n.termsServiceTwoBody,
    ),
    TermsSection(
      title: l10n.termsServiceThreeTitle,
      body: l10n.termsServiceThreeBody,
    ),
  ];
  return serviceSections;
}

List<TermsSection> getPrivacySections(BuildContext context) {
  final l10n = context.l10n;
  final privacySections = <TermsSection>[
    TermsSection(
      title: l10n.termsPrivacyOneTitle,
      body: l10n.termsPrivacyOneBody,
    ),
    TermsSection(
      title: l10n.termsPrivacyTwoTitle,
      body: l10n.termsPrivacyTwoBody,
    ),
    TermsSection(
      title: l10n.termsPrivacyThreeTitle,
      body: l10n.termsPrivacyThreeBody,
    ),
  ];
  return privacySections;
}
