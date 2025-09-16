class Prescription < ApplicationRecord
  RX_FIELDS = %w[
    SPH
    CYL
    AXIS
    PRISM
    DVA
    ADD
    NVA
    PD
    PH
    SH
  ].freeze

  POSITION_OF_WEAR = {
    "PT" => "Pantoscopic Tilt",
    "VD" => "Vertex Distance",
    "CR" => "Corridor",
    "WA" => "Wrap Angle",
    "WD" => "Working Distance"
}.freeze

  UNAIDED_VA = {
    "DVA" => "Unaided DVA",
    "PH" => "PH/+1.00",
    "NVA" => "Unaided NVA"
  }.freeze

  belongs_to :customer
  enum :dominant_eye, [ :left, :right ]

  # Backward/forward compatibility for rx_number/pg_number/so_number naming
  def rx_number
    self[:rx_number] || self[:rx_no]
  end

  def rx_number=(value)
    if has_attribute?(:rx_number)
      self[:rx_number] = value
    else
      self[:rx_no] = value
    end
  end

  def pg_number
    self[:pg_number] || self[:pg_no]
  end

  def pg_number=(value)
    if has_attribute?(:pg_number)
      self[:pg_number] = value
    else
      self[:pg_no] = value
    end
  end

  def so_number
    self[:so_number] || self[:so_no]
  end

  def so_number=(value)
    if has_attribute?(:so_number)
      self[:so_number] = value
    else
      self[:so_no] = value
    end
  end
end
