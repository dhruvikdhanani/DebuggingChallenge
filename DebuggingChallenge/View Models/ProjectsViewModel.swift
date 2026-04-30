import Combine
import SwiftUI

class ProjectsViewModel: ObservableObject {
    @Published var projects: [Project] = []
    @Published var isLoading: Bool = false
    let projectService: ProjectService

    init(projectService: ProjectService) {
        self.projectService = projectService
    }

    func loadProjects() {
        DispatchQueue.main.async { [weak self] in
            Task {
                self?.isLoading = true
                let fetchedProjects = await self?.projectService.fetchProjects()
                self?.projects = fetchedProjects ?? []
                self?.isLoading = false
            }
        }
    }
}
