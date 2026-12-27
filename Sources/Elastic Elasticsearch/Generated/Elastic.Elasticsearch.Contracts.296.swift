public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5

extension Elastic.Elasticsearch.Path.Item {
    public struct FieldUsageStats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var fieldUsageStats: Elastic.Elasticsearch.Path.Item.FieldUsageStats { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.FieldUsageStats {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        fields: Elastic.Elasticsearch.FieldsForm? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesFieldUsageStatsFieldsUsageBody {
        try await self.contract.fieldUsageStats.get(
            index: self.index,
            ElasticElasticsearchContracts3.FieldUsageStats.Request.GetQuery(allowNoIndices: allowNoIndices, expandWildcards: expandWildcards, ignoreUnavailable: ignoreUnavailable, fields: fields)
        )
    }
}
