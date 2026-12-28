import Combine
import SwiftUI

struct QuizView: View {
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.dismiss) private var dismiss
    @Environment(GameStore.self) private var store

    let mode: QuizMode

    @State var session: QuizSession
    @State private var isNewHighScore = false
    @State private var selectedIndex: Int?
    @State private var lastAnswer: AnswerRecord?
    @State private var timeRemaining: Int

    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    init(session: QuizSession, mode: QuizMode = .normal) {
        self.mode = mode
        _session = State(initialValue: session)
        _timeRemaining = State(initialValue: session.currentQuestion?.difficulty.timeLimit ?? 20)
    }

    var body: some View {
        ZStack {
            WineBackdrop()

            if session.isComplete {
                ResultView(
                    session: session,
                    restart: restart,
                    close: { dismiss() },
                    canRestart: mode == .normal,
                    isNewHighScore: isNewHighScore
                )
            } else if let question = session.currentQuestion {
                questionBody(question)
            } else {
                UnavailableView(message: "表示できる問題がありません。")
            }
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            if !session.isComplete, session.currentQuestion != nil {
                AdBannerBar()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationTitle(modeTitle)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Text("正解 \(session.score)")
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(WineTheme.plum)
                    .monospacedDigit()
            }
        }
        .onReceive(timer) { _ in
            guard scenePhase == .active, lastAnswer == nil, !session.isComplete else {
                return
            }

            if timeRemaining > 0 { timeRemaining -= 1 }
            if timeRemaining == 0 { submitAnswer(nil) }
        }
    }

    private var modeTitle: String {
        switch mode {
        case .normal: "通常クイズ"
        case .review: "復習"
        case .daily: "今日の1問"
        }
    }

    private func questionBody(_ question: QuizQuestion) -> some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Color.clear.frame(height: 0).id("questionTop")
                    sessionProgress

                    WinePanel {
                        VStack(alignment: .leading, spacing: 14) {
                            HStack {
                                WineChip(title: question.difficulty.localizedName, color: difficultyColor(question.difficulty))
                                Spacer()
                                Text("制限 \(question.difficulty.timeLimit)秒")
                                    .font(.caption.weight(.semibold))
                                    .foregroundStyle(WineTheme.muted)
                            }

                            Text(question.question)
                                .font(.title2.weight(.bold))
                                .foregroundStyle(WineTheme.plum)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }

                    VStack(spacing: 12) {
                        ForEach(question.choices.indices, id: \.self) { index in
                            ChoiceButton(
                                letter: choiceLetter(index),
                                text: question.choices[index],
                                state: choiceState(for: index, question: question),
                                action: { submitAnswer(index) }
                            )
                            .disabled(lastAnswer != nil)
                            .accessibilityIdentifier("choice_\(index)")
                        }
                    }

                    if let lastAnswer {
                        AnswerExplanationView(answer: lastAnswer, action: continueQuiz)
                            .id("explanation")
                            .transition(.move(edge: .bottom).combined(with: .opacity))
                    }
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 18)
                .animation(.spring(response: 0.38, dampingFraction: 0.86), value: lastAnswer?.id)
            }
            .scrollIndicators(.hidden)
            .onChange(of: session.currentIndex) { _, _ in
                proxy.scrollTo("questionTop", anchor: .top)
            }
            .onChange(of: lastAnswer?.id) { _, newValue in
                guard newValue != nil else { return }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) {
                    withAnimation(.easeInOut(duration: 0.28)) {
                        proxy.scrollTo("explanation", anchor: .bottom)
                    }
                }
            }
        }
    }

    private var sessionProgress: some View {
        WinePanel(cornerRadius: 18) {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text(session.progressText)
                        .font(.headline.weight(.bold))
                        .foregroundStyle(WineTheme.plum)
                        .monospacedDigit()
                        .accessibilityIdentifier("session_progress")
                    Spacer()
                    Text(lastAnswer == nil ? "あと\(timeRemaining)秒" : "解説を確認")
                        .font(.subheadline.monospacedDigit().weight(.bold))
                        .foregroundStyle(timerColor)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(timerColor.opacity(0.12), in: Capsule())
                }

                ProgressView(
                    value: Double(session.currentIndex + (lastAnswer == nil ? 0 : 1)),
                    total: Double(max(session.questions.count, 1))
                )
                .tint(WineTheme.red)
                .accessibilityLabel("セッションの進行")
            }
        }
    }

    private var timerColor: Color {
        if lastAnswer != nil { return WineTheme.gold }
        return timeRemaining <= 5 ? WineTheme.red : WineTheme.success
    }

    private func choiceLetter(_ index: Int) -> String {
        ["A", "B", "C", "D"][index]
    }

    private func choiceState(for index: Int, question: QuizQuestion) -> ChoiceButton.State {
        guard let lastAnswer else {
            return selectedIndex == index ? .selected : .idle
        }

        if index == question.correctAnswerIndex {
            return .correct
        }

        if lastAnswer.selectedIndex == index {
            return .incorrect
        }

        return .idle
    }

    private func submitAnswer(_ index: Int?) {
        guard lastAnswer == nil else {
            return
        }

        selectedIndex = index
        lastAnswer = session.answerCurrentQuestion(selectedIndex: index)

        if let lastAnswer {
            store.recordAnswer(lastAnswer)

            if mode == .daily {
                store.recordDailyCompleted()
            }
        }

        if lastAnswer?.isCorrect == true {
            SoundPlayer.playCorrect()
        } else {
            SoundPlayer.playIncorrect()
        }
    }

    private func continueQuiz() {
        SoundPlayer.playSelect()

        if session.isLastQuestion {
            session.moveToNextQuestion()

            if mode == .normal {
                isNewHighScore = store.recordGameFinished(score: session.score)
            }

            SoundPlayer.playFinish()
            return
        }

        session.moveToNextQuestion()
        selectedIndex = nil
        lastAnswer = nil
        timeRemaining = session.currentQuestion?.difficulty.timeLimit ?? 20
    }

    private func restart() {
        let sourceQuestions = session.questions
        session = QuizSession(questions: sourceQuestions, questionLimit: sourceQuestions.count, shuffle: true)
        isNewHighScore = false
        selectedIndex = nil
        lastAnswer = nil
        timeRemaining = session.currentQuestion?.difficulty.timeLimit ?? 20
    }

    private func difficultyColor(_ difficulty: Difficulty) -> Color {
        switch difficulty {
        case .easy:
            return WineTheme.rose
        case .medium:
            return WineTheme.gold
        case .hard:
            return WineTheme.red
        }
    }
}

