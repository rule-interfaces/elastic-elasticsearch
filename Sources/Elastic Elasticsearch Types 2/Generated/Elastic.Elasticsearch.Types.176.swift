public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeAttributes: Hashable, Sendable, JSON.Coded {
        public var attributes: [String: String]
        public var ephemeralId: String
        public var name: String
        public var transportAddress: String
        public var id: String?

        public init(attributes: [String: String], ephemeralId: String, name: String, transportAddress: String, id: String? = nil) {
            self.attributes = attributes
            self.ephemeralId = ephemeralId
            self.name = name
            self.transportAddress = transportAddress
            self.id = id
        }
    }
}
