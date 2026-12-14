import SwiftUI
@main
struct UstavVMSApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

// MARK: - Цветовая палитра

enum Theme {
    static let dark = Color(red: 0.15, green: 0.025, blue: 0.055)
    static let wine = Color(red: 0.27, green: 0.035, blue: 0.09)
    static let red = Color(red: 0.59, green: 0.07, blue: 0.18)
    static let cherry = Color(red: 0.72, green: 0.13, blue: 0.25)
    static let cream = Color(red: 0.98, green: 0.95, blue: 0.91)
    static let rose = Color(red: 0.94, green: 0.86, blue: 0.83)
    static let line = Color(red: 0.82, green: 0.67, blue: 0.65)
    static let muted = Color(red: 0.55, green: 0.40, blue: 0.42)
}

// MARK: - Навигация

struct ContentView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label("Главная", systemImage: "house.fill")
                }
                .tag(0)

            MaterialView()
                .tabItem {
                    Label("Материал", systemImage: "books.vertical.fill")
                }
                .tag(1)

            PracticeView()
                .tabItem {
                    Label("Практика", systemImage: "pencil.and.outline")
                }
                .tag(2)

            ProgressViewScreen()
                .tabItem {
                    Label("Прогресс", systemImage: "chart.bar.fill")
                }
                .tag(3)
        }
        .tint(Theme.red)
    }
}

// MARK: - Главный экран

struct HomeView: View {

    let sections = [
        ("Консультация 1", "Основные понятия и определения", "book.closed.fill"),
        ("Консультация 2", "Новые понятия и задачи Профсоюза", "books.vertical.fill"),
        ("Заучивание", "Карточки и повторение", "brain.head.profile"),
        ("Вставить слово", "Ответ строго одним словом", "text.cursor"),
        ("Проверка знаний", "Интерактивные упражнения", "checkmark.seal"),
        ("Тестирование", "Проверь свои знания", "doc.text.magnifyingglass")
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {

                    // Верхняя панель
                    VStack(alignment: .leading, spacing: 13) {
                        Text("УЧЕБНОЕ ПРОСТРАНСТВО")
                            .font(.system(size: 10, weight: .bold))
                            .tracking(2)
                            .foregroundStyle(Theme.cream.opacity(0.7))

                        Text("Устав | ВМС")
                            .font(.system(size: 34, weight: .bold, design: .serif))
                            .foregroundStyle(Theme.cream)

                        Rectangle()
                            .fill(Theme.cherry)
                            .frame(width: 65, height: 3)

                        Text("Подготовка к «Времени молодых»")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundStyle(Theme.cream)

                        Text("ИЗУЧАЙ · ЗАПОМИНАЙ · ПРОВЕРЯЙ")
                            .font(.system(size: 9, weight: .bold))
                            .tracking(1.5)
                            .foregroundStyle(Theme.cream.opacity(0.7))
                    }
                    .padding(23)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Theme.wine)
                    .clipShape(RoundedRectangle(cornerRadius: 22))

                    // Прогресс
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Text("ТВОЁ ОБУЧЕНИЕ")
                                .font(.system(size: 11, weight: .bold))
                                .tracking(1.5)

                            Spacer()

                            Text("0%")
                                .font(.system(size: 13, weight: .bold))
                                .foregroundStyle(Theme.red)
                        }

                        ProgressView(value: 0)
                            .tint(Theme.red)

                        Text("Начни изучение материала")
                            .font(.system(size: 11))
                            .foregroundStyle(Theme.muted)
                    }
                    .padding(16)
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 15))

                    // Разделы
                    HStack {
                        Text("РАЗДЕЛЫ ОБУЧЕНИЯ")
                            .font(.system(size: 11, weight: .bold))
                            .tracking(1.5)

                        Spacer()

                        Text("ВЫБЕРИ РАЗДЕЛ")
                            .font(.system(size: 9, weight: .bold))
                            .foregroundStyle(Theme.muted)
                    }

                    LazyVGrid(
                        columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ],
                        spacing: 12
                    ) {
                        ForEach(
                            Array(sections.enumerated()),
                            id: \.offset
                        ) { index, item in

                            NavigationLink {
                                destination(for: index, title: item.0)
                            } label: {
                                VStack(alignment: .leading, spacing: 12) {
                                    Image(systemName: item.2)
                                        .font(.system(size: 23))
                                        .foregroundStyle(Theme.red)

                                    Text(item.0)
                                        .font(.system(
                                            size: 15,
                                            weight: .bold,
                                            design: .serif
                                        ))
                                        .foregroundStyle(Theme.wine)

                                    Text(item.1)
                                        .font(.system(size: 10))
                                        .foregroundStyle(Theme.muted)

                                    Spacer(minLength: 0)

                                    Text("ОТКРЫТЬ →")
                                        .font(.system(size: 9, weight: .bold))
                                        .tracking(1)
                                        .foregroundStyle(Theme.red)
                                }
                                .padding(15)
                                .frame(
                                    maxWidth: .infinity,
                                    minHeight: 145,
                                    alignment: .leading
                                )
                                .background(
                                    index.isMultiple(of: 2)
                                    ? Theme.rose
                                    : Theme.cream
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 15))
                                .overlay {
                                    RoundedRectangle(cornerRadius: 15)
                                        .stroke(
                                            Theme.red.opacity(0.2),
                                            lineWidth: 1
                                        )
                                }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(17)
            }
            .background(Theme.cream)
            .toolbar(.hidden, for: .navigationBar)
        }
    }

    @ViewBuilder
    private func destination(for index: Int, title: String) -> some View {
        switch index {
        case 3:
            WordPracticeView()
        default:
            SectionPlaceholder(title: title)
        }
    }
}

// MARK: - Заглушки разделов

struct SectionPlaceholder: View {
    let title: String

    var body: some View {
        VStack(spacing: 15) {
            Text(title)
                .font(.largeTitle.bold())
                .foregroundStyle(Theme.wine)

            Text("Раздел готовится к наполнению материалами.")
                .foregroundStyle(Theme.muted)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Theme.cream)
    }
}

struct MaterialView: View {
    var body: some View {
        SectionPlaceholder(title: "Учебные материалы")
    }
}

struct PracticeView: View {
    var body: some View {
        SectionPlaceholder(title: "Практика")
    }
}

struct ProgressViewScreen: View {
    var body: some View {
        SectionPlaceholder(title: "Мой прогресс")
    }
}
