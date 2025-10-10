class AuditLog
  include Mongoid::Document
  include Mongoid::Timestamps
  include SimpleEnum::Mongoid

  field :entity_type, type: String
  field :entity_id, type: Integer
  as_enum :action_type, {
    create: 0,
    update: 1,
    delete: 2
  }, field: { type: Integer }
  field :details, type: String

  scope :filter_by_date, ->(created_date_gte, created_date_lte) {
    klass = self.all
    klass = where(:created_at.gte => created_date_gte.beginning_of_day) if created_date_gte
    klass = klass.where(:created_at.lte => created_date_lte.end_of_day) if created_date_lte
    klass.order(created_at: :asc)
  }
end
