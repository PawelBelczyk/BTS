



class Node

  attr_accessor :data, :left, :right

  def initialize(data)
    @data = data
    @left = nil
    @right = nil 
  end
end


class Tree

  attr_accessor :root

  def initialize(array)
    @root = build_tree(array)
  end

  def build_tree(array)
    
    array = array.uniq.sort

    return nil if array.empty?

    mid = array.length / 2
    root = Node.new(array[mid])

    root.left = build_tree(array[0...mid])
    root.right = build_tree(array[mid+1..-1])
    root
  end

  def pretty_print(node = @root, prefix = '', is_left: true)
    return unless node

    pretty_print(node.right, "#{prefix}#{is_left ? '│   ' : '    '}", is_left: false)
    puts "#{prefix}#{is_left ? '└── ' : '┌── '}#{node.data}"
    pretty_print(node.left, "#{prefix}#{is_left ? '    ' : '│   '}",        is_left: true)
  end



  def include?(value, node = @root)
  
    return false if node.nil?

    return true if node.data == value
    if value < node.data
      include?(value, node.left)
    elsif value > node.data
      include?(value, node.right)
    end
  end


  def insert(value, node = @root)


    return if value == node.data

    if value < node.data

      if node.left == nil 
        node.left = Node.new(value)
      else 
        insert(value, node.left)
      end

    elsif value > node.data

      if node.right == nil
        node.right = Node.new(value)
      else 
        insert(value, node.right)
      end
    end
  end


  
  def delete(value, node = @root)
    
    return nil if node.nil?

    if value < node.data
      node.left = delete(value, node.left)
    elsif value > node.data
      node.right = delete(value, node.right)
    else

      return nil if node.left.nil? && node.right.nil?

      return node.right if node.left.nil?
      return node.left if node.right.nil?

      min_larger_node = node.right
      while min_larger_node.left
        min_larger_node = min_larger_node.left
      end

      node.data = min_larger_node.data
      node.right = delete(min_larger_node.data, node.right)
    end
    node
  end

  

#różne trawersale
#postorder odwiedzasz napierw lewe poddrzewo, potem prawe, na końce rodzica, jest ono przydatne przy usuwaniu
#preorder, odwiedzasz najpierw  rodzica a potem lewe poddrzewo, a na końcu prawe poddrzewo, czyli w preoorderze zaczynasz od rodzica. jest to przydatne przy kopiowaniu drzewa bo zachowuje jego strukturę
#inorder zaczynasz od lewego podrzewa, potem przechodzisz przez rodzica a na końcu prawe poddrzewo.

def inorder(node = @root, &block)

  return enum_for(:inorder) unless block_given?

  return if node.nil?

  inorder(node.left, &block)
  yield node.data
  inorder(node.right, &block)
  self

end

def preorder(node = @root, &block)

  return to_enum(:preorder) unless block_given?

  return if node.nil?

  yield node.data
  preorder(node.left, &block)
  preorder(node.right, &block)
  self

end

def postorder(node = @root, &block)
  
  return to_enum(:postorder) unless block_given?
  return if node.nil?

  postorder(node.left, &block)
  postorder(node.right, &block)
  yield node.data
  self

end

  #delete ma trzy przypadki ... 
  #node bez dzieci
  #node z jednym dzieckiem
  #node z dwoma dziećmi = najtrudniejszy przypadek
  #wtedy usunięty element zostaje zajmowany przez najniższą wartość w prawym poddrzewie,

  

  def find_node(value, node = @root)

    return nil if node.nil?
    return node if node.data == value

    if value < node.data
      find_node(value, node.left)
    else value > node.data
      find_node(value, node.right)
    end
  end
  
  def node_height(node)
    return -1 if node.nil?
    left_height = node_height(node.left)
    right_height = node_height(node.right)
    1 + [left_height, right_height].max
  end

  def height(value)
    node = find_node(value)
    return nil if node.nil?
    node_height(node)
  end

  def depth(value, node = @root, depth = 0)

    return nil if node.nil?
    return depth if node.data == value

    if value < node.data
      depth(value, node.left, depth +1)
    else value > node.data
      depth(value, node.right, depth +1)
      #w rekursji nie powinno się modyfikować zmiennej +=1 tylko przekazywać nową wartość 
    end
  end

  def balanced?(node = @root)

    return true if node.nil?

    left_height = node_height(node.left)
    right_height = node_height(node.right)

    return false if (left_height - right_height).abs > 1

    balanced?(node.left) && balanced?(node.right)

  end



def rebalance
  
  arr = []

  inorder do |value|
    arr << value
  end

  @root = build_tree(arr)

end





end
# tworzymy drzewo z liczb

tree = Tree.new([1,2,3,4,5,6,7])

tree.insert(100)
tree.insert(200)
tree.insert(300)

p tree.balanced?

tree.rebalance

p tree.balanced?


# opcjonalnie wizualizacja
tree.pretty_print


