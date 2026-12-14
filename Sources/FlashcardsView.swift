
import SwiftUI

struct FlashcardsView: View {
    private var cards: [StudyTopic] {
        Consultation1Data.topics + ConsultationData.consultation2
    }

    @State private var currentIndex = 0
    @State private var showAnswer = false
    @State private var known: Set<Int> = []
    @State private var repeatLater: Set<Int> = []

    private var currentCard: StudyTopic {
        cards[currentIndex]
    }

    var body: some View {
        ZStack {
            Theme.cream.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 22) {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("РЕЖИМ ЗАПОМИНАНИЯ")
                            .font(.system(size: 10, weight: .bold))
                            .tracking(2)
                            .foregroundStyle(Theme.cream.opacity(0.7))

                        Text("Заучивание")
                            .font(.system(size: 30, weight: .bold, design: .serif))
                            .foregroundStyle(Theme.cream)

                        Text("Запоминай определения шаг за шагом.")
                            .font(.system(size: 13))
                            .foregroundStyle(Theme.cream.opacity(0.9))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(22)
                    .background(Theme.wine)
                    .clipShape(RoundedRectangle(cornerRadius: 18))

                    VStack(spacing: 8) {
                        HStack {
                            Text("КАРТОЧКА \(currentIndex + 1) ИЗ \(cards.count)")
                            Spacer()
                            Text("ЗНАЮ: \(known.count)")
                        }
                        .font(.system(size: 10, weight: .bold))
                        .tracking(1)
                        .foregroundStyle(Theme.wine)

                        ProgressView(
                            value: Double(currentIndex + 1),
                            total: Double(cards.count)
                        )
                        .tint(Theme.red)
                    }

                    VStack(spacing: 22) {
                        Text(showAnswer ? "ОПРЕДЕЛЕНИЕ" : "ТЕРМИН")
                            .font(.system(size: 10, weight: .bold))
                            .tracking(2)
                            .foregroundStyle(Theme.red)

                        Text(showAnswer ? currentCard.text : currentCard.title)
                            .font(.system(
                                size: showAnswer ? 17 : 25,
                                weight: .bold,
                                design: .serif
                            ))
                            .foregroundStyle(Theme.wine)
                            .multilineTextAlignment(.center)
                            .lineSpacing(6)
                            .fixedSize(horizontal: false, vertical: true)
                            .frame(maxWidth: .infinity, minHeight: 180)

                        Button {
                            withAnimation(.easeInOut) {
                                showAnswer.toggle()
                            }
                        } label: {
                            Label(
                                showAnswer ? "СКРЫТЬ ОТВЕТ" : "ПОКАЗАТЬ ОТВЕТ",
                                systemImage: showAnswer ? "eye.slash" : "eye"
                            )
                            .font(.system(size: 11, weight: .bold))
                            .tracking(1)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(16)
                            .background(Theme.red)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                    }
                    .padding(22)
                    .frame(maxWidth: .infinity)
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 18))
                    .overlay {
                        RoundedRectangle(cornerRadius: 18)
                            .stroke(Theme.line, lineWidth: 1)
                    }

                    if showAnswer {
                        VStack(spacing: 12) {
                            Text("НАСколько ХОРОШО ЗАПОМНИЛА?")
                                .font(.system(size: 10, weight: .bold))
                                .tracking(1)
                                .foregroundStyle(Theme.muted)

                            HStack(spacing: 10) {
                                Button {
                                    repeatLater.insert(currentIndex)
                                    known.remove(currentIndex)
                                    nextCard()
                                } label: {
                                    Label("Повторить", systemImage: "arrow.counterclockwise")
                                        .font(.system(size: 11, weight: .bold))
                                        .foregroundStyle(Theme.red)
                                        .frame(maxWidth: .infinity)
                                        .padding(14)
                                        .background(Theme.rose)
                                        .clipShape(RoundedRectangle(cornerRadius: 11))
                                }

                                Button {
                                    known.insert(currentIndex)
                                    repeatLater.remove(currentIndex)
                                    nextCard()
                                } label: {
                                    Label("Знаю", systemImage: "checkmark")
                                        .font(.system(size: 11, weight: .bold))
                                        .foregroundStyle(.white)
                                        .frame(maxWidth: .infinity)
                                        .padding(14)
                                        .background(Theme.wine)
                                        .clipShape(RoundedRectangle(cornerRadius: 11))
                                }
                            }
                        }
                    }

                    HStack {
                        Button {
                            previousCard()
                        } label: {
                            Label("Назад", systemImage: "chevron.left")
                        }
                        .disabled(currentIndex == 0)

                        Spacer()

                        Button {
                            nextCard()
                        } label: {
                            Label("Далее", systemImage: "chevron.right")
                        }
                        .disabled(currentIndex == cards.count - 1)
                    }
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(Theme.red)

                    HStack {
                        Text("ВЫУЧЕНО: \(known.count)")
                        Spacer()
                        Text("НА ПОВТОРЕНИЕ: \(repeatLater.count)")
                    }
                    .font(.system(size: 10, weight: .bold))
                    .foregroundStyle(Theme.muted)
                    .padding(15)
                    .background(Theme.rose.opacity(0.6))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .padding(17)
            }
        }
        .navigationTitle("Заучивание")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func nextCard() {
        showAnswer = false

        if currentIndex < cards.count - 1 {
            currentIndex += 1
        } else {
            currentIndex = 0
        }
    }

    private func previousCard() {
        showAnswer = false

        if currentIndex > 0 {
            currentIndex -= 1
        }
    }
}
