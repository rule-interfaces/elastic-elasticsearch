public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IlmMoveToStepStepKey: Hashable, Sendable, JSON.Coded {
        public var phase: String
        public var action: String?
        public var name: String?

        public init(phase: String, action: String? = nil, name: String? = nil) {
            self.phase = phase
            self.action = action
            self.name = name
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesAddBlockAddIndicesBlockStatus: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var blocked: Bool

        public init(name: String, blocked: Bool) {
            self.name = name
            self.blocked = blocked
        }
    }
}
