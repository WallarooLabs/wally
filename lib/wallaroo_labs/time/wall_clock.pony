/*

Copyright 2017 The Wallaroo Authors.

 Licensed under the Apache License, Version 2.0 (the "License");
 you may not use this file except in compliance with the License.
 You may obtain a copy of the License at

     http://www.apache.org/licenses/LICENSE-2.0

 Unless required by applicable law or agreed to in writing, software
 distributed under the License is distributed on an "AS IS" BASIS,
 WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or
 implied. See the License for the specific language governing
 permissions and limitations under the License.

*/

use "time"

primitive WallClock
  """
  Read the system clock as a timestamp since the Unix epoch
  (1970-01-01 00:00:00 UTC).

  Choose the unit expected by the recipient. For example, to print a
  timestamp in milliseconds:

  ```pony
  use "wallaroo_labs/time"

  actor Main
    new create(env: Env) =>
      env.out.print(WallClock.milliseconds().string())
  ```

  Each call reads `Time.now()` independently. The unit of the result does
  not guarantee the clock's resolution. System clock adjustments can move
  timestamps backwards. Use a monotonic clock such as `Time.nanos()` from
  Pony's `time` package to measure elapsed time.
  """
  fun nanoseconds(): U64 =>
    """
    Return the number of whole nanoseconds since the Unix epoch.
    """
    let wall = Time.now()
    ((wall._1 * 1000000000) + wall._2).u64()

  fun microseconds(): U64 =>
    """
    Return the number of whole microseconds since the Unix epoch.
    """
    let wall = Time.now()
    ((wall._1 * 1000000) + (wall._2/1000)).u64()

  fun milliseconds(): U64 =>
    """
    Return the number of whole milliseconds since the Unix epoch.
    """
    let wall = Time.now()
    ((wall._1 * 1000) + (wall._2/1000000)).u64()

  fun seconds(): U64 =>
    """
    Return the number of whole seconds since the Unix epoch.
    """
    let wall = Time.now()
    wall._1.u64()
