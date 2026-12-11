import Buffer_Ring
public import Cardinal
import Index
import Memory
public import Ordinal
import Queue

public struct Resequencer<Value: ~Copyable>: ~Copyable {
    public let window: Cardinal

    public private(set) var next: Ordinal?

    public private(set) var count: Cardinal

    private var slots: Queue<Value?>

    public init(from first: Ordinal = .zero, window: Cardinal) {
        self.window = window
        self.next = first
        self.count = .zero
        self.slots = Queue()
    }
}

extension Resequencer: Sendable where Value: Sendable & ~Copyable {}

extension Resequencer where Value: ~Copyable {
    public var isEmpty: Bool { count == .zero }

    public mutating func arrive(_ value: consuming Value, at position: Ordinal) throws(Error) {
        guard let next else { throw .behind }
        let offset: Cardinal
        do throws(Ordinal.Error) {
            offset = try next.distance.forward(to: position)
        } catch {
            throw .behind
        }
        guard offset < window else { throw .beyond }
        let slot = Index<Value?>(Ordinal(offset))
        while slots.count <= slot { slots.enqueue(nil) }
        guard slots[slot] == nil else { throw .waiting }
        slots[slot] = consume value
        count += .one
    }

    public mutating func release() -> Value? {
        guard let position = next, slots.peek({ $0 != nil }) == true, let value = slots.dequeue() else {
            return nil
        }
        do throws(Ordinal.Error) {
            next = try position.successor.exact()
        } catch {
            next = nil
        }
        count = count.subtract.saturating(.one)
        return value
    }
}
