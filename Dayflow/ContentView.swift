import SwiftUI

private enum Palette {
    static let navy = Color(red: 30/255, green: 58/255, blue: 138/255)
    static let blue = Color(red: 37/255, green: 99/255, blue: 235/255)
    static let ink = Color(red: 30/255, green: 41/255, blue: 59/255)
    static let muted = Color(red: 100/255, green: 116/255, blue: 139/255)
    static let canvas = Color(red: 245/255, green: 247/255, blue: 251/255)
}

struct ContentView: View {
    @EnvironmentObject private var store: TaskStore
    @State private var newTask = ""

    var body: some View {
        ZStack {
            Palette.canvas.ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    header
                    VStack(alignment: .leading, spacing: 22) {
                        progressCard
                        Text("Today's tasks")
                            .font(.system(size: 21, weight: .bold, design: .rounded))
                            .foregroundStyle(Palette.ink)
                            .padding(.bottom, -12)
                        if store.tasks.isEmpty {
                            Text("No tasks yet. Add one below to get started.")
                                .font(.system(size: 15))
                                .foregroundStyle(Palette.muted)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(18)
                                .background(.white, in: RoundedRectangle(cornerRadius: 16))
                        } else {
                            VStack(spacing: 10) {
                                ForEach(store.tasks) { task in taskRow(task) }
                            }
                        }
                        addCard
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 32)
                }
            }
            .ignoresSafeArea(edges: .top)
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("DAYFLOW  •  TASK PLANNER")
                .font(.system(size: 11, weight: .bold, design: .rounded))
                .tracking(1.2)
                .foregroundStyle(Color(red: 191/255, green: 219/255, blue: 254/255))
            Text("Make today\ncount.")
                .font(.system(size: 35, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
                .fixedSize(horizontal: false, vertical: true)
            Text("A simple space for your next steps.")
                .font(.system(size: 15))
                .foregroundStyle(Color(red: 219/255, green: 234/255, blue: 254/255))
        }
        .padding(.horizontal, 24)
        .padding(.top, 64)
        .padding(.bottom, 26)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Palette.navy)
    }

    private var progressCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("YOUR PROGRESS")
                .font(.system(size: 11, weight: .bold, design: .rounded))
                .tracking(1)
                .foregroundStyle(Palette.muted)
            Text("\(store.completedCount) of \(store.tasks.count) tasks completed")
                .font(.system(size: 18, weight: .bold, design: .rounded))
                .foregroundStyle(Palette.ink)
            ProgressView(value: store.tasks.isEmpty ? 0 : Double(store.completedCount), total: Double(max(store.tasks.count, 1)))
                .tint(Palette.blue)
                .padding(.top, 3)
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white, in: RoundedRectangle(cornerRadius: 18))
    }

    private func taskRow(_ task: TaskItem) -> some View {
        HStack(spacing: 12) {
            Button { store.toggle(task) } label: {
                Image(systemName: task.isComplete ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 23))
                    .foregroundStyle(task.isComplete ? Color.green : Color.gray.opacity(0.6))
            }
            .buttonStyle(.plain)
            Text(task.title)
                .font(.system(size: 15, weight: task.isComplete ? .regular : .medium))
                .foregroundStyle(task.isComplete ? Palette.muted : Palette.ink)
                .strikethrough(task.isComplete)
                .frame(maxWidth: .infinity, alignment: .leading)
            Button(role: .destructive) { store.delete(task) } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(Palette.muted.opacity(0.8))
                    .frame(width: 34, height: 40)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Delete \(task.title)")
        }
        .padding(.leading, 14)
        .padding(.trailing, 8)
        .padding(.vertical, 7)
        .background(.white, in: RoundedRectangle(cornerRadius: 15))
    }

    private var addCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Add a task")
                .font(.system(size: 16, weight: .bold, design: .rounded))
                .foregroundStyle(Palette.ink)
            TextField("What needs to get done?", text: $newTask)
                .textInputAutocapitalization(.sentences)
                .submitLabel(.done)
                .onSubmit(addTask)
                .padding(.horizontal, 13)
                .frame(height: 50)
                .background(Palette.canvas, in: RoundedRectangle(cornerRadius: 12))
            Button(action: addTask) {
                Label("Add task", systemImage: "plus")
                    .font(.system(size: 15, weight: .semibold))
                    .frame(maxWidth: .infinity)
                    .frame(height: 48)
                    .foregroundStyle(.white)
                    .background(Palette.blue, in: RoundedRectangle(cornerRadius: 12))
            }
            .buttonStyle(.plain)
        }
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 18))
    }

    private func addTask() {
        store.add(newTask)
        newTask = ""
        hideKeyboard()
    }

    private func hideKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}

#Preview {
    ContentView().environmentObject(TaskStore())
}
