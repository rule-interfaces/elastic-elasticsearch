public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Item {
    public struct Mget: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var mget: Elastic.Elasticsearch.Path.Item.Mget { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Mget {
    public func get(
        preference: String? = nil,
        realtime: Bool? = nil,
        refresh: Bool? = nil,
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
        source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
        sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
        sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
        storedFields: Elastic.Elasticsearch.FieldsForm? = nil,
        docs: [Elastic.Elasticsearch.MgetOperation]? = nil,
        ids: Elastic.Elasticsearch.Ids? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Mget.Reply.GetIndex {
        try await self.contract.mget.get(
            index: self.index,
            ElasticElasticsearchContracts4.Mget.RequestValues.GetIndexQuery(
                preference: preference,
                realtime: realtime,
                refresh: refresh,
                routing: routing,
                source: source,
                sourceExcludes: sourceExcludes,
                sourceIncludes: sourceIncludes,
                storedFields: storedFields
            ),
            ElasticElasticsearchContracts4.Mget.RequestValues.GetIndex(docs: docs, ids: ids)
        )
    }

    public func callAsFunction(
        preference: String? = nil,
        realtime: Bool? = nil,
        refresh: Bool? = nil,
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
        source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
        sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
        sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
        storedFields: Elastic.Elasticsearch.FieldsForm? = nil,
        docs: [Elastic.Elasticsearch.MgetOperation]? = nil,
        ids: Elastic.Elasticsearch.Ids? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Mget.Reply.CallAsFunctionIndex {
        try await self.contract.mget(
            index: self.index,
            ElasticElasticsearchContracts4.Mget.RequestValues.CallAsFunctionIndexQuery(
                preference: preference,
                realtime: realtime,
                refresh: refresh,
                routing: routing,
                source: source,
                sourceExcludes: sourceExcludes,
                sourceIncludes: sourceIncludes,
                storedFields: storedFields
            ),
            ElasticElasticsearchContracts4.Mget.RequestValues.CallAsFunctionIndex(docs: docs, ids: ids)
        )
    }
}
