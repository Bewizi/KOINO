import SwiftUI

struct ReportBlockView: View {
    @Environment(\.dismiss) private var dismiss

    let memberName: String

    @State private var selectedReason: ReportReason = .harassment
    @State private var additionalDetails = ""
    @State private var shouldBlockMember = true
    @State private var showingSubmittedAlert = false

    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: KoinoSpacing.xxl) {
                header
                introductionCard
                reasonSection
                detailsSection
                blockSection
                actionButtons
            }
            .padding(.horizontal, KoinoSpacing.screenHorizontal)
            .padding(.top, KoinoSpacing.xxl)
            .padding(.bottom, KoinoSpacing.xxl)
        }
        .scrollDismissesKeyboard(.interactively)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(KoinoColor.background.ignoresSafeArea())
        .navigationBarBackButtonHidden(true)
        .alert("Report submitted", isPresented: $showingSubmittedAlert) {
            Button("Done") {
                dismiss()
            }
        } message: {
            Text("Thank you. Youth fellowship leaders will review your report privately.")
        }
    }

    private var header: some View {
        ZStack {
            Text("Report & Block")
                .font(KoinoFont.headlineLarge)
                .foregroundStyle(KoinoColor.onBackground)

            HStack {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "arrow.left")
                        .font(.system(size: 27, weight: .regular))
                        .foregroundStyle(KoinoColor.onBackground)
                        .frame(width: 50, height: 50)
                        .background(KoinoColor.surface)
                        .clipShape(Circle())
                        .overlay {
                            Circle()
                                .stroke(KoinoColor.outlineVariant, lineWidth: 1)
                        }
                }
                .accessibilityLabel("Back")

                Spacer()
            }
        }
        .frame(height: 50)
    }

    private var introductionCard: some View {
        VStack(alignment: .center, spacing: KoinoSpacing.sm) {
            Text("Report \(memberName)")
                .font(KoinoFont.headlineMedium)
                .foregroundStyle(KoinoColor.onSurface)

            Text("Reports are private and reviewed by\nyouth fellowship leaders.")
                .font(KoinoFont.bodyLarge)
                .foregroundStyle(KoinoColor.onSurfaceVariant)
                .lineSpacing(4)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, alignment: .center)
        .padding(.horizontal, KoinoSpacing.xxxl)
        .padding(.vertical, KoinoSpacing.xl)
        .background(KoinoColor.surface)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(KoinoColor.outlineVariant, lineWidth: 1)
        }
        .shadow(color: KoinoColor.onBackground.opacity(0.04), radius: 6, y: 2)
    }

    private var reasonSection: some View {
        VStack(alignment: .leading, spacing: KoinoSpacing.sm) {
            Text("Select a reason for reporting")
                .font(KoinoFont.titleLarge)
                .foregroundStyle(KoinoColor.onBackground)

            VStack(spacing: 0) {
                ForEach(ReportReason.allCases) { reason in
                    Button {
                        selectedReason = reason
                    } label: {
                        HStack(spacing: KoinoSpacing.lg) {
                            Text(reason.title)
                                .font(KoinoFont.bodyLarge)
                                .foregroundStyle(KoinoColor.onSurface)
                                .multilineTextAlignment(.leading)

                            Spacer(minLength: KoinoSpacing.sm)

                            RadioButton(isSelected: selectedReason == reason)
                        }
                        .padding(.horizontal, KoinoSpacing.xxl)
                        .frame(minHeight: 53)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)

                    if reason != ReportReason.allCases.last {
                        Divider()
                            .overlay(KoinoColor.outlineVariant)
                    }
                }
            }
            .background(KoinoColor.surface)
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .stroke(KoinoColor.outlineVariant, lineWidth: 1)
            }
        }
    }

    private var detailsSection: some View {
        VStack(alignment: .leading, spacing: KoinoSpacing.sm) {
            Text("Additional details (Optional)")
                .font(KoinoFont.titleLarge)
                .foregroundStyle(KoinoColor.onBackground)

            ZStack(alignment: .topLeading) {
                TextEditor(text: $additionalDetails)
                    .font(KoinoFont.bodyLarge)
                    .foregroundStyle(KoinoColor.onSurface)
                    .scrollContentBackground(.hidden)
                    .padding(.horizontal, KoinoSpacing.md)
                    .padding(.vertical, KoinoSpacing.sm)

                if additionalDetails.isEmpty {
                    Text("Share any context that would help our\ncommunity leaders...")
                        .font(KoinoFont.bodyLarge)
                        .foregroundStyle(KoinoColor.onSurfaceVariant)
                        .lineSpacing(4)
                        .padding(.horizontal, KoinoSpacing.xxl)
                        .padding(.top, KoinoSpacing.lg)
                        .allowsHitTesting(false)
                }
            }
            .frame(height: 85)
            .background(KoinoColor.surface)
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .stroke(KoinoColor.outlineVariant, lineWidth: 1)
            }
        }
    }

    private var blockSection: some View {
        Button {
            shouldBlockMember.toggle()
        } label: {
            HStack(spacing: KoinoSpacing.lg) {
                VStack(alignment: .leading, spacing: KoinoSpacing.sm) {
                    Text("Also block this member")
                        .font(KoinoFont.headlineMedium)
                        .foregroundStyle(KoinoColor.onSurface)

                    Text("They won't be able to message or find\nyou.")
                        .font(KoinoFont.bodyLarge)
                        .foregroundStyle(KoinoColor.onSurfaceVariant)
                        .lineSpacing(4)
                        .multilineTextAlignment(.leading)
                }

                Spacer(minLength: KoinoSpacing.sm)

                CheckmarkBox(isChecked: shouldBlockMember)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, KoinoSpacing.xxl)
            .padding(.vertical, KoinoSpacing.xl)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .background(KoinoColor.surface)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(KoinoColor.outlineVariant, lineWidth: 1)
        }
        .shadow(color: KoinoColor.onBackground.opacity(0.04), radius: 6, y: 2)
    }

    private var actionButtons: some View {
        VStack(spacing: KoinoSpacing.md) {
            Button {
                showingSubmittedAlert = true
            } label: {
                Label("Submit Report & Block", systemImage: "nosign")
                    .font(KoinoFont.headlineMedium)
                    .foregroundStyle(KoinoColor.onPrimary)
                    .frame(maxWidth: .infinity)
                    .frame(height: 52)
                    .background(KoinoColor.error)
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }
            .buttonStyle(.plain)

            Button("Cancel") {
                dismiss()
            }
            .font(KoinoFont.headlineMedium)
            .foregroundStyle(KoinoColor.onBackground)
            .frame(maxWidth: .infinity)
            .frame(height: 52)
            .background(KoinoColor.surface)
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .stroke(KoinoColor.outlineVariant, lineWidth: 1)
            }
        }
    }
}

