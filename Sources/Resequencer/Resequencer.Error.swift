extension Resequencer where Value: ~Copyable {
    public enum Error: Swift.Error, Hashable {
        case behind
        case waiting
        case beyond
    }
}
