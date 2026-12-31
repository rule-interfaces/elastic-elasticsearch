public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Transform {
    public struct Preview: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Transform {
    public var preview: Elastic.Elasticsearch.Path.Transform.Preview { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Transform.Preview {
    public func get(
        timeout: String? = nil,
        dest: Elastic.Elasticsearch.TransformDestination? = nil,
        description: String? = nil,
        frequency: Elastic.Elasticsearch.Duration? = nil,
        pivot: Elastic.Elasticsearch.TransformPivot? = nil,
        source: Elastic.Elasticsearch.TransformSource? = nil,
        settings: Elastic.Elasticsearch.TransformSettings? = nil,
        sync: Elastic.Elasticsearch.TransformSyncContainer? = nil,
        retentionPolicy: Elastic.Elasticsearch.TransformRetentionPolicyContainer? = nil,
        latest: Elastic.Elasticsearch.TransformLatest? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Preview.Reply.GetQuery {
        try await self.contract.transform.preview.get(
            ElasticElasticsearchContracts8.Transform.Preview.RequestValues.GetQuery2(timeout: timeout),
            ElasticElasticsearchContracts8.Transform.Preview.RequestValues.GetQuery(
                dest: dest,
                description: description,
                frequency: frequency,
                pivot: pivot,
                source: source,
                settings: settings,
                sync: sync,
                retentionPolicy: retentionPolicy,
                latest: latest
            )
        )
    }

    public func callAsFunction(
        timeout: String? = nil,
        dest: Elastic.Elasticsearch.TransformDestination? = nil,
        description: String? = nil,
        frequency: Elastic.Elasticsearch.Duration? = nil,
        pivot: Elastic.Elasticsearch.TransformPivot? = nil,
        source: Elastic.Elasticsearch.TransformSource? = nil,
        settings: Elastic.Elasticsearch.TransformSettings? = nil,
        sync: Elastic.Elasticsearch.TransformSyncContainer? = nil,
        retentionPolicy: Elastic.Elasticsearch.TransformRetentionPolicyContainer? = nil,
        latest: Elastic.Elasticsearch.TransformLatest? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Preview.Reply.CallAsFunctionQuery {
        try await self.contract.transform.preview(
            ElasticElasticsearchContracts8.Transform.Preview.RequestValues.CallAsFunctionQuery2(timeout: timeout),
            ElasticElasticsearchContracts8.Transform.Preview.RequestValues.CallAsFunctionQuery(
                dest: dest,
                description: description,
                frequency: frequency,
                pivot: pivot,
                source: source,
                settings: settings,
                sync: sync,
                retentionPolicy: retentionPolicy,
                latest: latest
            )
        )
    }
}
