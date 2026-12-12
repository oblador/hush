import Foundation

enum ContentBlockerEnabledState {
    case undetermined
    case disabled
    case enabled
    /// The state could not be read, e.g. Safari's content blocker service is unavailable.
    case unavailable
}

class AppState: ObservableObject {
    @Published var contentBlockerEnabledState: ContentBlockerEnabledState
    init(initialContentBlockerEnabledState:ContentBlockerEnabledState) {
        self.contentBlockerEnabledState = initialContentBlockerEnabledState
    }
}
