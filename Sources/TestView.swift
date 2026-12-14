
import SwiftUI

struct StudyQuestion: Identifiable {
    let id = UUID()
    let text: String
    let answer: String
    let options: [String]
    let explanation: String
}

enum StudyTest: String, CaseIterable, Identifiable {
    case consultation1 = "Консультация 1"
    case consultation2 = "Консультация 2"
    case mixed = "Смешанный тест"
    case exam = "Большой экзамен"

    var id: String { rawValue }
}

struct TestView: View {
    @State private var test: StudyTest = .consultation1
    @State private var questions: [StudyQuestion] = []
    @State private var current = 0
    @State private var correct = 0
    @State private var mistakes = 0
    @State private var selected: String?
    @State private var finished = false
    @State private var started = false

    private let first: [StudyQuestion] = [
        .init(text: "Когда был основан РОСПРОФЖЕЛ?",
              answer: "21 апреля 1905 года",
              options: ["21 апреля 1905 года", "21 апреля 1950 года", "20 апреля 2005 года", "21 апреля 1805 года"],
              explanation: "Дата основания — 21 апреля 1905 года."),

        .init(text: "Кто может быть членом Профсоюза?",
              answer: "Физическое лицо",
              options: ["Юридическое лицо", "Физическое лицо", "Только работник", "Только студент"],
              explanation: "Член Профсоюза — физическое лицо, состоящее на учёте в ППО и выполняющее требования Устава."),

        .init(text: "Что является основой Профсоюза?",
              answer: "Члены Профсоюза, объединённые в ППО",
              options: ["Работодатели", "Центральный комитет", "Члены Профсоюза, объединённые в ППО", "Территориальные органы"],
              explanation: "Основу Профсоюза составляют члены Профсоюза, объединённые в первичные профсоюзные организации."),

        .init(text: "Как расшифровывается ОППО?",
              answer: "Объединённая первичная профсоюзная организация",
              options: ["Общая первичная профсоюзная организация", "Объединённая первичная профсоюзная организация", "Общественная профсоюзная организация", "Объединённая производственная организация"],
              explanation: "ОППО — объединённая первичная профсоюзная организация."),

        .init(text: "Какие организации входят в структуру Профсоюза?",
              answer: "Первичные, объединённые первичные и территориальные",
              options: ["Только первичные", "Первичные, объединённые первичные и территориальные", "Только территориальные", "Работодательские и студенческие"],
              explanation: "Организации Профсоюза — первичные, объединённые первичные профсоюзные организации и территориальные организации."),

        .init(text: "Какими могут быть территориальные организации?",
              answer: "Дорожными, межрегиональными и региональными",
              options: ["Городскими и районными", "Дорожными, межрегиональными и региональными", "Только дорожными", "Первичными и факультетскими"],
              explanation: "В Уставе названы дорожные, межрегиональные и региональные организации."),

        .init(text: "Кто определяет наименование территориальной организации и принципы формирования её структуры?",
              answer: "Центральный комитет Профсоюза",
              options: ["Председатель ППО", "Работодатель", "Центральный комитет Профсоюза", "Мандатная комиссия"],
              explanation: "Это полномочие Центрального комитета Профсоюза."),

        .init(text: "Что создаётся по решению комитета ППО?",
              answer: "Цеховая организация и профсоюзная группа",
              options: ["Центральный комитет", "Цеховая организация и профсоюзная группа", "Дорпрофжел", "Мандатная комиссия"],
              explanation: "Это структурные подразделения первичной профсоюзной организации."),

        .init(text: "Какой символикой обладает Профсоюз?",
              answer: "Флагом и эмблемой",
              options: ["Гимном и гербом", "Флагом и эмблемой", "Только гербом", "Флагом и гимном"],
              explanation: "В изученном материале указаны флаг и эмблема."),

        .init(text: "Какой возраст указан в Уставе для вступления в Профсоюз?",
              answer: "14 лет",
              options: ["16 лет", "18 лет", "14 лет", "21 год"],
              explanation: "Членами Профсоюза могут быть лица, достигшие 14 лет."),

        .init(text: "Кто осуществляет персональный учёт членов Профсоюза?",
              answer: "Комитет первичной профсоюзной организации",
              options: ["Центральный комитет", "Работодатель", "Комитет первичной профсоюзной организации", "Конференция"],
              explanation: "Персональный учёт осуществляется комитетом ППО."),

        .init(text: "В течение какого срока необходимо встать на профсоюзный учёт после поступления на работу или учёбу?",
              answer: "10 дней",
              options: ["5 дней", "10 дней", "15 дней", "30 дней"],
              explanation: "Устав устанавливает срок в течение 10 дней.")
    ]

