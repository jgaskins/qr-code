# https://github.com/samvincent/rqrcode-rails3
# https://github.com/whomwah/rqrcode/blob/master/lib/rqrcode/export/svg.rb
class QRCode
  def to_svg(
    offset : Int = 0,
    color : String = "000",
    shape_rendering : String = "crispEdges",
    module_size : Int = 11,
    standalone : Bool = true,
    fill : String? = "fff",
  ) : String
    String.build do |str|
      to_svg(
        io: str,
        offset: offset,
        color: color,
        shape_rendering: shape_rendering,
        module_size: module_size,
        standalone: standalone,
        fill: fill,
      )
    end
  end

  def to_svg(
    io : IO,
    offset : Int = 0,
    color : String = "000",
    shape_rendering : String = "crispEdges",
    size : Int = 256,
    standalone : Bool = true,
    include_svg_tag : Bool = standalone,
    fill : String? = "fff",
  ) : Nil
    if standalone
      io.puts %{<?xml version="1.0" standalone="yes"?>}
    end

    if include_svg_tag
      io << %{<svg version="1.1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:ev="http://www.w3.org/2001/xml-events" width="} << size << %{" height="} << size << %{" shape-rendering="} << shape_rendering << %{" viewBox="0 0 100 100">}
    end

    if fill
      io << %{<rect width="100" height="100" x="0" y="0" style="fill:#} << fill << %{"/>}
    end

    module_size = 100 / module_count

    modules.each_index do |c|
      modules.each_index do |r|
        next unless checked?(c, r)

        y = 100 * (c / module_count + offset / size)
        x = 100 * (r / module_count + offset / size)

        io << %{<rect width="} << module_size << %{" height="} << module_size << %{" x="} << x << %{" y="} << y << %{" style="fill:#} << color << %{"/>}
      end
    end

    if include_svg_tag
      io << "</svg>"
    end
  end

  def svg_dimension(offset = 0, module_size = 11)
    # height and width dependent on offset and QR complexity
    (module_count * module_size) + (2 * offset)
  end
end
