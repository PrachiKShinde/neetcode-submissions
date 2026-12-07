class Solution {
    func search(_ nums: [Int], _ target: Int) -> Int {
       var l = 0
       var r = nums.count - 1

       while(l<=r) {
          var m = (l+r)/2
          if target > nums[m] {
             l = m + 1
          } else if target < nums[m]{
             r = m - 1
          } else {
             return m
          }
       }
       return -1 
    }
}
