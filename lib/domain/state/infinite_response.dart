class InfiniteResponse<T> {
  Meta? meta;
  List<T>? data;

  InfiniteResponse({this.meta, this.data});

  factory InfiniteResponse.fromJson(Map<String, dynamic> json, {required List<T> data}) {
    return InfiniteResponse(
      meta: json['meta'] != null ? Meta.fromJson(json['meta']) : null,
      data: data,
    );
  }
}

class Pager {
  int? currentPage;
  String? totalItems;
  int? totalPages;
  int? itemsPerPage;

  Pager({this.currentPage, this.totalItems, this.totalPages, this.itemsPerPage});

  Pager.fromJson(Map<String, dynamic> json) {
    currentPage = json['current_page'];

    totalItems = json['total_items'].toString();
    totalPages = json['total_pages'];
    itemsPerPage = json['items_per_page'];
  }
}

class Meta {
  int? total;
  int? perPage;
  int? currentPage;
  int? lastPage;
  int? firstPage;
  String? firstPageUrl;
  String? lastPageUrl;
  String? nextPageUrl;
  String? previousPageUrl;

  Meta(
      {this.total,
        this.perPage,
        this.currentPage,
        this.lastPage,
        this.firstPage,
        this.firstPageUrl,
        this.lastPageUrl,
        this.nextPageUrl,
        this.previousPageUrl});

  Meta.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    perPage = json['perPage'];
    currentPage = json['currentPage'];
    lastPage = json['lastPage'];
    firstPage = json['firstPage'];
    firstPageUrl = json['firstPageUrl'];
    lastPageUrl = json['lastPageUrl'];
    nextPageUrl = json['nextPageUrl'];
    previousPageUrl = json['previousPageUrl'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['total'] = total;
    data['perPage'] = perPage;
    data['currentPage'] = currentPage;
    data['lastPage'] = lastPage;
    data['firstPage'] = firstPage;
    data['firstPageUrl'] = firstPageUrl;
    data['lastPageUrl'] = lastPageUrl;
    data['nextPageUrl'] = nextPageUrl;
    data['previousPageUrl'] = previousPageUrl;
    return data;
  }
}
