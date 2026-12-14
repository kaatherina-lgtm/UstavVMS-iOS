
import SwiftUI

struct Consultation1View: View {
    @State private var expanded: Set<UUID> = []
    @State private var search = ""

    private var topics: [StudyTopic] {
        Consultation1Data.topics.filter {
            search.isEmpty ||
            $0.title.localizedCaseInsensitiveContains(search) ||
            $0.text.localizedCaseInsensitiveContains(search)
        }
    }

    var body: some View {
        ZStack {
            Theme.cream.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 19) {

                    VStack(alignment: .leading, spacing: 12) {
                        Text("УЧЕБНЫЙ РАЗДЕЛ · № 01")
                            .font(.system(size: 10, weight: .bold))
                            .tracking(2)
                            .foregroundStyle(Theme.cream.opacity(0.7))

                        Text("Консультация 1")
                            .font(.system(size: 30, weight: .bold, design: .serif))
                            .foregroundStyle(Theme.cream)

                        Rectangle()
                            .fill(Theme.cherry)
                            .frame(width: 60, height: 3)

                        Text("Основные положения и определения Устава Профсоюза.")
                            .font(.system(size: 13))
                            .foregroundStyle(Theme.cream)
                    }
                    .padding(22)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Theme.wine)
                    .clipShape(RoundedRectangle(cornerRadius: 20))

                    HStack {
                        Image(systemName: "magnifyingglass")
                        TextField("Поиск по материалу...", text: $search)
                    }
                    .padding(14)
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                    HStack {
                        Text("ОПРЕДЕЛЕНИЯ")
                            .font(.system(size: 11, weight: .bold))
                            .tracking(1.5)
                        Spacer()
                        Text("\(topics.count) ТЕМ")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundStyle(Theme.red)
                    }

                    ForEach(Array(topics.enumerated()), id: \.element.id) { index, topic in
                        let opened = expanded.contains(topic.id)

                        VStack(alignment: .leading, spacing: 13) {
                            HStack {
                                Text(String(format: "%02d", index + 1))
                                    .font(.headline)
                                    .foregroundStyle(Theme.red)

                                Spacer()

                                Text("СТР. \(topic.sourcePage)")
                                    .font(.system(size: 9, weight: .bold))
                                    .foregroundStyle(Theme.muted)
                            }

                            Text(topic.title)
                                .font(.system(size: 19, weight: .bold, design: .serif))
                                .foregroundStyle(Theme.wine)

                            if opened {
                                Divider()
                                    .overlay(Theme.line)

                                Text(topic.text)
                                    .font(.system(size: 15))
                                    .lineSpacing(6)
                                    .foregroundStyle(Theme.dark)
                                    .fixedSize(horizontal: false, vertical: true)
                            }

                            Button {
                                withAnimation(.easeInOut(duration: 0.25)) {
                                    if opened {
                                        expanded.remove(topic.id)
                                    } else {
                                        expanded.insert(topic.id)
                                    }
                                }
                            } label: {
                                HStack {
                                    Text(opened ? "СВЕРНУТЬ" : "ЧИТАТЬ ОПРЕДЕЛЕНИЕ")
                                    Spacer()
                                    Image(systemName: opened ? "chevron.up" : "arrow.right")
                                }
                                .font(.system(size: 10, weight: .bold))
                                .tracking(1)
                                .foregroundStyle(Theme.red)
                            }
                        }
                        .padding(17)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 15))
                        .overlay {
                            RoundedRectangle(cornerRadius: 15)
                                .stroke(Theme.red.opacity(0.2), lineWidth: 1)
                        }
                    }

                    Text("УСТАВ ПРОФСОЮЗА · КОНСУЛЬТАЦИЯ 1")
                        .font(.system(size: 9, weight: .bold))
                        .tracking(1)
                        .foregroundStyle(Theme.muted)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 15)
                }
                .padding(17)
            }
        }
        .navigationTitle("Консультация 1")
        .navigationBarTitleDisplayMode(.inline)
    }
}
