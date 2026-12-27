public import Buffer_Ring
public import Cardinal
public import Index
public import Memory
public import Ordinal
public import Queue

public struct Resequencer<Value: ~Copyable>: ~Copyable {
    public let window: Cardinal

    @usableFromInline
    var position: Ordinal?

    @usableFromInline
    var arrived: Cardinal

    @usableFromInline
    var slots: Queue<Value?>

    @inlinable
    public init(from first: Ordinal = .zero, window: Cardinal) {
        self.window = window
        self.position = first
        self.arrived = .zero
        self.slots = Queue()
    }
}

extension Resequencer: Sendable where Value: Sendable & ~Copyable {}

extension Resequencer where Value: ~Copyable {
    @inlinable
    public var next: Ordinal? { position }

    @inlinable
    public var count: Cardinal { arrived }

    @inlinable
    public var isEmpty: Bool { arrived == .zero }

    @inlinable
    public mutating func arrive(_ value: consuming Value, at position: Ordinal) throws(Error) {
        guard let next = self.position else { throw .behind }
        let offset: Cardinal
        do throws(Ordinal.Error) {
            offset = try next.distance.forward(to: position)
        } catch {
            throw .behind
        }
        guard offset < window else { throw .beyond }
        let slot = Index<Value?>(Ordinal(offset))
        while slots.count <= slot { slots.enqueue(nil) }
        var arriving: Value? = consume value
        let isStored = slots.withElement(mutatingAt: slot) { held in
            guard held == nil else { return false }
            swap(&held, &arriving)
            return true
        }
        guard isStored == true else { throw .waiting }
        arrived = arrived.add.saturating(.one)
    }

    @inlinable
    public mutating func release() -> Value? {
        guard let current = position, slots.peek({ $0 != nil }) == true, let value = slots.dequeue() else {
            return nil
        }
        do throws(Ordinal.Error) {
            position = try current.successor.exact()
        } catch {
            position = nil
        }
        arrived = arrived.subtract.saturating(.one)
        return value
    }
}