private struct ChoiceButton: View {
    enum State {
        case idle
        case selected
        case correct
        case incorrect
    }

    let letter: String
    let text: String
    let state: State
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Text(letter)
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(letterForeground)
                    .frame(width: 32, height: 32)
                    .background(letterBackground, in: Circle())

                Text(text)
                    .font(.body.weight(.medium))
                    .multilineTextAlignment(.leading)
                    .foregroundStyle(WineTheme.plum)
                    .frame(maxWidth: .infinity, alignment: .leading)

                Image(systemName: iconName)
                    .foregroundStyle(iconColor)
                    .frame(width: 22)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity)
            .background(backgroundColor, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .stroke(borderColor, lineWidth: state == .idle ? 1 : 1.6)
            }
        }
        .buttonStyle(.plain)
        .animation(.easeInOut(duration: 0.22), value: state)
    }

    private var iconName: String {
        switch state {
        case .idle:
            "circle"
        case .selected:
            "largecircle.fill.circle"
        case .correct:
            "checkmark.circle.fill"
        case .incorrect:
            "xmark.circle.fill"
        }
    }

    private var iconColor: Color {
        switch state {
        case .idle:
            WineTheme.muted
        case .selected:
            WineTheme.red
        case .correct:
            WineTheme.success
        case .incorrect:
            WineTheme.red
        }
    }

    private var letterForeground: Color {
        switch state {
        case .correct, .incorrect, .selected:
            .white
        case .idle:
            WineTheme.plum
        }
    }

    private var letterBackground: Color {
        switch state {
        case .idle:
            WineTheme.rose
        case .selected:
            WineTheme.red
        case .correct:
            WineTheme.success
        case .incorrect:
            WineTheme.red
        }
    }

    private var backgroundColor: Color {
        switch state {
        case .idle:
            WineTheme.card
        case .selected:
            WineTheme.gold.opacity(0.18)
        case .correct:
            WineTheme.success.opacity(0.16)
        case .incorrect:
            WineTheme.red.opacity(0.14)
        }
    }

    private var borderColor: Color {
        switch state {
        case .idle:
            WineTheme.hairline
        case .selected:
            WineTheme.gold
        case .correct:
            WineTheme.success
        case .incorrect:
            WineTheme.red
        }
    }
}

private struct AnswerExplanationView: View {
    let answer: AnswerRecord
    let action: () -> Void

    var body: some View {
        WinePanel {
            VStack(alignment: .leading, spacing: 14) {
                Label(resultTitle, systemImage: answer.isCorrect ? "checkmark.seal.fill" : "lightbulb.fill")
                    .font(.headline)
                    .foregroundStyle(answer.isCorrect ? WineTheme.success : WineTheme.red)

                Rectangle()
                    .fill(WineTheme.gold.opacity(0.7))
                    .frame(height: 1)

                Text("正解: \(answer.question.correctChoice)")
                    .font(.subheadline.bold())
                    .foregroundStyle(WineTheme.plum)

                if !answer.isCorrect {
                    Text("あなたの答え: \(answer.selectedText)")
                        .font(.subheadline)
                        .foregroundStyle(WineTheme.muted)
                }

                Text(answer.question.trivia)
                    .font(.body)
                    .foregroundStyle(WineTheme.plum.opacity(0.9))
                    .lineSpacing(4)

                if let title = answer.question.sourceTitle,
                   let address = answer.question.sourceURL, let url = URL(string: address) {
                    Link(destination: url) {
                        Label(title, systemImage: "book.closed")
                            .font(.caption.weight(.semibold))
                    }
                    .tint(WineTheme.red)
                }

                Button(action: action) {
                    Label("次へ", systemImage: "arrow.right")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(WinePrimaryButtonStyle())
                .accessibilityIdentifier("next_question_button")
            }
        }
    }

    private var resultTitle: String {
        if answer.isCorrect { return "正解です" }
        if answer.selectedIndex == nil { return "時間切れです" }
        return "答えを確認"
    }
}
