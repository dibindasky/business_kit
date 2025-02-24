class FolderTaskSearchQuery {
  int? page;
  int? pageSize;
  String? searchTerm;
  String? folderId;
  String? innerFolderId;

  FolderTaskSearchQuery({
    this.page,
    this.pageSize,
    this.searchTerm,
    this.folderId,
    this.innerFolderId,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};

    if (page != null) data['page'] = page;
    if (pageSize != null) data['page_size'] = pageSize;
    if (searchTerm != null && searchTerm!.isNotEmpty) {
      data['search_term'] = searchTerm;
    }
    if (folderId != null && folderId!.isNotEmpty) {
      data['folder_id'] = folderId;
    }
    if (innerFolderId != null && innerFolderId!.isNotEmpty) {
      data['inner_folder_id'] = innerFolderId;
    }
    return data;
  }
}
