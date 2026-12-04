import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_theme.dart';
import 'admin_models.dart';
import 'admin_widgets.dart';
import 'web_pdf_helper.dart';

/// Legal, Privacy & Policy PDF Manager (/admin/legal) matching Blueprint Part 02 §8.1 & §10.
/// Enables admins to upload official PDFs for Privacy Policy, Terms of Use,
/// Cookie Policy, Disclaimer, Corporate Information & Data Protection, and publish them live.
class AdminLegalView extends StatefulWidget {
  const AdminLegalView({super.key});

  @override
  State<AdminLegalView> createState() => _AdminLegalViewState();
}

class _AdminLegalViewState extends State<AdminLegalView> {
  String _filter = 'All'; // All | With PDF | Text Only

  Color _statusColor(CmsStatus s) {
    switch (s) {
      case CmsStatus.draft:
        return AdminColors.neutralSlate;
      case CmsStatus.inReview:
        return AdminColors.warningAmber;
      case CmsStatus.approved:
        return AdminColors.infoBlue;
      case CmsStatus.published:
        return AdminColors.successGreen;
    }
  }

  String _statusLabel(CmsStatus s) {
    switch (s) {
      case CmsStatus.draft:
        return 'Draft';
      case CmsStatus.inReview:
        return 'In Review';
      case CmsStatus.approved:
        return 'MD Approved';
      case CmsStatus.published:
        return 'Published';
    }
  }

