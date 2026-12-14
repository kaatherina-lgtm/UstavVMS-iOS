import SwiftUI

struct WordQuestion: Identifiable {
    let id = UUID()
    let question: String
    let answer: String
    let explanation: String
}

struct WordPracticeView: View {
    @State private var answer = ""
    @State private var checked = false
    @State private var correct = false
    @State private var mistakes = 0

    private let questions = [
        WordQuestion(
            question: "Как называется заседание комитета территориальной организации Профсоюза?",
            answer: "пленум",
            explanation: "Пленум — заседание комитета."
        )
    ]

    var body: some View {
        ZStack {
            Theme.cream.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    HStack {
                        Text("ПРАКТИКА")
                            .font(.system(size: 10, weight: .bold))
                            .tracking(2)
                            .foregroundStyle(Theme.red)
                        Spacer()
                        Text("ОДНО СЛОВО")
                            .font(.system(size: 9, weight: .bold))
                            .foregroundStyle(Theme.wine)
                            .padding(9)
                            .background(Theme.rose)
                            .clipShape(Capsule())
                    }

                    Text("Вставить слово")
                        .font(.system(size: 31, weight: .bold, design: .serif))
                        .foregroundStyle(Theme.wine)

                    Text("Вспомни нужное понятие и впиши только одно слово.")
                        .font(.system(size: 13))
                        .foregroundStyle(Theme.muted)

                    HStack {
                        Text("ВОПРОС 01")
                            .font(.system(size: 10, weight: .bold))
                            .tracking(1)
                        Spacer()
                        Text("Ошибки: \(mistakes)")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundStyle(Theme.red)
                    }
                    .padding(.top, 12)

                    Text(questions[0].question)
                        .font(.system(size: 20, weight: .semibold, design: .serif))
                        .foregroundStyle(Theme.wine)
                        .padding(20)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .overlay {
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Theme.red.opacity(0.25), lineWidth: 1)
                        }

                    VStack(alignment: .leading, spacing: 9) {
                        Text("ТВОЙ ОТВЕТ")
                            .font(.system(size: 10, weight: .bold))
                            .tracking(1)
                            .foregroundStyle(Theme.muted)

                        TextField("Одно слово...", text: $answer)
                            .font(.system(size: 17, weight: .medium))
                            .padding(16)
                            .background(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .overlay {
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Theme.line, lineWidth: 1)
                            }
                            .autocorrectionDisabled()
                            .textInputAutocapitalization(.never)
                            .disabled(checked)
                    }

                    Button {
                        checkAnswer()
                    } label: {
                        Text("ПРОВЕРИТЬ ОТВЕТ")
                            .font(.system(size: 12, weight: .bold))
                            .tracking(1)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(17)
                            .background(Theme.red)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .disabled(checked || answer.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    .opacity(checked ? 0.5 : 1)

                    if checked {
                        resultView
                    }

                    Button("СБРОСИТЬ ЗАДАНИЕ") {
                        answer = ""
                        checked = false
                        correct = false
                    }
                    .font(.system(size: 10, weight: .bold))
                    .foregroundStyle(Theme.muted)
                    .frame(maxWidth: .infinity)
                }
                .padding(20)
            }
        }
        .navigationTitle("Вставить слово")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var resultView: some View {
        VStack(spacing: 12) {
            if correct {
                Text("✓")
                    .font(.system(size: 35, weight: .bold))
                    .foregroundStyle(.green)
                Text("ПРАВИЛЬНО!")
                    .font(.system(size: 17, weight: .bold))
                    .foregroundStyle(Theme.wine)
            } else {
                Text("😾")
                    .font(.system(size: 65))
                Text("КОТ НЕДОВОЛЕН!")
                    .font(.system(size: 16, weight: .heavy))
                    .foregroundStyle(Theme.red)
                Text("Правильный ответ: \(questions[0].answer)")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(Theme.wine)
            }

            Text(questions[0].explanation)
                .font(.system(size: 12))
                .foregroundStyle(Theme.muted)

            Button("ПОПРОБОВАТЬ ЕЩЁ") {
                answer = ""
                checked = false
                correct = false
            }
            .font(.system(size: 11, weight: .bold))
            .foregroundStyle(.white)
            .padding(13)
            .frame(maxWidth: .infinity)
            .background(Theme.wine)
            .clipShape(RoundedRectangle(cornerRadius: 10))
        }
        .frame(maxWidth: .infinity)
        .padding(18)
        .background(correct ? Color.green.opacity(0.09) : Color.red.opacity(0.07))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private func checkAnswer() {
        let value = answer.trimmingCharacters(in: .whitespacesAndNewlines)
        let isSingleWord = !value.isEmpty &&
            !value.contains(where: { $0.isWhitespace })

        guard isSingleWord else { return }

        correct = value.compare(
            questions[0].answer,
            options: [.caseInsensitive]
        ) == .orderedSame

        if !correct {
            mistakes += 1
        }

        checked = true
    }
}
