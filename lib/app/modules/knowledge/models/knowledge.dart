class Knowledge {
  Knowledge({
    this.knowledgesId,
    this.knowledgesTitle,
    this.knowledgesDateTimeLaunch,
    this.knowledgesAuthor,
    this.knowledgesView,
    this.knowledgesCoverImage,
    this.knowledgesContent,
    this.postGalleryId,
    this.knowledgesPdf,
    this.knowledgesImages,
  });

  Knowledge.fromJson(dynamic json) {
    knowledgesId = json['knowledges_id'];
    knowledgesTitle = json['knowledges_title'];
    knowledgesDateTimeLaunch = json['knowledges_date_time_launch'];
    knowledgesAuthor = json['knowledges_author'];
    knowledgesView = json['knowledges_view'];
    knowledgesCoverImage = json['knowledges_cover_image'];
    knowledgesContent = json['knowledges_content'];
    postGalleryId = json['post_gallery_id'];
    if (json['knowledges_pdf'] != null) {
      knowledgesPdf = [];
      json['knowledges_pdf'].forEach((v) {
        knowledgesPdf?.add(KnowledgesPdf.fromJson(v));
      });
    }
    if (json['knowledges_images'] != null) {
      knowledgesImages = [];
      json['knowledges_images'].forEach((v) {
        knowledgesImages?.add(KnowledgesImages.fromJson(v));
      });
    }
  }
  String? knowledgesId;
  String? knowledgesTitle;
  String? knowledgesDateTimeLaunch;
  String? knowledgesAuthor;
  String? knowledgesView;
  String? knowledgesCoverImage;
  String? knowledgesContent;
  String? postGalleryId;
  List<KnowledgesPdf>? knowledgesPdf;
  List<KnowledgesImages>? knowledgesImages;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['knowledges_id'] = knowledgesId;
    map['knowledges_title'] = knowledgesTitle;
    map['knowledges_date_time_launch'] = knowledgesDateTimeLaunch;
    map['knowledges_author'] = knowledgesAuthor;
    map['knowledges_view'] = knowledgesView;
    map['knowledges_cover_image'] = knowledgesCoverImage;
    map['knowledges_content'] = knowledgesContent;
    map['post_gallery_id'] = postGalleryId;
    if (knowledgesPdf != null) {
      map['knowledges_pdf'] = knowledgesPdf?.map((v) => v.toJson()).toList();
    }
    if (knowledgesImages != null) {
      map['knowledges_images'] = knowledgesImages?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class KnowledgesImages {
  KnowledgesImages({
    this.imageId,
    this.imageFile,
  });

  KnowledgesImages.fromJson(dynamic json) {
    imageId = json['image_id'];
    imageFile = json['image_file'];
  }
  String? imageId;
  String? imageFile;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['image_id'] = imageId;
    map['image_file'] = imageFile;
    return map;
  }
}

class KnowledgesPdf {
  KnowledgesPdf({
    this.pdfId,
    this.pdfName,
    this.pdfPath,
  });

  KnowledgesPdf.fromJson(dynamic json) {
    pdfId = json['pdf_id'];
    pdfName = json['pdf_name'];
    pdfPath = json['pdf_path'];
  }
  String? pdfId;
  String? pdfName;
  String? pdfPath;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['pdf_id'] = pdfId;
    map['pdf_name'] = pdfName;
    map['pdf_path'] = pdfPath;
    return map;
  }
}