  Future<void> _handleUploadPdf(
    BuildContext context,
    LegalDocumentRecord doc,
  ) async {
    final picked = await pickPdfFile();
    if (picked == null) return;

    AdminStore.instance.uploadLegalPdf(
      doc,
      fileName: picked.fileName,
      blobUrl: picked.blobUrl,
      sizeLabel: picked.sizeLabel,
    );

    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Uploaded "${picked.fileName}" (${picked.sizeLabel}) and published to ${doc.route}.',
          style: const TextStyle(fontFamily: AppTheme.fontFamily),
        ),
        backgroundColor: AdminColors.successGreen,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _openPdfPreviewDialog(
    BuildContext context,
    LegalDocumentRecord doc,
  ) {
    if (!doc.hasPdf) return;
    showDialog(
      context: context,
      builder: (dlgCtx) => Dialog(
        backgroundColor: AdminColors.cardBg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 940, maxHeight: 780),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(20, 14, 14, 14),
                decoration: const BoxDecoration(
                  color: AppTheme.navyDark,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.picture_as_pdf_outlined,
                        color: AppTheme.orange, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${doc.title} · ${doc.pdfFileName ?? ''}',
                            style: const TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.white,
                            ),
                          ),
                          Text(
                            'Version ${doc.version} · Effective ${doc.effectiveDate} · Route: ${doc.route}',
                            style: const TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 11.5,
                              color: Color(0xFF94A3B8),
                            ),
                          ),
                        ],
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () => openPdfUrl(doc.pdfBlobUrl!),
                      style:
                          TextButton.styleFrom(foregroundColor: AppTheme.white),
                      icon: const Icon(Icons.open_in_new_rounded, size: 15),
                      label: const Text('New Tab'),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded,
                          color: AppTheme.silver),
                      onPressed: () => Navigator.of(dlgCtx).pop(),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: buildEmbeddedPdfViewer(
                    viewId: 'admin-legal-pdf-${doc.id}-${doc.pdfViewVersion}',
                    url: doc.pdfBlobUrl!,
                    height: 660,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openEditMetaDialog(BuildContext context, LegalDocumentRecord doc) {
    final versionCtrl = TextEditingController(text: doc.version);
    final effectiveCtrl = TextEditingController(text: doc.effectiveDate);
    CmsStatus status = doc.status;
    bool showPdf = doc.showPdfOnWebsite;

    showDialog(
      context: context,
      builder: (dlgCtx) => StatefulBuilder(
        builder: (ctx, setDlgState) {
          return Dialog(
            backgroundColor: AdminColors.cardBg,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.fromLTRB(20, 16, 14, 16),
                    decoration: const BoxDecoration(
                      color: AppTheme.navyDark,
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(14)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.gavel_outlined,
                            color: AppTheme.orange, size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${doc.id} · ${doc.title}',
                                style: const TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: 15.5,
                                  fontWeight: FontWeight.w800,
                                  color: AppTheme.white,
                                ),
                              ),
                              Text(
                                'Public URL: ${doc.route}',
                                style: const TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: 12,
                                  color: Color(0xFF94A3B8),
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close_rounded,
                              color: AppTheme.silver),
                          onPressed: () => Navigator.of(dlgCtx).pop(),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: versionCtrl,
                                style: const TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: 13,
                                  color: AdminColors.textPrimary,
                                ),
                                decoration: const InputDecoration(
                                  labelText: 'Document Version',
                                  hintText: 'e.g. v1.2',
                                  border: OutlineInputBorder(),
                                  isDense: true,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextField(
                                controller: effectiveCtrl,
                                style: const TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: 13,
                                  color: AdminColors.textPrimary,
                                ),
                                decoration: const InputDecoration(
                                  labelText: 'Effective Date',
                                  hintText: 'e.g. 02 Dec 2026',
                                  border: OutlineInputBorder(),
                                  isDense: true,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        DropdownButtonFormField<CmsStatus>(
                          initialValue: status,
                          dropdownColor: AdminColors.cardBg,
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 13,
                            color: AdminColors.textPrimary,
                          ),
                          decoration: const InputDecoration(
                            labelText: 'Publication Status',
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                          items: CmsStatus.values
                              .map(
                                (s) => DropdownMenuItem(
                                  value: s,
                                  child: Text(
                                    _statusLabel(s),
                                    style: const TextStyle(
                                      fontFamily: AppTheme.fontFamily,
                                      fontSize: 13,
                                      color: AdminColors.textPrimary,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (next) {
                            if (next != null) {
                              setDlgState(() => status = next);
                            }
                          },
                        ),
                        const SizedBox(height: 14),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AdminColors.canvasBg,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AdminColors.border),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    doc.hasPdf
                                        ? Icons.picture_as_pdf_rounded
                                        : Icons.description_outlined,
                                    color: doc.hasPdf
                                        ? AdminColors.dangerRed
                                        : AdminColors.textMuted,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      doc.hasPdf
                                          ? '${doc.pdfFileName} (${doc.pdfSizeLabel})'
                                          : 'No PDF uploaded — website uses default structured text',
                                      style: const TextStyle(
                                        fontFamily: AppTheme.fontFamily,
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w600,
                                        color: AdminColors.textPrimary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  ElevatedButton.icon(
                                    onPressed: () async {
                                      await _handleUploadPdf(context, doc);
                                      if (ctx.mounted) {
                                        setDlgState(() {
                                          showPdf = doc.showPdfOnWebsite;
                                          status = doc.status;
                                        });
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppTheme.orange,
                                      foregroundColor: AppTheme.white,
                                      elevation: 0,
                                    ),
                                    icon: const Icon(Icons.upload_file_rounded,
                                        size: 15),
                                    label: Text(
                                      doc.hasPdf ? 'Replace PDF' : 'Upload PDF',
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ),
                                  if (doc.hasPdf) ...[
                                    OutlinedButton.icon(
                                      onPressed: () {
                                        AdminStore.instance.removeLegalPdf(doc);
                                        setDlgState(() => showPdf = false);
                                      },
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: AdminColors.dangerRed,
                                        side: const BorderSide(
                                          color: AdminColors.border,
                                        ),
                                      ),
                                      icon: const Icon(
                                        Icons.delete_outline_rounded,
                                        size: 15,
                                      ),
                                      label: const Text(
                                        'Remove PDF',
                                        style: TextStyle(fontSize: 12),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                              if (doc.hasPdf) ...[
                                const SizedBox(height: 6),
                                SwitchListTile(
                                  dense: true,
                                  contentPadding: EdgeInsets.zero,
                                  title: const Text(
                                    'Show Uploaded PDF on Public Website',
                                    style: TextStyle(
                                      fontFamily: AppTheme.fontFamily,
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w600,
                                      color: AdminColors.textPrimary,
                                    ),
                                  ),
                                  value: showPdf,
                                  activeThumbColor: AppTheme.orange,
                                  onChanged: (v) =>
                                      setDlgState(() => showPdf = v),
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: () => Navigator.of(dlgCtx).pop(),
                              child: const Text('Cancel'),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton.icon(
                              onPressed: () {
                                AdminStore.instance.updateLegalDocumentMeta(
                                  doc,
                                  version: versionCtrl.text,
                                  effectiveDate: effectiveCtrl.text,
                                  status: status,
                                  showPdfOnWebsite: showPdf,
                                );
                                Navigator.of(dlgCtx).pop();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppTheme.navyDark,
                                foregroundColor: AppTheme.white,
                                elevation: 0,
                              ),
                              icon: const Icon(Icons.save_outlined, size: 15),
                              label: const Text('Save Changes'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ).then((_) {
      versionCtrl.dispose();
      effectiveCtrl.dispose();
    });
  }

  @override
  Widget build(BuildContext context) {
    final store = AdminStore.instance;
    if (!store.canManageLegal) {
      return AdminAccessRestrictedBanner(
        moduleName: 'Legal & Policy PDF Management',
        requiredRoles:
            'R01 Managing Director, R02 System Administrator, R03 Content Manager',
        currentRoleLabel:
            '${store.currentRole.code} · ${store.currentRole.title}',
      );
    }

    final docs = store.legalDocuments;
    final withPdfCount = docs.where((d) => d.hasPdf).length;
    final livePdfCount = docs.where((d) => d.hasLivePdf).length;

    final filtered = _filter == 'All'
        ? docs
        : (_filter == 'With PDF'
            ? docs.where((d) => d.hasPdf).toList()
            : docs.where((d) => !d.hasPdf).toList());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Governance & Behaviour Banner
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AdminColors.cardBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AdminColors.border),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.picture_as_pdf_outlined,
                  color: AppTheme.orange, size: 22),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Legal, Privacy & Statutory Policy PDF Publishing',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: AdminColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Upload an official signed PDF for Privacy Policy, Terms of Use, Cookie Policy, Website Disclaimer, Corporate Info, or Data Protection. '
                      'Once uploaded and toggled live, it renders directly on the corresponding public legal webpage with download access.',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 12,
                        color: AdminColors.textSecondary,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Quick Stats Strip + Filter Chips
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 10,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _FilterChip(
                  label: 'All Legal Pages (${docs.length})',
                  selected: _filter == 'All',
                  onTap: () => setState(() => _filter = 'All'),
                ),
                _FilterChip(
                  label: 'PDF Uploaded ($withPdfCount)',
                  selected: _filter == 'With PDF',
                  onTap: () => setState(() => _filter = 'With PDF'),
                ),
                _FilterChip(
                  label: 'Standard Text (${docs.length - withPdfCount})',
                  selected: _filter == 'Text Only',
                  onTap: () => setState(() => _filter = 'Text Only'),
                ),
              ],
            ),
            AdminStatusChip(
              label: '$livePdfCount Live PDF${livePdfCount == 1 ? '' : 's'} Active on Site',
              color: livePdfCount > 0
                  ? AdminColors.successGreen
                  : AdminColors.infoBlue,
              icon: Icons.public_outlined,
            ),
          ],
        ),

        const SizedBox(height: 16),

        AdminSectionCard(
          title: 'Corporate Legal Documents & Policy PDFs',
          subtitle:
              'Upload PDF documents, manage versions/effective dates, and preview live public pages',
          padding: EdgeInsets.zero,
          child: AdminDataTable(
            minTableWidth: 1020,
            columns: const [
              AdminTableColumn(label: 'Document & Public Route', flex: 3),
              AdminTableColumn(label: 'Active PDF File', flex: 2),
              AdminTableColumn(label: 'Version & Effective', fixedWidth: 155),
              AdminTableColumn(label: 'Status', fixedWidth: 130),
              AdminTableColumn(
                label: 'Show PDF',
                fixedWidth: 88,
                alignment: Alignment.center,
              ),
              AdminTableColumn(
                label: 'Actions',
                fixedWidth: 325,
                alignment: Alignment.centerRight,
              ),
            ],
            rowCount: filtered.length,
            cellBuilder: (ctx, i, col) {
              final doc = filtered[i];
              switch (col) {
                case 0:
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Wrap(
                        spacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            doc.title,
                            style: const TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: AdminColors.textPrimary,
                            ),
                          ),
                          AdminStatusChip(
                            label: doc.badge,
                            color: AdminColors.infoBlue,
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${doc.id} · Route: ${doc.route} · Owner: ${doc.owner}',
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 11.5,
                          color: AdminColors.textMuted,
                        ),
                      ),
                    ],
                  );
                case 1:
                  if (!doc.hasPdf) {
                    return const Text(
                      'Default Web Text (No PDF)',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 12,
                        color: AdminColors.textMuted,
                      ),
                    );
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.picture_as_pdf_rounded,
                            size: 15,
                            color: AdminColors.dangerRed,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              doc.pdfFileName!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: AdminColors.textPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${doc.pdfSizeLabel ?? ''} · ${doc.pdfUploadedAt ?? ''}',
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 11,
                          color: AdminColors.textMuted,
                        ),
                      ),
                    ],
                  );
                case 2:
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        doc.version,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: AdminColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Eff: ${doc.effectiveDate}',
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 11.5,
                          color: AdminColors.textMuted,
                        ),
                      ),
                    ],
                  );
                case 3:
                  return AdminStatusChip(
                    label: _statusLabel(doc.status),
                    color: _statusColor(doc.status),
                  );
                case 4:
                  return Tooltip(
                    message: doc.hasPdf
                        ? 'Toggle whether uploaded PDF displays on ${doc.route}'
                        : 'Upload a PDF first to enable PDF display',
                    child: Switch(
                      value: doc.showPdfOnWebsite,
                      activeThumbColor: AppTheme.orange,
                      onChanged: doc.hasPdf
                          ? (_) => store.toggleLegalPdfVisibility(doc)
                          : null,
                    ),
                  );
                case 5:
                  return Wrap(
                    alignment: WrapAlignment.end,
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () => _handleUploadPdf(context, doc),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.orange,
                          foregroundColor: AppTheme.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 11,
                            vertical: 9,
                          ),
                        ),
                        icon: const Icon(Icons.upload_file_rounded, size: 14),
                        label: Text(
                          doc.hasPdf ? 'Replace PDF' : 'Upload PDF',
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (doc.hasPdf)
                        OutlinedButton.icon(
                          onPressed: () => _openPdfPreviewDialog(context, doc),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AdminColors.infoBlue,
                            side: const BorderSide(color: AdminColors.border),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 9,
                            ),
                          ),
                          icon: const Icon(Icons.picture_as_pdf_outlined,
                              size: 14),
                          label: const Text(
                            'PDF',
                            style: TextStyle(fontSize: 11.5),
                          ),
                        ),
                      IconButton(
                        tooltip: 'Edit Version / Effective Date',
                        onPressed: () => _openEditMetaDialog(context, doc),
                        icon: const Icon(
                          Icons.edit_outlined,
                          size: 18,
                          color: AdminColors.textSecondary,
                        ),
                      ),
                      IconButton(
                        tooltip: 'View Public Page (${doc.route})',
                        onPressed: () => context.go(doc.route),
                        icon: const Icon(
                          Icons.open_in_new_rounded,
                          size: 18,
                          color: AdminColors.textPrimary,
                        ),
                      ),
                      if (doc.hasPdf)
                        IconButton(
                          tooltip: 'Remove Uploaded PDF',
                          onPressed: () => store.removeLegalPdf(doc),
                          icon: const Icon(
                            Icons.delete_outline_rounded,
                            size: 18,
                            color: AdminColors.dangerRed,
                          ),
                        ),
                    ],
                  );
                default:
                  return const SizedBox.shrink();
              }
            },
            mobileRowBuilder: (ctx, i) {
              final doc = filtered[i];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        doc.title,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: AdminColors.textPrimary,
                        ),
                      ),
                      AdminStatusChip(
                        label: _statusLabel(doc.status),
                        color: _statusColor(doc.status),
                      ),
                      AdminStatusChip(
                        label: doc.badge,
                        color: AdminColors.infoBlue,
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${doc.id} · ${doc.route} · ${doc.version} · Eff: ${doc.effectiveDate}',
                    style: const TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 11.5,
                      color: AdminColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    doc.hasPdf
                        ? 'PDF: ${doc.pdfFileName} (${doc.pdfSizeLabel}) · ${doc.showPdfOnWebsite ? "Live on Website" : "Hidden"}'
                        : 'Source: Standard Structured Web Text (No PDF uploaded)',
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 12,
                      fontWeight: doc.hasPdf ? FontWeight.w600 : FontWeight.w400,
                      color: doc.hasPdf
                          ? AdminColors.textPrimary
                          : AdminColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () => _handleUploadPdf(context, doc),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.orange,
                          foregroundColor: AppTheme.white,
                          elevation: 0,
                        ),
                        icon: const Icon(Icons.upload_file_rounded, size: 15),
                        label: Text(doc.hasPdf ? 'Replace PDF' : 'Upload PDF'),
                      ),
                      if (doc.hasPdf)
                        OutlinedButton.icon(
                          onPressed: () => _openPdfPreviewDialog(context, doc),
                          icon: const Icon(Icons.picture_as_pdf_outlined,
                              size: 15),
                          label: const Text('Preview PDF'),
                        ),
                      OutlinedButton.icon(
                        onPressed: () => _openEditMetaDialog(context, doc),
                        icon: const Icon(Icons.edit_outlined, size: 15),
                        label: const Text('Edit Info'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => context.go(doc.route),
                        icon: const Icon(Icons.open_in_new_rounded, size: 15),
                        label: const Text('View Live Page'),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: AppTheme.orange,
      backgroundColor: AdminColors.cardBg,
      side: BorderSide(
        color: selected ? AppTheme.orange : AdminColors.border,
      ),
      labelStyle: TextStyle(
        fontFamily: AppTheme.fontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: selected ? AppTheme.white : AdminColors.textPrimary,
      ),
    );
  }
}
