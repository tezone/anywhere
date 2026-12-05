# Bundled routing data

The fork uses the last public upstream [Rules.db](https://github.com/NodePassProject/Anywhere/blob/70d0b5561614f13310eb95afbfd928ad39f98509/Shared/DataStore/Rules.db) as its base. The current AnywhereRules package revision is unavailable.

On December 5, 2026, the fork added the X routing preset using the [v2fly/domain-list-community Twitter list](https://github.com/v2fly/domain-list-community/blob/9ad4d86bfc25eef2ba27e9de6ddc471927f3e1e8/data/twitter). Each listed domain is stored as a domain-suffix rule under the `X` source. The build bundles the resulting database and needs no network access to load it.

The bundled data differs from the current official dataset, whose later revisions could not be verified.

## License for the X domain list

MIT License

Copyright (c) 2018-2019 V2Ray

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
