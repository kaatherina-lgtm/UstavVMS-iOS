
import SwiftUI

struct SituationTask: Identifiable {
    let id = UUID()
    let title: String
    let situation: String
    let question: String
    let options: [String]
    let answer: String
    let explanation: String
}

struct TasksView: View {
    @State private var current = 0
    @State private var selected: String?
    @State private var checked = false
    @State private var correct = 0
    @State private var mistakes = 0
    @State private var finished = false
    @State private var started = false

    private let tasks: [SituationTask] = [
        SituationTask(
            title: "Создание профсоюзной группы",
            situation: "В организации есть несколько отделов. Работники одного из отделов хотят создать собственную профсоюзную группу.",
            question: "По чьему решению могут создаваться профсоюзные группы?",
            options: [
                "По решению комитета ППО",
                "По решению работодателя",
                "По решению Центрального комитета",
                "По решению любого работника"
            ],
            answer: "По решению комитета ППО",
            explanation: "Цеховая (факультетская) организация и профсоюзная группа создаются по решению комитета ППО."
        ),
        SituationTask(
            title: "Проверка полномочий",
            situation: "На конференцию прибыли делегаты. Необходимо проверить, имеют ли они полномочия участвовать в её работе.",
            question: "Какой орган должен выполнить эту задачу?",
            options: [
                "Контрольно-ревизионная комиссия",
                "Мандатная комиссия",
                "Президиум",
                "Работодатель"
            ],
            answer: "Мандатная комиссия",
            explanation: "Мандатная комиссия проверяет полномочия делегатов."
        ),
        SituationTask(
            title: "Финансовая проверка",
            situation: "Возникла необходимость проверить финансово-хозяйственную деятельность профсоюзной организации.",
            question: "Какой орган занимается таким контролем?",
            options: [
                "Мандатная комиссия",
                "Координационный совет",
                "Контрольно-ревизионная комиссия",
                "Профсоюзная группа"
            ],
            answer: "Контрольно-ревизионная комиссия",
            explanation: "Контрольно-ревизионная комиссия осуществляет контроль финансово-хозяйственной деятельности."
        ),
        SituationTask(
            title: "Определение структуры",
            situation: "Необходимо определить наименование территориальной организации Профсоюза, место нахождения её органов и принципы формирования структуры.",
            question: "Кто определяет эти вопросы?",
            options: [
                "Председатель ППО",
                "Центральный комитет Профсоюза",
                "Мандатная комиссия",
                "Работодатель"
            ],
            answer: "Центральный комитет Профсоюза",
            explanation: "Эти вопросы определяет Центральный комитет Профсоюза."
        ),
        SituationTask(
            title: "Объединение организаций",
            situation: "Несколько первичных профсоюзных организаций имеют территориальную и производственную общность и хотят объединиться.",
            question: "Как называется такое объединение?",
            options: [
                "Территориальная организация",
                "Объединённая первичная профсоюзная организация",
                "Профсоюзная группа",
                "Контрольно-ревизионная комиссия"
            ],
            answer: "Объединённая первичная профсоюзная организация",
            explanation: "ОППО — добровольное объединение членов Профсоюза первичных профсоюзных организаций, имеющих территориальную и (или) производственную общность."
        ),
        SituationTask(
            title: "Координация действий",
            situation: "Нескольким первичным профсоюзным организациям необходимо согласовать свои действия по реализации уставных задач.",
            question: "Какой орган может выполнять координационную задачу?",
            options: [
                "Координационный совет председателей",
                "Мандатная комиссия",
                "Работодатель",
                "Профсоюзная группа"
            ],
            answer: "Координационный совет председателей",
            explanation: "Советы председателей координируют действия организаций по реализации уставных задач."
        )
    ]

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
                    } else {
                        taskView
                    }
                }
                .padding(18)
            }
        }
        .navigationTitle("Задачи и ситуации")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var heading: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("ПРАКТИЧЕСКАЯ ПОДГОТОВКА")
                .font(.system(size: 10, weight: .bold))
                .tracking(2)
                .foregroundStyle(Theme.cream.opacity(0.7))

            Text("Разбери ситуацию")
                .font(.system(size: 29, weight: .bold, design: .serif))
                .foregroundStyle(Theme.cream)

            Text("Применяй знания Устава на практике.")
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
        VStack(alignment: .leading, spacing: 14) {
            Text("ПРАКТИЧЕСКИЕ ЗАДАНИЯ")
                .font(.system(size: 11, weight: .bold))
                .tracking(1.5)
                .foregroundStyle(Theme.muted)

            HStack(spacing: 12) {
                Image(systemName: "lightbulb.fill")
                    .font(.system(size: 27))
                    .foregroundStyle(Theme.red)

                VStack(alignment: .leading, spacing: 4) {
                    Text("6 ситуаций")
                        .font(.system(size: 17, weight: .bold, design: .serif))
                        .foregroundStyle(Theme.wine)

                    Text("Отвечай самостоятельно и изучай объяснения.")
                        .font(.system(size: 11))
                        .foregroundStyle(Theme.muted)
                }
            }
            .padding(17)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 15))

            Button {
                startTasks()
            } label: {
                HStack {
                    Text("НАЧАТЬ РЕШАТЬ")
                    Spacer()
                    Image(systemName: "arrow.right")
                }
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(.white)
                .padding(17)
                .background(Theme.wine)
                .clipShape(RoundedRectangle(cornerRadius: 13))
            }
            .buttonStyle(.plain)
        }
    }

    private var taskView: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack {
                Text("СИТУАЦИЯ \(current + 1)")
                    .font(.system(size: 10, weight: .bold))
                    .tracking(1)

                Spacer()

                Text("\(current + 1) / \(tasks.count)")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(Theme.red)
            }

            ProgressView(
                value: Double(current + 1),
                total: Double(tasks.count)
            )
            .tint(Theme.red)

            Text(tasks[current].title)
                .font(.system(size: 21, weight: .bold, design: .serif))
                .foregroundStyle(Theme.wine)

            VStack(alignment: .leading, spacing: 9) {
                Label("УСЛОВИЕ", systemImage: "book.closed.fill")
                    .font(.system(size: 10, weight: .bold))
                    .tracking(1)
                    .foregroundStyle(Theme.red)

                Text(tasks[current].situation)
                    .font(.system(size: 14))
                    .foregroundStyle(Theme.wine)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 14))

            Text(tasks[current].question)
                .font(.system(size: 17, weight: .bold, design: .serif))
                .foregroundStyle(Theme.wine)

            ForEach(tasks[current].options, id: \.self) { option in
                Button {
                    selected = option
                } label: {
                    HStack {
                        Text(option)
                            .multilineTextAlignment(.leading)

                        Spacer()

                        if checked && option == tasks[current].answer {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(.green)
                        } else if checked && option == selected {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundStyle(Theme.red)
                        } else if !checked && selected == option {
                            Image(systemName: "circle.inset.filled")
                                .foregroundStyle(Theme.red)
                        }
                    }
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(Theme.wine)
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
                .disabled(checked)
            }

            if checked {
                feedbackView
            } else {
                Button("ПРОВЕРИТЬ РЕШЕНИЕ") {
                    checkAnswer()
                }
                .font(.system(size: 11, weight: .bold))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(15)
                .background(selected == nil ? Theme.muted : Theme.wine)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .disabled(selected == nil)
            }
        }
        .padding(17)
        .background(Theme.rose.opacity(0.5))
        .clipShape(RoundedRectangle(cornerRadius: 17))
    }

    private var feedbackView: some View {
        VStack(spacing: 12) {
            Text(selected == tasks[current].answer ? "😻" : "😾")
                .font(.system(size: 55))

            Text(selected == tasks[current].answer ? "ВЕРНОЕ РЕШЕНИЕ!" : "ПОПРОБУЙ ЕЩЁ РАЗ!")
                .font(.system(size: 15, weight: .bold))
                .foregroundStyle(Theme.wine)

            Text(tasks[current].explanation)
                .font(.system(size: 13))
                .foregroundStyle(Theme.muted)
                .multilineTextAlignment(.center)

            Button(current == tasks.count - 1 ? "ЗАВЕРШИТЬ" : "СЛЕДУЮЩАЯ СИТУАЦИЯ") {
                nextTask()
            }
            .font(.system(size: 11, weight: .bold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(15)
            .background(Theme.wine)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .padding(16)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }

    private var resultView: some View {
        VStack(spacing: 17) {
            Text(mistakes > 2 ? "😾" : "😻")
                .font(.system(size: 65))

            Text("РЕЗУЛЬТАТ")
                .font(.system(size: 12, weight: .bold))
                .tracking(2)
                .foregroundStyle(Theme.muted)

            Text("\(correct) / \(tasks.count)")
                .font(.system(size: 44, weight: .bold, design: .serif))
                .foregroundStyle(Theme.wine)

            Text("Правильных решений")
                .foregroundStyle(Theme.muted)

            Text("Ошибок: \(mistakes)")
                .font(.headline)
                .foregroundStyle(Theme.red)

            Text(mistakes > 2 ? "Нужно повторить материал!" : "Отличная работа!")
                .font(.system(size: 20, weight: .bold, design: .serif))
                .foregroundStyle(Theme.wine)

            Button("ВЕРНУТЬСЯ") {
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
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }

    private func startTasks() {
        current = 0
        correct = 0
        mistakes = 0
        selected = nil
        checked = false
        finished = false
        started = true
    }

    private func checkAnswer() {
        guard let selected else { return }
        checked = true

        if selected == tasks[current].answer {
            correct += 1
        } else {
            mistakes += 1
        }
    }

    private func nextTask() {
        if current + 1 < tasks.count {
            current += 1
            selected = nil
            checked = false
        } else {
            finished = true
        }
    }

    private func optionBackground(_ option: String) -> Color {
        guard checked else {
            return selected == option ? Theme.rose : .white
        }

        if option == tasks[current].answer {
            return Color.green.opacity(0.12)
        }

        if option == selected {
            return Color.red.opacity(0.12)
        }

        return .white
    }
}
