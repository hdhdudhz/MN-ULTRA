import SwiftUI
import UIKit

struct LibraryView: View {
    @State private var usernames: [String] = []
    @State private var length = 4
    @State private var amount = 30
    @State private var copied = ""

    private let chars = Array("abcdefghijklmnopqrstuvwxyz0123456789_.")

    private func generate() {
        var results = Set<String>()

        while results.count < amount {
            let name = String((0..<length).map { _ in
                chars.randomElement()!
            })

            if !name.hasSuffix(".") {
                results.insert(name)
            }
        }

        usernames = Array(results).sorted()
    }

    var body: some View {
        ZStack {
            Color(red: 0.035, green: 0.025, blue: 0.07)
                .ignoresSafeArea()

            VStack(spacing: 20) {
                VStack(spacing: 8) {
                    Text("MN HUNTER")
                        .font(.system(size: 34, weight: .black))
                        .foregroundStyle(.purple)

                    Text("TIKTOK USERNAME GENERATOR")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundStyle(.white.opacity(0.5))
                }
                .padding(.top, 25)

                VStack(alignment: .leading, spacing: 15) {
                    Text("إعدادات الصيد")
                        .foregroundStyle(.white)
                        .font(.headline)

                    HStack {
                        Text("طول اليوزر")
                        Spacer()
                        Picker("الطول", selection: $length) {
                            ForEach(3...5, id: \.self) {
                                Text("\($0) أحرف").tag($0)
                            }
                        }
                        .tint(.purple)
                    }
                    .foregroundStyle(.white)

                    HStack {
                        Text("عدد اليوزرات")
                        Spacer()
                        Picker("العدد", selection: $amount) {
                            ForEach([10, 30, 50, 100], id: \.self) {
                                Text("\($0)").tag($0)
                            }
                        }
                        .tint(.purple)
                    }
                    .foregroundStyle(.white)

                    Button(action: generate) {
                        HStack {
                            Image(systemName: "bolt.fill")
                            Text("ابدأ التوليد")
                        }
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [.purple, .indigo],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 15))
                    }
                }
                .padding()
                .background(.white.opacity(0.06))
                .clipShape(RoundedRectangle(cornerRadius: 20))

                HStack {
                    Text("النتائج")
                        .font(.headline)
                        .foregroundStyle(.white)

                    Spacer()

                    Text("\(usernames.count) USERNAMES")
                        .font(.caption)
                        .foregroundStyle(.purple)
                }

                ScrollView {
                    LazyVStack(spacing: 10) {
                        ForEach(usernames, id: \.self) { name in
                            HStack {
                                Text("@\(name)")
                                    .font(.system(.body, design: .monospaced))
                                    .foregroundStyle(.white)

                                Spacer()

                                Button {
                                    UIPasteboard.general.string = name
                                    copied = name
                                } label: {
                                    Image(systemName:
                                        copied == name
                                        ? "checkmark.circle.fill"
                                        : "doc.on.doc"
                                    )
                                    .foregroundStyle(.purple)
                                    .font(.title3)
                                }
                            }
                            .padding()
                            .background(.white.opacity(0.07))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                    }
                }

                Text("التوليد لا يؤكد توفر اليوزر. تحقق من توفره يدوياً في TikTok.")
                    .font(.system(size: 10))
                    .foregroundStyle(.white.opacity(0.45))
                    .multilineTextAlignment(.center)
            }
            .padding(.horizontal)
        }
        .preferredColorScheme(.dark)
    }
}
