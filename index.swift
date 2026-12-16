import Foundation

enum TaskPriority: String {
    case low = "Low"
    case medium = "Medium"
    case high = "High"
}

enum TaskStatus {
    case pending
    case inProgress
    case completed
}

class Task {
    let id: Int
    var title: String
    var description: String
    var priority: TaskPriority
    var status: TaskStatus

    init(
        id: Int,
        title: String,
        description: String,
        priority: TaskPriority
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.priority = priority
        self.status = .pending
    }

    func completeTask() {
        status = .completed
        print("Task '\(title)' completed!")
    }

    func startTask() {
        status = .inProgress
        print("Task '\(title)' started!")
    }

    func displayTask() {
        print("""
        
        --------------------------
        Task ID: \(id)
        Title: \(title)
        Description: \(description)
        Priority: \(priority.rawValue)
        Status: \(status)
        --------------------------
        """)
    }
}

class TaskManager {

    private var tasks: [Task] = []

    func addTask(_ task: Task) {
        tasks.append(task)
        print("Task added successfully!")
    }

    func removeTask(withID id: Int) {
        tasks.removeAll { $0.id == id }
        print("Task removed successfully!")
    }

    func findTask(withID id: Int) -> Task? {
        return tasks.first { $0.id == id }
    }

    func showAllTasks() {
        if tasks.isEmpty {
            print("No tasks available.")
            return
        }

        for task in tasks {
            task.displayTask()
        }
    }

    func showCompletedTasks() {
        let completedTasks = tasks.filter {
            $0.status == .completed
        }

        for task in completedTasks {
            task.displayTask()
        }
    }

    func showHighPriorityTasks() {
        let highPriorityTasks = tasks.filter {
            $0.priority == .high
        }

        for task in highPriorityTasks {
            task.displayTask()
        }
    }

    func getTotalTasks() -> Int {
        return tasks.count
    }

    func getCompletedTasksCount() -> Int {
        return tasks.filter {
            $0.status == .completed
        }.count
    }
}

let manager = TaskManager()

let task1 = Task(
    id: 1,
    title: "Learn Swift",
    description: "Study Swift fundamentals and OOP",
    priority: .high
)

let task2 = Task(
    id: 2,
    title: "Build a Website",
    description: "Create a responsive website",
    priority: .medium
)

let task3 = Task(
    id: 3,
    title: "Learn Algorithms",
    description: "Practice arrays and sorting algorithms",
    priority: .high
)

manager.addTask(task1)
manager.addTask(task2)
manager.addTask(task3)

task1.startTask()
task1.completeTask()

task2.startTask()

print("\n========== ALL TASKS ==========")
manager.showAllTasks()

print("\n========== COMPLETED TASKS ==========")
manager.showCompletedTasks()

print("\n========== HIGH PRIORITY TASKS ==========")
manager.showHighPriorityTasks()

print("\n========== STATISTICS ==========")

print("Total Tasks: \(manager.getTotalTasks())")

print("Completed Tasks: \(manager.getCompletedTasksCount())")

print("""
    
    Application finished successfully!
    """)