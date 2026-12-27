public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.DataStream.Item {
    public struct Lifecycle: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.DataStream.Item {
    public var lifecycle: Elastic.Elasticsearch.Path.DataStream.Item.Lifecycle { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.DataStream.Item.Lifecycle {
    public func get(
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        includeDefaults: Bool? = nil,
        masterTimeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Lifecycle.Reply.Get {
        try await self.contract.dataStream.lifecycle.get(
            name: self.name,
            ElasticElasticsearchContracts3.DataStream.Lifecycle.Request.GetQuery(expandWildcards: expandWildcards, includeDefaults: includeDefaults, masterTimeout: masterTimeout)
        )
    }

    public func replace(
        _ query: ElasticElasticsearchContracts3.DataStream.Lifecycle.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts3.DataStream.Lifecycle.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.dataStream.lifecycle.replace(name: self.name, query, request)
    }

    public func delete(
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        masterTimeout: String? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.dataStream.lifecycle.delete(
            name: self.name,
            ElasticElasticsearchContracts3.DataStream.Lifecycle.Request.DeleteQuery(expandWildcards: expandWildcards, masterTimeout: masterTimeout, timeout: timeout)
        )
    }
}
