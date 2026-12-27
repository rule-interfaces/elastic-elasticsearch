public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Item {
    public struct SearchShards: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var searchShards: Elastic.Elasticsearch.Path.Item.SearchShards { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.SearchShards {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        local: Bool? = nil,
        masterTimeout: String? = nil,
        preference: String? = nil,
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.SearchShards.Reply.GetIndex {
        try await self.contract.searchShards.get(
            index: self.index,
            ElasticElasticsearchContracts6.SearchShards.RequestValues.GetIndexQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                local: local,
                masterTimeout: masterTimeout,
                preference: preference,
                routing: routing
            )
        )
    }

    public func callAsFunction(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        local: Bool? = nil,
        masterTimeout: String? = nil,
        preference: String? = nil,
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.SearchShards.Reply.CallAsFunctionIndex {
        try await self.contract.searchShards(
            index: self.index,
            ElasticElasticsearchContracts6.SearchShards.RequestValues.CallAsFunctionIndexQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                local: local,
                masterTimeout: masterTimeout,
                preference: preference,
                routing: routing
            )
        )
    }
}
