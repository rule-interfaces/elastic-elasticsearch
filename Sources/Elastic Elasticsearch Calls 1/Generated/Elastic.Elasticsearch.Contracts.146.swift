public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path {
    public struct DataStream: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var dataStream: Elastic.Elasticsearch.Path.DataStream { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.DataStream {
    public func get(
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        includeDefaults: Bool? = nil,
        masterTimeout: String? = nil,
        verbose: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Reply.GetQuery {
        try await self.contract.dataStream.get(
            ElasticElasticsearchContracts3.DataStream.Request.GetQuery(expandWildcards: expandWildcards, includeDefaults: includeDefaults, masterTimeout: masterTimeout, verbose: verbose)
        )
    }
}
