public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path {
    public struct Mget: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var mget: Elastic.Elasticsearch.Path.Mget { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Mget {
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
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Mget.Reply.GetQuery {
        try await self.contract.mget.get(
            ElasticElasticsearchContracts4.Mget.RequestValues.GetQuery2(
                preference: preference,
                realtime: realtime,
                refresh: refresh,
                routing: routing,
                source: source,
                sourceExcludes: sourceExcludes,
                sourceIncludes: sourceIncludes,
                storedFields: storedFields
            ),
            ElasticElasticsearchContracts4.Mget.RequestValues.GetQuery(docs: docs, ids: ids)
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
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Mget.Reply.CallAsFunctionQuery {
        try await self.contract.mget(
            ElasticElasticsearchContracts4.Mget.RequestValues.CallAsFunctionQuery2(
                preference: preference,
                realtime: realtime,
                refresh: refresh,
                routing: routing,
                source: source,
                sourceExcludes: sourceExcludes,
                sourceIncludes: sourceIncludes,
                storedFields: storedFields
            ),
            ElasticElasticsearchContracts4.Mget.RequestValues.CallAsFunctionQuery(docs: docs, ids: ids)
        )
    }
}
