#!/usr/bin/env sh

#
# Copyright © 2015-2021 the original authors.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

if [ -n "$DEBUG" ]; then
    echo "[$0] Debug mode enabled"
fi

# Locate the directory containing this script
APP_HOME="$(cd "$(dirname "$0")" && pwd -P)"

# Default JVM options
DEFAULT_JVM_OPTS='"-Xmx64m" "-Xms64m"'

# Use the maximum available, or set MAX_HEAP_SIZE if desired
JAVA_OPTS="$JAVA_OPTS $DEFAULT_JVM_OPTS"

# Find gradle wrapper jar or execute gradle directly via setup action
exec gradle "$@"
