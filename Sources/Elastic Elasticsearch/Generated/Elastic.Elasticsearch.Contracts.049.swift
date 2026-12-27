public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path {
    public struct SearchShards: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var searchShards: Elastic.Elasticsearch.Path.SearchShards { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.SearchShards {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        local: Bool? = nil,
        masterTimeout: String? = nil,
        preference: String? = nil,
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.SearchShards.Reply.GetQuery {
        try await self.contract.searchShards.get(
            ElasticElasticsearchContracts6.SearchShards.RequestValues.GetQuery(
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
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.SearchShards.Reply.CallAsFunctionQuery {
        try await self.contract.searchShards(
            ElasticElasticsearchContracts6.SearchShards.RequestValues.CallAsFunctionQuery(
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
