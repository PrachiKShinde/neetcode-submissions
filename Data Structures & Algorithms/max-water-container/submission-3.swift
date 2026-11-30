class Solution {
    func maxArea(_ heights: [Int]) -> Int {
       var r = heights.count - 1
       var l = 0
       var result = 0
       while l < r {
         let width = r - l
         let height = min(heights[r], heights[l])
         let area = width * height 
         result = max(result, area)

         if heights[l] > heights[r] {
            r -= 1
         } else {
            l += 1
         }
        }
       return result
    }
}
