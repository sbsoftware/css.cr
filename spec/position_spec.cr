require "./spec_helper"

module CSS::PositionSpec
  class Style < CSS::Stylesheet
    rule div do
      position :absolute
      top 10.px
      inset_block_start 10.px
      bottom 10.px
      inset_block_end 10.px
      left 50.px
      inset_inline_start 50.px
      right 50.px
      inset_inline_end 50.px
      inset 10.px, 50.px, 50.px, 10.px
    end

    rule article do
      position :fixed
      inset_inline 10.px
      inset_block 10.px
      inset 10.px, 10.px, 10.px
    end

    rule aside do
      position :relative
      inset_inline 5.px, 10.px
      inset_block 10.px, 5.px
      inset 10.px, 5.px
    end

    rule header do
      position :sticky
      inset 10.px
    end

    rule button do
      anchor_name :context_menu
      anchor_scope :my_anchor
      anchor_scope "other-anchor"
      anchor_scope :all
      anchor_scope :none
    end

    rule ".popup" do
      position :absolute
      position_anchor :context_menu
      position_area :block_end, :span_inline_end
      top anchor(:context_menu, :bottom, 8.px)
      left anchor(:right)
      position_try_fallbacks CSS::AnchorName.new(:above), :flip_block, :flip_inline, :flip_block_flip_inline
      position_try_fallbacks :my_fallback, :flip_block_flip_inline
      position_try_fallbacks :flip_inline_flip_block, :flip_start_flip_block, :flip_block_flip_start, :flip_start_flip_inline, :flip_inline_flip_start, important: true
      position_try_order :most_block_size
      position_visibility :anchors_visible
    end

    position_try :above do
      position_area :block_start
      margin_bottom 8.px
    end
  end

  describe "Style.to_s" do
    it "should return the correct CSS" do
      expected = <<-CSS
      div {
        position: absolute;
        top: 10px;
        inset-block-start: 10px;
        bottom: 10px;
        inset-block-end: 10px;
        left: 50px;
        inset-inline-start: 50px;
        right: 50px;
        inset-inline-end: 50px;
        inset: 10px 50px 50px 10px;
      }

      article {
        position: fixed;
        inset-inline: 10px;
        inset-block: 10px;
        inset: 10px 10px 10px;
      }

      aside {
        position: relative;
        inset-inline: 5px 10px;
        inset-block: 10px 5px;
        inset: 10px 5px;
      }

      header {
        position: sticky;
        inset: 10px;
      }

      button {
        anchor-name: --context-menu;
        anchor-scope: --my-anchor;
        anchor-scope: --other-anchor;
        anchor-scope: all;
        anchor-scope: none;
      }

      .popup {
        position: absolute;
        position-anchor: --context-menu;
        position-area: block-end span-inline-end;
        top: anchor(--context-menu bottom, 8px);
        left: anchor(right);
        position-try-fallbacks: --above, flip-block, flip-inline, flip-block flip-inline;
        position-try-fallbacks: --my-fallback, flip-block flip-inline;
        position-try-fallbacks: flip-inline flip-block, flip-start flip-block, flip-block flip-start, flip-start flip-inline, flip-inline flip-start !important;
        position-try-order: most-block-size;
        position-visibility: anchors-visible;
      }

      @position-try --above {
        position-area: block-start;
        margin-bottom: 8px;
      }
      CSS

      Style.to_s.should eq(expected)
    end
  end
end
