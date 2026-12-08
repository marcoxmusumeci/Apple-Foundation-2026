import SwiftUI

// MARK: - Main Alarm View

struct WatchSingleAlarmView: View {
    @ObservedObject var sensorManager: WatchSensorManager
    @Binding var isEditingTime: Bool

    // Internal 24h state (source of truth)
    @State private var internalHour   = 7
    @State private var internalMinute = 0
    @State private var wakeTime       = WatchSingleAlarmView.defaultWakeTime()
    @State private var isApplyingSync = false

    // Draft for picker (12h, 0–11)
    @State private var draftHour:   Int         = 7
    @State private var draftMinute: Int         = 0
    @State private var draftPeriod: AlarmPeriod = .am

    var body: some View {
        ZStack {
            if isEditingTime {
                editingView
                    .transition(.asymmetric(
                        insertion: .move(edge: .bottom).combined(with: .opacity),
                        removal:   .move(edge: .bottom).combined(with: .opacity)
                    ))
            } else {
                displayView
                    .transition(.opacity)
            }
        }
        .animation(.snappy(duration: 0.25), value: isEditingTime)
        .onAppear { applySyncedAlarm() }
        .onChange(of: sensorManager.nextAlarmDate) { old, new in
            guard old != new else { return }
            applySyncedAlarm()
        }
        .onChange(of: draftHour)   { guard !isApplyingSync else { return }; syncInternalFromDraft(); sensorManager.markNextAlarmDraftChanged() }
        .onChange(of: draftMinute) { guard !isApplyingSync else { return }; syncInternalFromDraft(); sensorManager.markNextAlarmDraftChanged() }
        .onChange(of: draftPeriod) { guard !isApplyingSync else { return }; syncInternalFromDraft(); sensorManager.markNextAlarmDraftChanged() }
    }

    // MARK: Display View