    private let second: [StudyQuestion] = [
        .init(text: "Что такое пленум?",
              answer: "Заседание комитета территориальной организации или ЦК Профсоюза",
              options: ["Выборы председателя", "Заседание комитета территориальной организации или ЦК Профсоюза", "Собрание всех членов Профсоюза", "Проверка финансов"],
              explanation: "Пленум — заседание комитета территориальной организации Профсоюза, Центрального комитета Профсоюза."),

        .init(text: "Какой орган контролирует финансово-хозяйственную деятельность организации?",
              answer: "Контрольно-ревизионная комиссия",
              options: ["Мандатная комиссия", "Президиум", "Контрольно-ревизионная комиссия", "Координационный совет"],
              explanation: "Контрольно-ревизионная комиссия осуществляет контроль финансово-хозяйственной деятельности."),

        .init(text: "Что контролирует Центральная контрольно-ревизионная комиссия?",
              answer: "Деятельность органов и организаций Профсоюза",
              options: ["Только работу ППО", "Деятельность органов и организаций Профсоюза", "Только выборы", "Учебную деятельность"],
              explanation: "Центральная КРК контролирует финансово-хозяйственную деятельность органов и организаций Профсоюза."),

        .init(text: "Для чего создаётся мандатная комиссия?",
              answer: "Для проверки полномочий делегатов",
              options: ["Для проверки взносов", "Для проверки полномочий делегатов", "Для назначения председателя", "Для создания ППО"],
              explanation: "Мандатная комиссия проверяет полномочия делегатов."),

        .init(text: "Что такое профсоюзное обслуживание?",
              answer: "Реализация уставных полномочий вышестоящими организациями",
              options: ["Выплата заработной платы", "Реализация уставных полномочий вышестоящими организациями", "Приём новых студентов", "Проведение выборов"],
              explanation: "Профсоюзное обслуживание — реализация уставных полномочий вышестоящими организациями в профсоюзных организациях."),

        .init(text: "Что означает прямое подчинение?",
              answer: "Непосредственное руководство без дополнительных звеньев",
              options: ["Подчинение работодателю", "Непосредственное руководство без дополнительных звеньев", "Подчинение только председателю ППО", "Отсутствие руководства"],
              explanation: "Прямое подчинение означает непосредственное руководство организацией и её выборными органами."),

        .init(text: "Что предусматривает территориальный принцип организационной структуры?",
              answer: "Действие на территории одного или нескольких субъектов РФ",
              options: ["Работу только в одном университете", "Действие на территории одного или нескольких субъектов РФ", "Работу только на одном предприятии", "Работу только в одном городе"],
              explanation: "Это формулировка изученного определения территориального принципа."),

        .init(text: "Что предусматривает производственно-территориальный принцип?",
              answer: "Действие на территории субъектов РФ и одновременно в определённых организациях",
              options: ["Действие только в одном регионе", "Действие только на одном предприятии", "Действие на территории субъектов РФ и одновременно в определённых организациях", "Работу только в учебных заведениях"],
              explanation: "Принцип объединяет территориальное и производственное построение."),

        .init(text: "Кто является профсоюзным представителем соответствующего структурного подразделения ППО?",
              answer: "Председатель цеховой организации и профгрупорг",
              options: ["Работодатель", "Председатель цеховой организации и профгрупорг", "Любой делегат", "Только председатель ЦК"],
              explanation: "Так указано в изученном определении профсоюзного представителя."),

        .init(text: "Где создаются советы председателей организаций Профсоюза?",
              answer: "При Центральном комитете и комитетах организаций Профсоюза",
              options: ["Только при Съезде", "При Центральном комитете и комитетах организаций Профсоюза", "При работодателях", "При КРК"],
              explanation: "Советы создаются при ЦК и комитетах организаций Профсоюза."),

        .init(text: "Какова задача координационного совета председателей?",
              answer: "Координация действий организаций по реализации уставных задач",
              options: ["Проверка экзаменов", "Координация действий организаций по реализации уставных задач", "Назначение работодателей", "Утверждение заработной платы"],
              explanation: "Советы координируют действия первичных организаций и их структурных подразделений."),

        .init(text: "Кто утверждает Порядок взаимодействия и разграничения функций между организациями Профсоюза?",
              answer: "Центральный комитет Профсоюза",
              options: ["Мандатная комиссия", "Председатель ППО", "Центральный комитет Профсоюза", "Работодатель"],
              explanation: "Порядок утверждается Центральным комитетом Профсоюза.")
    ]

