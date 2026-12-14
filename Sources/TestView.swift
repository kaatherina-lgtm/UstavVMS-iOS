
import SwiftUI

struct QuizItem: Identifiable {
    let id = UUID()
    let question: String
    let answer: String
    let options: [String]
    let explanation: String
}

struct TestView: View {
    private let questions: [QuizItem] = [
        QuizItem(
            question: "Как называется заседание комитета территориальной организации Профсоюза?",
            answer: "Пленум",
            options: ["Пленум", "Конференция", "Съезд", "Собрание"],
            explanation: "Пленум — заседание комитета территориальной организации Профсоюза, Центрального комитета Профсоюза."
        ),
        QuizItem(
            question: "Какая комиссия проверяет полномочия делегатов Съезда?",
            answer: "Мандатная",
            options: ["Мандатная", "Ревизионная", "Координационная", "Избирательная"],
            explanation: "Мандатная комиссия проверяет полномочия делегатов."
        ),
        QuizItem(
            question: "Какой орган контролирует финансово-хозяйственную деятельность организации Профсоюза?",
            answer: "Контрольно-ревизионная комиссия",
            options: ["Контрольно-ревизионная комиссия", "Мандатная комиссия", "Координационный совет", "Пленум"],
            explanation: "Контрольно-ревизионная комиссия осуществляет финансово-хозяйственный контроль."
        ),
        QuizItem(
            question: "Как называется дорожная территориальная организация Профсоюза?",
            answer: "Дорпрофжел",
            options: ["Дорпрофжел", "Терпрофжел", "ОППО", "РОСПРОФЖЕЛ"],
            explanation: "Дорпрофжел — дорожная территориальная организация."
        ),
        QuizItem(
            question: "Как расшифровывается ОППО?",
            answer: "Объединённая первичная профсоюзная организация",
            options: [
                "Объединённая первичная профсоюзная организация",
                "Общая первичная профсоюзная организация",
                "Организационная первичная профсоюзная организация",
                "Объединённая производственная профсоюзная организация"
            ],
            explanation: "ОППО — объединённая первичная профсоюзная организация."
        ),
        QuizItem(
            question: "Как называется орган, координирующий действия первичных профсоюзных организаций?",
            answer: "Координационный совет",
            options: ["Координационный совет", "Мандатная комиссия", "Пленум", "Контрольно-ревизионная комиссия"],
            explanation: "Координационный совет председателей организаций Профсоюза."
        ),
        QuizItem(
            question: "Кто вместе с председателем цеховой организации является профсоюзным представителем?",
            answer: "Профгрупорг",
            options: ["Профгрупорг", "Делегат", "Ректор", "Работодатель"],
            explanation: "Председатель цеховой профсоюзной организации и профгрупорг являются представителями соответствующего подразделения."
        ),
        QuizItem(
            question: "Как называется комиссия, создаваемая Профсоюзом для контроля финансово-хозяйственной деятельности его органов?",
            answer: "Центральная контрольно-ревизионная комиссия",
            options: [
                "Центральная контрольно-ревизионная комиссия",
                "Мандатная комиссия",
                "Координационный совет",
                "Первичная комиссия"
            ],
            explanation: "Центральная контрольно-ревизионная комиссия."
        )
    ]

    @State private var current = 0
    @State private var mistakes = 0
    @State private var correctCount = 0
    @State private var selectedAnswer: String? = nil
    @State private var finished = false

    private var question: QuizItem {
        questions[current]
    }

