public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Item.Cache {
    public struct Clear: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Cache {
    public var clear: Elastic.Elasticsearch.Path.Item.Cache.Clear { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Cache.Clear {
    public func callAsFunction(
        index: Elastic.Elasticsearch.IndicesForm? = nil,
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        fielddata: Bool? = nil,
        fields: Elastic.Elasticsearch.FieldsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        query: Bool? = nil,
        request: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ShardsOperationResponseBase {
        try await self.contract.cache.clear(
            index: self.index,
            ElasticElasticsearchContracts3.Cache.Clear.RequestValues.CallAsFunctionIndexQuery(
                index: index,
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                fielddata: fielddata,
                fields: fields,
                ignoreUnavailable: ignoreUnavailable,
                query: query,
                request: request
            )
        )
    }
}