    var body: some View {
        ZStack {
            Theme.cream.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    heading

                    if !started {
                        testMenu
                    } else if finished {
                        resultView
                    } else {
                        questionView
                    }
                }
                .padding(18)
            }
        }
        .navigationTitle("Тестирование")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var heading: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("УЧЕБНЫЙ ЦЕНТР · РОСПРОФЖЕЛ")
                .font(.system(size: 10, weight: .bold))
                .tracking(2)
                .foregroundStyle(Theme.cream.opacity(0.7))

            Text("Проверь себя")
                .font(.system(size: 30, weight: .bold, design: .serif))
                .foregroundStyle(Theme.cream)

            Text("Знание Устава — твоя сила.")
                .font(.system(size: 13))
                .foregroundStyle(Theme.cream.opacity(0.85))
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

    private var testMenu: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("ВЫБЕРИ ПРОВЕРКУ")
                .font(.system(size: 11, weight: .bold))
                .tracking(1.5)
                .foregroundStyle(Theme.muted)

            ForEach(StudyTest.allCases) { item in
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
                    .overlay {
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(Theme.line.opacity(0.5), lineWidth: 1)
                    }
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var questionView: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack {
                Text(test.rawValue.uppercased())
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
                .font(.system(size: 21, weight: .bold, design: .serif))
                .foregroundStyle(Theme.wine)
                .padding(19)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.white)
                .clipShape(RoundedRectangle(cornerRadius: 16))

            Text("ВЫБЕРИ ОДИН ПРАВИЛЬНЫЙ ОТВЕТ")
                .font(.system(size: 10, weight: .bold))
                .tracking(1)
                .foregroundStyle(Theme.muted)

            ForEach(questions[current].options, id: \.self) { option in
                Button {
                    choose(option)
                } label: {
                    HStack {
                        Text(option)
                            .multilineTextAlignment(.leading)
                        Spacer()
                        if selected == option {
                            Image(systemName: option == questions[current].answer
                                  ? "checkmark.circle.fill"
                                  : "xmark.circle.fill")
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
                            .stroke(Theme.line, lineWidth: 1)
                    }
                }
                .buttonStyle(.plain)
                .disabled(selected != nil)
            }

            if selected != nil {
                answerFeedback
            }
        }
        .padding(17)
        .background(Theme.rose.opacity(0.5))
        .clipShape(RoundedRectangle(cornerRadius: 17))
    }

    private var answerFeedback: some View {
        VStack(spacing: 12) {
            if selected == questions[current].answer {
                Text("✓")
                    .font(.system(size: 35, weight: .bold))
                    .foregroundStyle(.green)

                Text("ВЕРНО!")
                    .font(.headline)
                    .foregroundStyle(Theme.wine)
            } else {
                Text("😾")
                    .font(.system(size: 65))

                Text("НЕПРАВИЛЬНО!")
                    .font(.headline)
                    .foregroundStyle(Theme.red)

                Text("Правильный ответ: \(questions[current].answer)")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundStyle(Theme.wine)
            }

            Text(questions[current].explanation)
                .font(.system(size: 12))
                .foregroundStyle(Theme.muted)
                .multilineTextAlignment(.center)

            Button(current == questions.count - 1 ? "ЗАВЕРШИТЬ" : "СЛЕДУЮЩИЙ ВОПРОС") {
                next()
            }
            .font(.system(size: 11, weight: .bold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(15)
            .background(Theme.wine)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .padding(16)
        .frame(maxWidth: .infinity)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }

    private var resultView: some View {
        VStack(spacing: 17) {
            Text(mistakes > 2 ? "😾" : "✦")
                .font(.system(size: 60))

            Text("РЕЗУЛЬТАТ")
                .font(.system(size: 12, weight: .bold))
                .tracking(2)
                .foregroundStyle(Theme.muted)

            Text("\(correct) / \(questions.count)")
                .font(.system(size: 44, weight: .bold, design: .serif))
                .foregroundStyle(Theme.wine)

            Text("Правильных ответов")
                .foregroundStyle(Theme.muted)

            Text("Ошибок: \(mistakes)")
                .font(.headline)
                .foregroundStyle(Theme.red)

            if mistakes > 2 {
                VStack(spacing: 8) {
                    Text("ПОЗОРНИК!!")
                        .font(.system(size: 26, weight: .black, design: .serif))
                    Text("УЧИ УСТАВ ПРОФСОЮЗА!")
                        .font(.system(size: 13, weight: .heavy))
                    Text("✦ УЧЕБНАЯ КОМИССИЯ ✦")
                        .font(.system(size: 10, weight: .bold))
                }
                .foregroundStyle(Theme.red)
                .padding(20)
                .frame(maxWidth: .infinity)
                .overlay {
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Theme.red, lineWidth: 3)
                }
                .rotationEffect(.degrees(-2))
            } else {
                Text("ХОРОШАЯ РАБОТА!")
                    .font(.system(size: 19, weight: .bold, design: .serif))
                    .foregroundStyle(Theme.wine)
            }

            Button("ВЕРНУТЬСЯ К ВЫБОРУ ТЕСТА") {
                started = false
                finished = false
                selected = nil
            }
            .font(.system(size: 11, weight: .bold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(16)
            .background(Theme.wine)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .padding(20)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }

    private func begin(_ item: StudyTest) {
        test = item

        switch item {
        case .consultation1:
            questions = first.shuffled()
        case .consultation2:
            questions = second.shuffled()
        case .mixed:
            questions = (first + second).shuffled()
        case .exam:
            questions = Array((first + second).shuffled().prefix(20))
        }

        current = 0
        correct = 0
        mistakes = 0
        selected = nil
        finished = false
        started = true
    }

    private func choose(_ option: String) {
        guard selected == nil else { return }
        selected = option

        if option == questions[current].answer {
            correct += 1
        } else {
            mistakes += 1
        }
    }

    private func next() {
        selected = nil

        if current + 1 < questions.count {
            current += 1
        } else {
            finished = true
        }
    }

    private func icon(for item: StudyTest) -> String {
        switch item {
        case .consultation1: return "book.closed.fill"
        case .consultation2: return "books.vertical.fill"
        case .mixed: return "square.stack.3d.up.fill"
        case .exam: return "graduationcap.fill"
        }
    }

    private func description(for item: StudyTest) -> String {
        switch item {
        case .consultation1: return "Основные понятия, структура и членство"
        case .consultation2: return "Органы, комиссии, принципы и представители"
        case .mixed: return "Материал обеих консультаций вперемешку"
        case .exam: return "Большая проверка по изученным темам"
        }
    }

    private func optionColor(_ option: String) -> Color {
        guard let selected else { return Theme.wine }
        if option == questions[current].answer { return .green }
        if option == selected { return Theme.red }
        return Theme.wine
    }

    private func optionBackground(_ option: String) -> Color {
        guard let selected else { return .white }
        if option == questions[current].answer {
            return Color.green.opacity(0.12)
        }
        if option == selected {
            return Color.red.opacity(0.12)
        }
        return .white
    }
}
