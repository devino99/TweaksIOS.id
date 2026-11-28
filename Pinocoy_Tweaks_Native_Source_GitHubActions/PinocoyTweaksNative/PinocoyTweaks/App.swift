import SwiftUI

@main
struct PinocoyTweaksApp: App {
    var body: some Scene {
        WindowGroup { MainView() }
    }
}

struct MainView: View {
    @State private var tab = 0
    var body: some View {
        TabView(selection: $tab) {
            DashboardView().tabItem { Label("Beranda", systemImage: "square.grid.2x2.fill") }.tag(0)
            TweaksView().tabItem { Label("Pengaturan", systemImage: "slider.horizontal.3") }.tag(1)
            BackupView().tabItem { Label("Cadangan", systemImage: "arrow.clockwise.icloud") }.tag(2)
        }
        .tint(Color.cyan)
        .preferredColorScheme(.dark)
    }
}

struct GlassCard<Content: View>: View {
    @ViewBuilder var content: Content
    var body: some View {
        content.padding(16)
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 24).stroke(.white.opacity(0.12), lineWidth: 1))
    }
}

struct DashboardView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                BackgroundView()
                ScrollView {
                    VStack(alignment: .leading, spacing: 18) {
                        HStack {
                            Label("PINOCOY", systemImage: "sparkles").font(.headline.weight(.black))
                            Spacer()
                            Text("VERSI 1.0").font(.caption2).padding(8).background(.white.opacity(0.08), in: Capsule())
                        }
                        GlassCard {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("INFORMASI PERANGKAT").font(.caption2.weight(.bold)).foregroundStyle(.cyan)
                                Text("iPhone 14").font(.largeTitle.bold())
                                Text("Pinocoy Tweaks • Aplikasi iOS").foregroundStyle(.secondary)
                                Label("Antarmuka siap digunakan", systemImage: "checkmark.circle.fill").foregroundStyle(.green).font(.caption)
                            }.frame(maxWidth: .infinity, alignment: .leading)
                        }
                        GlassCard {
                            VStack(alignment: .leading, spacing: 10) {
                                Text("PULAU DINAMIS").font(.caption.weight(.bold)).foregroundStyle(.cyan)
                                HStack {
                                    Spacer()
                                    HStack(spacing: 12) {
                                        Circle().fill(.blue.opacity(0.6)).frame(width: 8, height: 8)
                                        Text("Pinocoy siap").font(.caption)
                                        Image(systemName: "waveform").foregroundStyle(.cyan)
                                    }
                                    .padding(.horizontal, 18).frame(height: 42)
                                    .background(.black, in: Capsule())
                                    .overlay(Capsule().stroke(.white.opacity(0.12)))
                                    Spacer()
                                }
                                Text("Pratinjau ini hanya tampil di dalam aplikasi. iPhone 14 tidak memiliki perangkat keras Pulau Dinamis.")
                                    .font(.caption2).foregroundStyle(.secondary)
                            }
                        }
                        GlassCard {
                            Label("Status fitur sistem", systemImage: "info.circle").font(.headline)
                            Text("Aplikasi ini belum mengubah data identitas perangkat atau fitur sistem. Menu yang memerlukan akses khusus ditandai sebagai belum tersedia.")
                                .font(.caption).foregroundStyle(.secondary).padding(.top, 6)
                        }
                    }.padding()
                }
            }
            .navigationTitle("Pinocoy Tweaks")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct TweaksView: View {
    @State private var islandPreview = true
    @State private var aod = false
    @State private var bootSound = false
    @State private var appleAI = false
    @State private var spoof = false
    var body: some View {
        NavigationStack {
            ZStack {
                BackgroundView()
                List {
                    Section("Tampilan") {
                        Toggle("Pratinjau Pulau Dinamis", isOn: $islandPreview)
                        Toggle("Layar selalu menyala (simulasi)", isOn: $aod)
                        Toggle("Suara saat dinyalakan (simulasi)", isOn: $bootSound)
                    }
                    Section("Identitas dan kemampuan") {
                        Toggle("Penyamaran identitas (nonaktif)", isOn: $spoof).disabled(true)
                        Toggle("Kecerdasan buatan Apple (pemeriksaan saja)", isOn: $appleAI).disabled(true)
                    }
                    Section {
                        Label("Pengaturan di atas hanya mengubah pratinjau lokal. Aplikasi biasa tidak memiliki izin untuk mengubah MobileGestalt atau menambahkan perangkat keras yang tidak ada.", systemImage: "exclamationmark.shield")
                            .font(.footnote).foregroundStyle(.secondary)
                    }
                }
                .scrollContentBackground(.hidden)
            }.navigationTitle("Pengaturan")
        }
    }
}

struct BackupView: View {
    @State private var message = "Belum ada cadangan."
    var body: some View {
        NavigationStack {
            ZStack {
                BackgroundView()
                VStack(spacing: 16) {
                    GlassCard {
                        VStack(alignment: .leading, spacing: 10) {
                            Label("Cadangan konfigurasi aplikasi", systemImage: "externaldrive.badge.icloud").font(.headline)
                            Text("Versi awal hanya menyimpan pilihan tampilan lokal. Tidak mencadangkan atau memodifikasi berkas sistem iOS.")
                                .font(.caption).foregroundStyle(.secondary)
                            Button("Buat cadangan lokal") {
                                let data = ["version":"1.0.0","created":ISO8601DateFormatter().string(from:Date())]
                                if let encoded = try? JSONSerialization.data(withJSONObject:data, options:.prettyPrinted) {
                                    let url = FileManager.default.urls(for:.documentDirectory,in:.userDomainMask)[0].appendingPathComponent("PinocoyBackup.json")
                                    try? encoded.write(to:url)
                                    message = "Cadangan tersimpan di dalam aplikasi."
                                }
                            }.buttonStyle(.borderedProminent)
                            Text(message).font(.caption).foregroundStyle(.green)
                        }.frame(maxWidth:.infinity,alignment:.leading)
                    }
                    Spacer()
                }.padding()
            }.navigationTitle("Cadangan")
        }
    }
}

struct BackgroundView: View {
    var body: some View {
        LinearGradient(colors:[Color(red:0.025,green:0.045,blue:0.10),Color(red:0.10,green:0.13,blue:0.25),Color(red:0.16,green:0.08,blue:0.25)], startPoint:.topLeading,endPoint:.bottomTrailing)
            .ignoresSafeArea()
    }
}
