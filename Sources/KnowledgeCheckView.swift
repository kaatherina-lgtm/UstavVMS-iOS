
import SwiftUI

struct KnowledgeCheckQuestion: Identifiable {
    let id = UUID()
    let text: String
    let options: [String]
    let answers: Set<String>
    let explanation: String
}

struct KnowledgeMatchPair: Identifiable {
    let id = UUID()
    let term: String
    let definition: String
}

enum KnowledgeCheckMode: String, CaseIterable, Identifiable {
    case consultation1 = "Консультация 1"
    case consultation2 = "Консультация 2"
    case mixed = "Смешанная проверка"
    case matching = "Сопоставление"

    var id: String { rawValue }
}

struct KnowledgeCheckView: View {
    @State private var mode: KnowledgeCheckMode = .consultation1
    @State private var questions: [KnowledgeCheckQuestion] = []
    @State private var current = 0
    @State private var selected = Set<String>()
    @State private var checked = false
    @State private var correct = 0
    @State private var mistakes = 0
    @State private var started = false
    @State private var finished = false

    @State private var matchingAnswers: [String: String] = [:]
    @State private var matchingOptions: [String] = []
    @State private var matchingChecked = false

    private let first: [KnowledgeCheckQuestion] = [
        .init(
            text: "Что означает аббревиатура ОППО?",
            options: [
                "Объединённая первичная профсоюзная организация",
                "Общая первичная производственная организация",
                "Основная профсоюзная организация",
                "Объединённая производственная организация"
            ],
            answers: ["Объединённая первичная профсоюзная организация"],
            explanation: "ОППО — объединённая первичная профсоюзная организация."
        ),
        .init(
            text: "Какие организации входят в структуру Профсоюза?",
            options: [
                "Первичные профсоюзные организации",
                "Объединённые первичные профсоюзные организации",
                "Территориальные организации Профсоюза",
                "Работодательские организации"
            ],
            answers: [
                "Первичные профсоюзные организации",
                "Объединённые первичные профсоюзные организации",
                "Территориальные организации Профсоюза"
            ],
            explanation: "Организации Профсоюза — первичные, объединённые первичные профсоюзные организации и территориальные организации."
        ),
        .init(
            text: "Кто определяет наименование территориальной организации и принципы формирования её структуры?",
            options: [
                "Председатель ППО",
                "Работодатель",
                "Центральный комитет Профсоюза",
                "Мандатная комиссия"
            ],
            answers: ["Центральный комитет Профсоюза"],
            explanation: "Это полномочие Центрального комитета Профсоюза."
        ),
        .init(
            text: "Какими могут быть территориальные организации?",
            options: [
                "Дорожными",
                "Межрегиональными",
                "Региональными",
                "Городскими"
            ],
            answers: [
                "Дорожными",
                "Межрегиональными",
                "Региональными"
            ],
            explanation: "Территориальные организации могут быть дорожными, межрегиональными и региональными."
        ),
        .init(
            text: "Что создаётся по решению комитета ППО?",
            options: [
                "Центральный комитет",
                "Цеховая организация и профсоюзная группа",
                "Дорпрофжел",
                "Мандатная комиссия"
            ],
            answers: ["Цеховая организация и профсоюзная группа"],
            explanation: "Цеховая организация и профсоюзная группа являются структурными подразделениями ППО."
        ),
        .init(
            text: "Какой символикой обладает Профсоюз?",
            options: [
                "Гимном и гербом",
                "Флагом и эмблемой",
                "Только гербом",
                "Флагом и гимном"
            ],
            answers: ["Флагом и эмблемой"],
            explanation: "Профсоюз обладает своей символикой: флагом и эмблемой."
        ),
        .init(
            text: "Какой возраст указан в изученном материале для вступления в Профсоюз?",
            options: [
                "16 лет",
                "18 лет",
                "14 лет",
                "21 год"
            ],
            answers: ["14 лет"],
            explanation: "В ранее изученном материале указан возраст 14 лет."
        ),
        .init(
            text: "В течение какого срока необходимо встать на профсоюзный учёт после поступления на работу или учёбу?",
            options: [
                "5 дней",
                "10 дней",
                "15 дней",
                "30 дней"
            ],
            answers: ["10 дней"],
            explanation: "В ранее изученном материале указан срок 10 дней."
        )
    ]

