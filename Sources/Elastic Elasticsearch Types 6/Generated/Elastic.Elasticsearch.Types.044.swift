public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch {
    public enum MsearchTemplateRequestItem: Hashable, Sendable, JSON.Coded {
        indirect case msearchMultisearchHeader(Elastic.Elasticsearch.MsearchMultisearchHeader)
        indirect case msearchTemplateTemplateConfig(Elastic.Elasticsearch.MsearchTemplateTemplateConfig)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.MsearchTemplateRequestItem {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .msearchMultisearchHeader(try Elastic.Elasticsearch.MsearchMultisearchHeader.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .msearchTemplateTemplateConfig(try Elastic.Elasticsearch.MsearchTemplateTemplateConfig.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .msearchMultisearchHeader(let value): try Elastic.Elasticsearch.MsearchMultisearchHeader.coder.json(value)
                case .msearchTemplateTemplateConfig(let value): try Elastic.Elasticsearch.MsearchTemplateTemplateConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
