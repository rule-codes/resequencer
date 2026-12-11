extension Resequencer where Value: ~Copyable {
    public enum Error: Swift.Error, Hashable, Sendable {
        case behind
        case waiting
        case beyond
    }
}