    private let matchingPairs: [KnowledgeMatchPair] = [
        .init(
            term: "Пленум",
            definition: "Заседание комитета территориальной организации или ЦК Профсоюза"
        ),
        .init(
            term: "Мандатная комиссия",
            definition: "Проверка полномочий делегатов"
        ),
        .init(
            term: "Контрольно-ревизионная комиссия",
            definition: "Контроль финансово-хозяйственной деятельности"
        ),
        .init(
            term: "Профсоюзное обслуживание",
            definition: "Реализация уставных полномочий вышестоящими организациями"
        ),
        .init(
            term: "Профсоюзная символика",
            definition: "Флаг и эмблема"
        )
    ]

    private var matchingScore: Int {
        matchingPairs.filter {
            matchingAnswers[$0.term] == $0.definition
        }.count
    }

    var body: some View {
        ZStack {
            Theme.cream.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    heading

                    if !started {
                        menuView
                    } else if finished {
                        resultView
                    } else if mode == .matching {
                        matchingView
                    } else {
                        questionView
                    }
                }
                .padding(18)
            }
        }
        .navigationTitle("Проверка знаний")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var heading: some View {
        VStack(alignment: .leading, spacing: 11) {
            Text("УЧЕБНЫЙ ЦЕНТР · РОСПРОФЖЕЛ")
                .font(.system(size: 10, weight: .bold))
                .tracking(2)
                .foregroundStyle(Theme.cream.opacity(0.7))

            Text("Проверка знаний")
                .font(.system(size: 29, weight: .bold, design: .serif))
                .foregroundStyle(Theme.cream)

            Text("Не просто угадывай — понимай Устав.")
                .font(.system(size: 13))
                .foregroundStyle(Theme.cream)
        }
        .padding(22)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            LinearGradient(
                colors: [Theme.cherry, Theme.dark],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }

    private var menuView: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("ВЫБЕРИ ФОРМАТ")
                .font(.system(size: 11, weight: .bold))
                .tracking(1.5)
                .foregroundStyle(Theme.muted)

            ForEach(KnowledgeCheckMode.allCases) { item in
                Button {
                    begin(item)
                } label: {
                    HStack(spacing: 13) {
                        Image(systemName: icon(for: item))
                            .font(.system(size: 23))
                            .foregroundStyle(Theme.red)
                            .frame(width: 38)

                        VStack(alignment: .leading, spacing: 5) {
                            Text(item.rawValue)
                                .font(.system(size: 16, weight: .bold, design: .serif))
                                .foregroundStyle(Theme.wine)

                            Text(description(for: item))
                                .font(.system(size: 11))
                                .foregroundStyle(Theme.muted)
                        }

                        Spacer()

                        Image(systemName: "chevron.right")
                            .foregroundStyle(Theme.red)
                    }
                    .padding(17)
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var questionView: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack {
                Text(mode.rawValue.uppercased())
                    .font(.system(size: 10, weight: .bold))
                    .tracking(1)

                Spacer()

                Text("\(current + 1) / \(questions.count)")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(Theme.red)
            }

            ProgressView(
                value: Double(current + 1),
                total: Double(questions.count)
            )
            .tint(Theme.red)

            Text(questions[current].text)
                .font(.system(size: 20, weight: .bold, design: .serif))
                .foregroundStyle(Theme.wine)
                .padding(18)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.white)
                .clipShape(RoundedRectangle(cornerRadius: 15))

            Text(
                questions[current].answers.count > 1
                ? "ВЫБЕРИ ВСЕ ПРАВИЛЬНЫЕ ОТВЕТЫ"
                : "ВЫБЕРИ ПРАВИЛЬНЫЙ ОТВЕТ"
            )
            .font(.system(size: 10, weight: .bold))
            .tracking(1)
            .foregroundStyle(Theme.muted)

            ForEach(questions[current].options, id: \.self) { option in
                Button {
                    toggle(option)
                } label: {
                    HStack {
                        Image(
                            systemName: selected.contains(option)
                            ? "checkmark.square.fill"
                            : "square"
                        )
                        .foregroundStyle(optionColor(option))

                        Text(option)
                            .multilineTextAlignment(.leading)

                        Spacer()

                        if checked && questions[current].answers.contains(option) {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(.green)
                        }
                    }
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(optionColor(option))
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(optionBackground(option))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .overlay {
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Theme.line, lineWidth: 1)
                    }
                }
                .buttonStyle(.plain)
                .disabled(checked)
            }

            if checked {
                feedbackView
            } else {
                Button("ПРОВЕРИТЬ ОТВЕТ") {
                    checkAnswer()
                }
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(15)
                .background(selected.isEmpty ? Theme.muted : Theme.wine)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .disabled(selected.isEmpty)
            }
        }
        .padding(17)
        .background(Theme.rose.opacity(0.5))
        .clipShape(RoundedRectangle(cornerRadius: 17))
    }

    private var feedbackView: some View {
        VStack(spacing: 12) {
            let isCorrect = selected == questions[current].answers

            Text(isCorrect ? "😻" : "😾")
                .font(.system(size: 53))

            Text(isCorrect ? "ПРАВИЛЬНО!" : "ЕСТЬ ОШИБКИ!")
                .font(.headline)
                .foregroundStyle(Theme.wine)

            if !isCorrect {
                Text("Правильные ответы:")
                    .font(.system(size: 12, weight: .bold))

                ForEach(Array(questions[current].answers).sorted(), id: \.self) { answer in
                    Text("• \(answer)")
                        .font(.system(size: 12))
                        .foregroundStyle(Theme.wine)
                }
            }

            Text(questions[current].explanation)
                .font(.system(size: 12))
                .foregroundStyle(Theme.muted)
                .multilineTextAlignment(.center)

            Button(
                current == questions.count - 1
                ? "ЗАВЕРШИТЬ"
                : "СЛЕДУЮЩЕЕ ЗАДАНИЕ"
            ) {
                nextQuestion()
            }
            .font(.system(size: 11, weight: .bold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(15)
            .background(Theme.wine)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .padding(15)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }

    private var matchingView: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("СОПОСТАВЬ ПОНЯТИЯ")
                .font(.system(size: 11, weight: .bold))
                .tracking(1)

            Text("Выбери для каждого понятия правильное описание.")
                .font(.system(size: 13))
                .foregroundStyle(Theme.muted)

            ForEach(matchingPairs) { pair in
                VStack(alignment: .leading, spacing: 8) {
                    Text(pair.term)
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(Theme.wine)

                    Picker(
                        "Определение",
                        selection: Binding(
                            get: {
                                matchingAnswers[pair.term] ?? ""
                            },
                            set: {
                                matchingAnswers[pair.term] = $0
                            }
                        )
                    ) {
                        Text("Выбрать определение").tag("")

                        ForEach(matchingOptions, id: \.self) { definition in
                            Text(definition).tag(definition)
                        }
                    }
                    .pickerStyle(.menu)
                    .tint(Theme.red)
                    .disabled(matchingChecked)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(10)
                    .background(Theme.cream)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                .padding(13)
                .background(.white)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }

            if matchingChecked {
                VStack(spacing: 12) {
                    Text(matchingScore == matchingPairs.count ? "😻" : "😾")
                        .font(.system(size: 48))

                    Text("Правильно: \(matchingScore) из \(matchingPairs.count)")
                        .font(.headline)
                        .foregroundStyle(Theme.wine)

                    ForEach(matchingPairs) { pair in
                        VStack(alignment: .leading, spacing: 4) {
                            Text(pair.term)
                                .font(.system(size: 12, weight: .bold))

                            Text(pair.definition)
                                .font(.system(size: 11))
                                .foregroundStyle(Theme.muted)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }

                    Button("ЗАВЕРШИТЬ") {
                        correct = matchingScore
                        mistakes = matchingPairs.count - matchingScore
                        finished = true
                    }
                    .font(.system(size: 11, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(15)
                    .background(Theme.wine)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .padding(15)
                .background(.white)
                .clipShape(RoundedRectangle(cornerRadius: 14))
            } else {
                Button("ПРОВЕРИТЬ СОПОСТАВЛЕНИЕ") {
                    matchingChecked = true
                }
                .font(.system(size: 11, weight: .bold))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(15)
                .background(canCheckMatching ? Theme.wine : Theme.muted)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .disabled(!canCheckMatching)
            }
        }
        .padding(17)
        .background(Theme.rose.opacity(0.5))
        .clipShape(RoundedRectangle(cornerRadius: 17))
    }

    private var canCheckMatching: Bool {
        matchingPairs.allSatisfy {
            !(matchingAnswers[$0.term] ?? "").isEmpty
        }
    }

    private var resultView: some View {
        VStack(spacing: 17) {
            Text(mistakes > 2 ? "😾" : "😻")
                .font(.system(size: 65))

            Text("РЕЗУЛЬТАТ ПРОВЕРКИ")
                .font(.system(size: 12, weight: .bold))
                .tracking(2)
                .foregroundStyle(Theme.muted)

            Text("\(correct) / \(correct + mistakes)")
                .font(.system(size: 44, weight: .bold, design: .serif))
                .foregroundStyle(Theme.wine)

            Text("Правильных ответов")
                .foregroundStyle(Theme.muted)

            Text("Ошибок: \(mistakes)")
                .font(.headline)
                .foregroundStyle(Theme.red)

            Text(mistakes > 2 ? "Пора повторить материал!" : "Отличная работа!")
                .font(.system(size: 20, weight: .bold, design: .serif))
                .foregroundStyle(Theme.wine)

            Button("ВЕРНУТЬСЯ К ВЫБОРУ") {
                started = false
                finished = false
            }
            .font(.system(size: 11, weight: .bold))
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

    private func begin(_ item: KnowledgeCheckMode) {
        mode = item
        current = 0
        correct = 0
        mistakes = 0
        selected = []
        checked = false
        matchingAnswers = [:]
        matchingOptions = matchingPairs.map(\.definition).shuffled()
        matchingChecked = false
        finished = false

        switch item {
        case .consultation1:
            questions = first.shuffled().map { question in
                KnowledgeCheckQuestion(
                    text: question.text,
                    options: question.options.shuffled(),
                    answers: question.answers,
                    explanation: question.explanation
                )
            }

        case .consultation2:
            questions = Consultation2QuestionBank.shuffledQuestions().map {
                KnowledgeCheckQuestion(
                    text: $0.text,
                    options: $0.options,
                    answers: [$0.answer],
                    explanation: $0.explanation
                )
            }

        case .mixed:
            let firstQuestions = first.map { question in
                KnowledgeCheckQuestion(
                    text: question.text,
                    options: question.options,
                    answers: question.answers,
                    explanation: question.explanation
                )
            }

            let secondQuestions = Consultation2QuestionBank.questions.map {
                KnowledgeCheckQuestion(
                    text: $0.text,
                    options: $0.options,
                    answers: [$0.answer],
                    explanation: $0.explanation
                )
            }

            questions = (firstQuestions + secondQuestions).shuffled().map {
                KnowledgeCheckQuestion(
                    text: $0.text,
                    options: $0.options.shuffled(),
                    answers: $0.answers,
                    explanation: $0.explanation
                )
            }

        case .matching:
            questions = []
        }

        started = true
    }

    private func toggle(_ option: String) {
        guard !checked else { return }

        if questions[current].answers.count == 1 {
            selected = [option]
        } else {
            if selected.contains(option) {
                selected.remove(option)
            } else {
                selected.insert(option)
            }
        }
    }

    private func checkAnswer() {
        guard !selected.isEmpty else { return }
        checked = true

        if selected == questions[current].answers {
            correct += 1
        } else {
            mistakes += 1
        }
    }

    private func nextQuestion() {
        if current + 1 < questions.count {
            current += 1
            selected = []
            checked = false
        } else {
            finished = true
        }
    }

    private func optionColor(_ option: String) -> Color {
        guard checked else { return Theme.wine }

        if questions[current].answers.contains(option) {
            return .green
        }

        if selected.contains(option) {
            return Theme.red
        }

        return Theme.wine
    }

    private func optionBackground(_ option: String) -> Color {
        guard checked else {
            return selected.contains(option) ? Theme.rose : .white
        }

        if questions[current].answers.contains(option) {
            return Color.green.opacity(0.12)
        }

        if selected.contains(option) {
            return Color.red.opacity(0.12)
        }

        return .white
    }

    private func icon(for item: KnowledgeCheckMode) -> String {
        switch item {
        case .consultation1: return "book.closed.fill"
        case .consultation2: return "books.vertical.fill"
        case .mixed: return "square.stack.3d.up.fill"
        case .matching: return "arrow.left.arrow.right"
        }
    }

    private func description(for item: KnowledgeCheckMode) -> String {
        switch item {
        case .consultation1:
            return "Вопросы по первой консультации"
        case .consultation2:
            return "Вся база второй консультации"
        case .mixed:
            return "Материал обеих консультаций вперемешку"
        case .matching:
            return "Соедини понятия и определения"
        }
    }
}
