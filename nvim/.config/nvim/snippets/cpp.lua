return {
  {
    prefix = "cp",
    desc = "Competitive programming template",

    body = [[#include <bits/stdc++.h>

using namespace std;

/* TYPES */
using ll = long long;
using ld = long double;
using pii = pair<int, int>;

/* MAGIC NUMBERS */
constexpr int INF = 1e9;
constexpr ll MOD = 1e9 + 7;
const ld PI = acos(-1.0L);

/* UTILS */
#define fi first
#define se second
#define pb push_back
#define eb emplace_back
#define sz(c) (int)c.size()
#define len(c) (int)c.length()

int main() {
  cin.tie(0)->sync_with_stdio(0);

  $1

  return 0;
}]]
  }
}
