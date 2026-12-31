public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Item.Mapping {
    public struct Fields: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
        package let fields: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Mapping {
    public func fields(_ fields: String) -> Elastic.Elasticsearch.Path.Item.Mapping.Fields { .init(contract: contract, index: index, fields: fields) }
}

extension Elastic.Elasticsearch.Path.Item.Mapping.Fields {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        includeDefaults: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesGetFieldMappingTypeFieldMappings] {
        try await self.contract.mapping.field.get(
            index: self.index,
            fields: self.fields,
            ElasticElasticsearchContracts3.Mapping.Field.Request.GetIndexQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                includeDefaults: includeDefaults
            )
        )
    }
}
