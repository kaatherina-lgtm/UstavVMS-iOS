
import SwiftUI

struct ConsultationView: View {
    @State private var expandedTopics: Set<UUID> = []
    @State private var searchText = ""

    private var topics: [StudyTopic] {
        ConsultationData.consultation2.filter {
            searchText.isEmpty ||
            $0.title.localizedCaseInsensitiveContains(searchText) ||
            $0.text.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Theme.cream.ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        header

                        HStack {
                            Image(systemName: "magnifyingglass")
                            TextField("Найти определение...", text: $searchText)
                        }
                        .padding(14)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 13))

                        HStack {
                            Text("УЧЕБНЫЕ МАТЕРИАЛЫ")
                                .font(.system(size: 10, weight: .bold))
                                .tracking(1.5)

                            Spacer()

                            Text("\(topics.count) ТЕМ")
                                .font(.system(size: 10, weight: .bold))
                                .foregroundStyle(Theme.red)
                        }

                        ForEach(Array(topics.enumerated()), id: \.element.id) { index, topic in
                            topicCard(topic, number: index + 1)
                        }

                        Text("Материал для подготовки по Уставу Профсоюза")
                            .font(.system(size: 11))
                            .foregroundStyle(Theme.muted)
                            .frame(maxWidth: .infinity)
                            .padding(.top, 12)
                    }
                    .padding(18)
                }
            }
            .navigationTitle("Консультация 2")
            .navigationBarTitleDisplayMode(.inline)
        }
        .tint(Theme.red)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("УЧЕБНЫЙ РАЗДЕЛ · № 02")
                .font(.system(size: 10, weight: .bold))
                .tracking(2)
                .foregroundStyle(Theme.cream.opacity(0.7))

            Text("Консультация 2")
                .font(.system(size: 29, weight: .bold, design: .serif))
                .foregroundStyle(Theme.cream)

            Rectangle()
                .fill(Theme.cherry)
                .frame(width: 55, height: 3)

            Text("Изучай определения, раскрывай карточки и запоминай формулировки.")
                .font(.system(size: 13))
                .foregroundStyle(Theme.cream.opacity(0.9))
        }
        .padding(22)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.wine)
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }

    private func topicCard(_ topic: StudyTopic, number: Int) -> some View {
        let isExpanded = expandedTopics.contains(topic.id)

        return VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text(String(format: "%02d", number))
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(Theme.red)
                    .padding(9)
                    .background(Theme.rose)
                    .clipShape(RoundedRectangle(cornerRadius: 8))

                Spacer()

                Text("СТР. \(topic.sourcePage)")
                    .font(.system(size: 9, weight: .bold))
                    .tracking(1)
                    .foregroundStyle(Theme.muted)

                Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                    .foregroundStyle(Theme.red)
            }

            Text(topic.title)
                .font(.system(size: 19, weight: .bold, design: .serif))
                .foregroundStyle(Theme.wine)

            if isExpanded {
                Rectangle()
                    .fill(Theme.line)
                    .frame(height: 1)

                Text(topic.text)
                    .font(.system(size: 15))
                    .lineSpacing(6)
                    .foregroundStyle(Theme.dark)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Button {
                withAnimation(.easeInOut(duration: 0.25)) {
                    if isExpanded {
                        expandedTopics.remove(topic.id)
                    } else {
                        expandedTopics.insert(topic.id)
                    }
                }
            } label: {
                HStack {
                    Text(isExpanded ? "СВЕРНУТЬ" : "ЧИТАТЬ ОПРЕДЕЛЕНИЕ")
                    Spacer()
                    Image(systemName: "arrow.right")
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
                .stroke(Theme.red.opacity(0.18), lineWidth: 1)
        }
    }
}
