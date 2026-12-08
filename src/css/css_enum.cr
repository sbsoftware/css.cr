macro css_enum(name, &blk)
  module ::CSS::Enums
    enum {{name}}
      def to_css_value
        String.build do |str|
          to_s(str)
        end.underscore.gsub('_', '-')
      end

      # Enum blocks may override the default serializer.
      {{blk.body}}
    end
  end
end
