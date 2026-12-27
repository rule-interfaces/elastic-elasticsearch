public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON

extension Elastic.Elasticsearch {
    public enum WatcherScheduleTimeOfDay: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case watcherHourAndMinute(Elastic.Elasticsearch.WatcherHourAndMinute)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.WatcherScheduleTimeOfDay {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["hour", "minute"]) { return .watcherHourAndMinute(try Elastic.Elasticsearch.WatcherHourAndMinute.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .watcherHourAndMinute(let value): try Elastic.Elasticsearch.WatcherHourAndMinute.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