private enum ReportReason: String, CaseIterable, Identifiable {
    case harassment
    case spam
    case inappropriateContent
    case impersonation
    case somethingElse

    var id: String { rawValue }

    var title: String {
        switch self {
        case .harassment: "Harassment or unkind behavior"
        case .spam: "Spam or unwanted messages"
        case .inappropriateContent: "Inappropriate content"
        case .impersonation: "Impersonation or fake account"
        case .somethingElse: "Something else"
        }
    }
}

private struct RadioButton: View {
    let isSelected: Bool

    var body: some View {
        Circle()
            .stroke(isSelected ? KoinoColor.primary : KoinoColor.outline, lineWidth: isSelected ? 7 : 1.5)
            .frame(width: 22, height: 22)
            .accessibilityHidden(true)
    }
}

private struct CheckmarkBox: View {
    let isChecked: Bool

    var body: some View {
        RoundedRectangle(cornerRadius: 7, style: .continuous)
            .fill(isChecked ? KoinoColor.primary : KoinoColor.surface)
            .frame(width: 22, height: 22)
            .overlay {
                if isChecked {
                    Image(systemName: "checkmark")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(KoinoColor.onPrimary)
                } else {
                    RoundedRectangle(cornerRadius: 7, style: .continuous)
                        .stroke(KoinoColor.outline, lineWidth: 2)
                }
            }
            .accessibilityHidden(true)
    }
}

