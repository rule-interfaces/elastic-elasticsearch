public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesShardStoresShardStore: Hashable, Sendable, JSON.Coded {
        public var allocation: Elastic.Elasticsearch.IndicesShardStoresShardStore.Allocation
        public var allocationId: String?
        public var storeException: Elastic.Elasticsearch.IndicesShardStoresShardStoreException?
        @Rest
        public var additional: [String: Elastic.Elasticsearch.IndicesShardStoresShardStoreNode]

        public init(
            allocation: Elastic.Elasticsearch.IndicesShardStoresShardStore.Allocation,
            allocationId: String? = nil,
            storeException: Elastic.Elasticsearch.IndicesShardStoresShardStoreException? = nil,
            additional: [String: Elastic.Elasticsearch.IndicesShardStoresShardStoreNode] = [:]
        ) {
            self.allocation = allocation
            self.allocationId = allocationId
            self.storeException = storeException
            self.additional = additional
        }
    }
}

extension Elastic.Elasticsearch.IndicesShardStoresShardStore.Allocation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "primary": .primary
            case "replica": .replica
            case "unused": .unused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .primary: "primary"
        case .replica: "replica"
        case .unused: "unused"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesShardStoresShardStore {
    public enum Allocation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case primary
        case replica
        case unused
        case other(String)
    }
}