    var displayView: some View {
        ScrollView {
            VStack(spacing: 10) {

                // ── Time card ────────────────────────────────────────
                Button { openEditor() } label: {
                    HStack(alignment: .center, spacing: 4) {
                        VStack(alignment: .leading, spacing: 6) {
                            Label(
                                sensorManager.nextAlarmDate == nil
                                    ? WatchCopy.current.text(.alarm)
                                    : WatchCopy.current.text(.scheduled),
                                systemImage: "alarm.fill"
                            )
                            .font(.system(size: 13, weight: .semibold, design: .rounded))
                            .foregroundStyle(sensorManager.nextAlarmDate != nil ? .green : .secondary)

                            Text(timeText(for: displayedAlarmDate))
                                .font(.system(size: 44, weight: .regular, design: .rounded))
                                .monospacedDigit()
                                .lineLimit(1)
                                .minimumScaleFactor(0.5)
                                .foregroundStyle(.white)

                            Text(subtitleText)
                                .font(.system(size: 11, weight: .medium, design: .rounded))
                                .foregroundStyle(.secondary)
                        }

                        Spacer(minLength: 4)

                        Image(systemName: "chevron.right")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(.secondary.opacity(0.6))
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 12)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(cardBackground(tint: .white))
                }
                .buttonStyle(.plain)

                // ── Smart window card ─────────────────────────────────
                if alarmIsSet {
                    SmartWindowCard(alarmDate: displayedAlarmDate)

                    // ── Delete Alarm button ───────────────────────────
                    Button(action: deleteAlarm) {
                        Label(WatchCopy.current.text(.deleteAlarm), systemImage: "trash.fill")
                            .font(.system(size: 13, weight: .semibold, design: .rounded))
                            .foregroundStyle(.red)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 11)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.red.opacity(0.12))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .strokeBorder(Color.red.opacity(0.25), lineWidth: 1)
                                    )
                            )
                    }
                    .buttonStyle(.plain)
                }


            }
            .padding(.horizontal, 8)
            .padding(.top, 8)
            .padding(.bottom, 28)
        }
    }

    // MARK: Editing View

    var editingView: some View {
        VStack(spacing: 12) {
            Text("Set Alarm".localized(for: UserDefaults.standard.string(forKey: "appLanguage") ?? "en"))
                .font(.system(size: 15, weight: .semibold, design: .rounded))
                .foregroundStyle(.white)

            DigitalTimePickerView(
                hour:     $draftHour,
                minute:   $draftMinute,
                period:   $draftPeriod,
                onCancel: cancelEditing,
                onSave:   saveAlarm
            )
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.top, 4)
    }

    // MARK: Helpers

    private var alarmIsSet: Bool {
        sensorManager.nextAlarmDate != nil ||
        sensorManager.weeklyAlarmSyncState == .saving ||
        sensorManager.weeklyAlarmSyncState == .pending
    }

    var displayedAlarmDate: Date? {
        switch sensorManager.weeklyAlarmSyncState {
        case .saving, .pending, .unreachable: return wakeTime
        case .synced, .saved, .failed:        return sensorManager.nextAlarmDate
        }
    }

    var subtitleText: String {
        guard let date = displayedAlarmDate else { return "Tap to set".localized(for: UserDefaults.standard.string(forKey: "appLanguage") ?? "en") }
        let lang = UserDefaults.standard.string(forKey: "appLanguage") ?? "en"
        return date.formatted(
            .dateTime
                .weekday(.abbreviated).day().month(.abbreviated)
                .locale(Locale(identifier: lang))
        )
    }

    func timeText(for date: Date?) -> String {
        guard let date else { return "--:--" }
        let lang = UserDefaults.standard.string(forKey: "appLanguage") ?? "en"
        return date.formatted(
            Date.FormatStyle()
                .locale(Locale(identifier: lang))
                .hour().minute()
        )
    }

    private func cardBackground(tint: Color) -> some View {
        RoundedRectangle(cornerRadius: 16)
            .fill(tint.opacity(0.08))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .strokeBorder(tint.opacity(0.1), lineWidth: 1)
            )
    }

    // MARK: Actions

    func openEditor() {
        syncDraftFromInternal()
        withAnimation(.snappy(duration: 0.25)) { isEditingTime = true }
    }
    func cancelEditing() {
        applySyncedAlarm()
        withAnimation(.snappy(duration: 0.25)) { isEditingTime = false }
    }
    func deleteAlarm() {
        sensorManager.stopActiveAlarmFromWatch()
        applySyncedAlarm()
        withAnimation(.snappy(duration: 0.25)) { isEditingTime = false }
    }
    func saveAlarm() {
        syncInternalFromDraft()
        updateWakeTime()
        sensorManager.setNextAlarm(wakeTime: wakeTime)
        withAnimation(.snappy(duration: 0.25)) { isEditingTime = false }
    }

    // MARK: 12h ↔ 24h Bridge

    func syncInternalFromDraft() {
        let h12      = ((draftHour % 12) + 12) % 12
        internalHour   = draftPeriod.hourOffset + h12
        internalMinute = draftMinute
    }
    func syncDraftFromInternal() {
        draftHour   = internalHour % 12
        draftMinute = internalMinute
        draftPeriod = internalHour >= 12 ? .pm : .am
    }

    func applySyncedAlarm() {
        guard let alarmDate = sensorManager.nextAlarmDate else {
            if sensorManager.weeklyAlarmSyncState != .saving {
                withAnimation(.snappy(duration: 0.18)) { isEditingTime = false }
            }
            return
        }
        let cal = Calendar.autoupdatingCurrent
        let h = cal.component(.hour,   from: alarmDate)
        let m = cal.component(.minute, from: alarmDate)
        guard h != internalHour || m != internalMinute else {
            if sensorManager.weeklyAlarmSyncState != .saving {
                withAnimation(.snappy(duration: 0.18)) { isEditingTime = false }
            }
            return
        }
        isApplyingSync = true
        withAnimation(.snappy(duration: 0.22)) {
            wakeTime      = Self.todayDate(hour: h, minute: m)
            internalHour  = h
            internalMinute = m
        }
        syncDraftFromInternal()
        DispatchQueue.main.async { isApplyingSync = false }
        if sensorManager.weeklyAlarmSyncState != .saving {
            withAnimation(.snappy(duration: 0.18)) { isEditingTime = false }
        }
    }

    func updateWakeTime() {
        wakeTime = Self.todayDate(hour: internalHour, minute: internalMinute)
    }

    static func todayDate(hour: Int, minute: Int) -> Date {
        var c = Calendar.autoupdatingCurrent.dateComponents([.year, .month, .day], from: Date())
        c.hour = hour; c.minute = minute; c.second = 0
        return Calendar.autoupdatingCurrent.date(from: c) ?? Date()
    }
    static func defaultWakeTime() -> Date { todayDate(hour: 7, minute: 0) }
}
