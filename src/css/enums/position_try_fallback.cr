css_enum PositionTryFallback do
  FlipBlock
  FlipInline
  FlipStart
  FlipBlockFlipInline
  FlipInlineFlipBlock
  FlipStartFlipBlock
  FlipBlockFlipStart
  FlipStartFlipInline
  FlipInlineFlipStart
end

enum CSS::Enums::PositionTryFallback
  def to_css_value
    # Each flip keyword remains hyphenated, while combined keywords need spaces.
    to_s.underscore.gsub('_', '-').gsub("-flip-", " flip-")
  end
end
