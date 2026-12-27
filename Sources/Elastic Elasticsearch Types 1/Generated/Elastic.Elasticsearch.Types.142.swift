public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IlmExplainLifecycleLifecycleExplainUnmanaged: Hashable, Sendable, JSON.Coded {
        public var index: String
        public let managed: Elastic.Elasticsearch.IlmExplainLifecycleLifecycleExplainUnmanaged.Managed
        public var unmanagedReason: String?

        public init(index: String, unmanagedReason: String? = nil) {
            self.index = index
            self.unmanagedReason = unmanagedReason
            self.managed = .`false`
        }

        private init(index: String, managed: Elastic.Elasticsearch.IlmExplainLifecycleLifecycleExplainUnmanaged.Managed, unmanagedReason: String?) {
            self.index = index
            self.managed = managed
            self.unmanagedReason = unmanagedReason
        }
    }
}

extension Elastic.Elasticsearch.IlmExplainLifecycleLifecycleExplainUnmanaged.Managed {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.IlmExplainLifecycleLifecycleExplainUnmanaged {
    public enum Managed: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `false`
    }
}