    var body: some View {
        ZStack {
            Theme.cream.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    header

                    if finished {
                        resultScreen
                    } else {
                        quizScreen
                    }
                }
                .padding(18)
            }
        }
        .navigationTitle("Тестирование")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("ПРОВЕРКА ЗНАНИЙ")
                .font(.system(size: 10, weight: .bold))
                .tracking(2)
                .foregroundStyle(Theme.cream.opacity(0.7))

            Text("Тестирование")
                .font(.system(size: 29, weight: .bold, design: .serif))
                .foregroundStyle(Theme.cream)

            HStack {
                Text("ВОПРОСЫ ПО УСТАВУ")
                Spacer()
                Text("\(questions.count) ВОПРОСОВ")
            }
            .font(.system(size: 9, weight: .bold))
            .foregroundStyle(Theme.cream.opacity(0.8))
        }
        .padding(21)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.wine)
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }

    private var quizScreen: some View {
        VStack(alignment: .leading, spacing: 17) {
            HStack {
                Text("ВОПРОС \(current + 1) / \(questions.count)")
                Spacer()
                Text("ОШИБКИ: \(mistakes)")
                    .foregroundStyle(Theme.red)
            }
            .font(.system(size: 10, weight: .bold))
            .tracking(1)

            ProgressView(
                value: Double(current + 1),
                total: Double(questions.count)
            )
            .tint(Theme.red)

            Text(question.question)
                .font(.system(size: 21, weight: .bold, design: .serif))
                .foregroundStyle(Theme.wine)
                .padding(19)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.white)
                .clipShape(RoundedRectangle(cornerRadius: 15))

            Text("ВЫБЕРИ ПРАВИЛЬНЫЙ ОТВЕТ")
                .font(.system(size: 10, weight: .bold))
                .tracking(1)
                .foregroundStyle(Theme.muted)

            ForEach(question.options, id: \.self) { option in
                Button {
                    select(option)
                } label: {
                    HStack {
                        Text(option)
                            .multilineTextAlignment(.leading)
                        Spacer()

                        if selectedAnswer == option {
                            Image(systemName:
                                option == question.answer
                                ? "checkmark.circle.fill"
                                : "xmark.circle.fill"
                            )
                        }
                    }
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(optionColor(option))
                    .padding(15)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(optionBackground(option))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .overlay {
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Theme.line.opacity(0.6), lineWidth: 1)
                    }
                }
                .disabled(selectedAnswer != nil)
            }

            if let selectedAnswer {
                feedback
            }
        }
    }

    private var feedback: some View {
        VStack(spacing: 12) {
            if selectedAnswer == question.answer {
                Text("✓")
                    .font(.system(size: 35, weight: .bold))
                    .foregroundStyle(.green)

                Text("ПРАВИЛЬНО!")
                    .font(.headline)
                    .foregroundStyle(Theme.wine)
            } else {
                Text("😾")
                    .font(.system(size: 65))

                Text("НЕПРАВИЛЬНО!")
                    .font(.headline)
                    .foregroundStyle(Theme.red)

                Text("Правильный ответ: \(question.answer)")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundStyle(Theme.wine)
            }

            Text(question.explanation)
                .font(.system(size: 12))
                .foregroundStyle(Theme.muted)
                .multilineTextAlignment(.center)

            Button(current == questions.count - 1 ? "ЗАВЕРШИТЬ ТЕСТ" : "СЛЕДУЮЩИЙ ВОПРОС") {
                nextQuestion()
            }
            .font(.system(size: 11, weight: .bold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(15)
            .background(Theme.wine)
            .clipShape(RoundedRectangle(cornerRadius: 11))
        }
        .padding(17)
        .frame(maxWidth: .infinity)
        .background(Theme.rose.opacity(0.6))
        .clipShape(RoundedRectangle(cornerRadius: 15))
    }

    private var resultScreen: some View {
        VStack(spacing: 18) {
            Text(mistakes > 2 ? "😾" : "✦")
                .font(.system(size: 65))

            Text("ТЕСТ ЗАВЕРШЁН")
                .font(.system(size: 12, weight: .bold))
                .tracking(2)
                .foregroundStyle(Theme.muted)

            Text("\(correctCount) / \(questions.count)")
                .font(.system(size: 43, weight: .bold, design: .serif))
                .foregroundStyle(Theme.wine)

            Text("Правильных ответов")
                .font(.system(size: 13))
                .foregroundStyle(Theme.muted)

            Text("Ошибок: \(mistakes)")
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(Theme.red)

            if mistakes > 2 {
                VStack(spacing: 9) {
                    Text("ПОЗОРНИК!!")
                        .font(.system(size: 25, weight: .black, design: .serif))

                    Text("УЧИ УСТАВ ПРОФСОЮЗА!")
                        .font(.system(size: 13, weight: .heavy))

                    Text("✦ ПЕЧАТЬ УЧЕБНОЙ КОМИССИИ ✦")
                        .font(.system(size: 9, weight: .bold))
                }
                .foregroundStyle(Theme.red)
                .padding(18)
                .frame(maxWidth: .infinity)
                .overlay {
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Theme.red, lineWidth: 3)
                }
                .rotationEffect(.degrees(-2))
            } else {
                Text("ХОРОШАЯ РАБОТА!")
                    .font(.system(size: 18, weight: .bold, design: .serif))
                    .foregroundStyle(Theme.wine)
            }

            Button("ПРОЙТИ ЕЩЁ РАЗ") {
                restart()
            }
            .font(.system(size: 12, weight: .bold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(16)
            .background(Theme.wine)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .padding(20)
        .frame(maxWidth: .infinity)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }

    private func select(_ option: String) {
        selectedAnswer = option

        if option == question.answer {
            correctCount += 1
        } else {
            mistakes += 1
        }
    }

    private func nextQuestion() {
        selectedAnswer = nil

        if current + 1 < questions.count {
            current += 1
        } else {
            finished = true
        }
    }

    private func restart() {
        current = 0
        mistakes = 0
        correctCount = 0
        selectedAnswer = nil
        finished = false
    }

    private func optionColor(_ option: String) -> Color {
        guard let selectedAnswer else {
            return Theme.wine
        }

        if option == question.answer {
            return .green
        }

        if option == selectedAnswer {
            return Theme.red
        }

        return Theme.wine
    }

    private func optionBackground(_ option: String) -> Color {
        guard let selectedAnswer else {
            return .white
        }

        if option == question.answer {
            return Color.green.opacity(0.12)
        }

        if option == selectedAnswer {
            return Color.red.opacity(0.12)
        }

        return .white
    }
}
