public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesIndexRouting: Hashable, Sendable, JSON.Coded {
        public var allocation: Elastic.Elasticsearch.IndicesIndexRoutingAllocation?
        public var rebalance: Elastic.Elasticsearch.IndicesIndexRoutingRebalance?

        public init(allocation: Elastic.Elasticsearch.IndicesIndexRoutingAllocation? = nil, rebalance: Elastic.Elasticsearch.IndicesIndexRoutingRebalance? = nil) {
            self.allocation = allocation
            self.rebalance = rebalance
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesIndexSettingsUnassigned: Hashable, Sendable, JSON.Coded {
        public var nodeLeft: Elastic.Elasticsearch.IndicesIndexSettingsUnassignedNodeLeft?

        public init(nodeLeft: Elastic.Elasticsearch.IndicesIndexSettingsUnassignedNodeLeft? = nil) {
            self.nodeLeft = nodeLeft
        }
    }
}
