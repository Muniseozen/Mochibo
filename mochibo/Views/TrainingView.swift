import SwiftUI

struct TrainingView: View {
    @Binding var language: AppLanguage

    private var l: L10n { L10n(lang: language) }

    var body: some View {
        NavigationStack {
            VStack {
                Spacer()
                Image(systemName: "dumbbell.fill")
                    .font(.system(size: 48))
                    .foregroundColor(MochiTheme.primary)
                Text(l.tabTraining)
                    .font(.system(size: 20, weight: .semibold, design: .rounded))
                    .foregroundColor(MochiTheme.textPrimary)
                    .padding(.top, 24)
                Spacer()
            }
            .frame(maxWidth: .infinity)
            .background(MochiTheme.backgroundWhite)
        }
    }
}

#Preview {
    TrainingView(language: .constant(.ja))
}
