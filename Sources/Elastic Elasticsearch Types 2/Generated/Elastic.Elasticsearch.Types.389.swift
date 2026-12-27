public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoSettingsNode: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var attr: [String: JSON]
        public var maxLocalStorageNodes: String?

        public init(name: String, attr: [String: JSON], maxLocalStorageNodes: String? = nil) {
            self.name = name
            self.attr = attr
            self.maxLocalStorageNodes = maxLocalStorageNodes
        }
    }
}
